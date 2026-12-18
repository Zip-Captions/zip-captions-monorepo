import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';
import 'package:uuid/uuid.dart';
import 'package:zip_broadcast/src/models/browser_source_start_exception.dart';

/// HTTP server that serves a browser-source overlay page and an SSE caption
/// stream to OBS Browser Source and compatible clients.
///
/// **Usage**:
/// 1. Call [start] to bind to a port and generate an auth token.
/// 2. Call [pushCaption] / [pushSessionState] to broadcast events.
/// 3. Call [stop] to shut down.
///
/// **Security (SEC-U3.3)**: Remote clients must supply the UUID token via
/// `?token=<value>`. Localhost clients bypass token auth.
///
/// **Security (Unit 16, BSRC-01 to 04)**: every route rejects a request whose
/// `Host` header is not this server on loopback (DNS rebinding); a request
/// without connection information is treated as remote; the page carries a
/// nonce-based Content-Security-Policy and the other response headers; and
/// request logging never writes a query string, so the token stays out of logs.
///
/// **Reliability (REL-U3.2)**: At most 5 simultaneous SSE clients. A 503 is
/// returned when the cap is reached.
class BrowserSourceServer {
  /// Creates a [BrowserSourceServer].
  ///
  /// [isLocalhost] is a `@visibleForTesting` seam that overrides the default
  /// localhost detection so tests can simulate remote-address requests.
  BrowserSourceServer({
    @visibleForTesting bool Function(Request)? isLocalhost,
  }) : _isLocalhost = isLocalhost ?? isLocalhostRequest;

  final bool Function(Request) _isLocalhost;

  HttpServer? _server;
  final _clients = <StreamController<List<int>>>[];
  int _activeClientCount = 0;
  String? _token;

  /// The latest caption event of each source, for replay to new clients.
  final _latestCaptions = <String, String>{};

  static const _maxClients = 5;
  static const _uuid = Uuid();
  static final _random = Random.secure();
  static final _log = Logger('zip_broadcast.BrowserSourceServer');

  /// The port the server is listening on, or `null` if not started.
  int? get port => _server?.port;

  /// The current auth token, or `null` if not started.
  String? get token => _token;

  /// Starts the server on [port].
  ///
  /// If [port] is `0` the OS assigns an ephemeral port (useful in tests).
  /// Throws [ArgumentError] if [port] is outside [1024, 65535] (and non-zero).
  /// Throws [BrowserSourceStartException.portInUse] on `SocketException`.
  Future<void> start({int? port}) async {
    final p = port ?? 4455;
    if (p != 0 && (p < 1024 || p > 65535)) {
      throw ArgumentError.value(
        p,
        'port',
        'Port must be in range [1024, 65535].',
      );
    }

    _token = _uuid.v4();
    _log.fine('starting on port $p; token generated');

    try {
      _server = await shelf_io.serve(
        buildHandler(),
        InternetAddress.loopbackIPv4,
        p,
      );
      _log.fine('listening on port ${_server!.port}');
    } on SocketException {
      _token = null;
      throw BrowserSourceStartException.portInUse;
    }
  }

  /// The full request pipeline: logging, then the routes.
  ///
  /// [port] is the port a request's `Host` header must name; when it is null
  /// the live port of the running server is used. Exposed so tests can drive
  /// the handler without a socket.
  @visibleForTesting
  Handler buildHandler({int? port}) {
    final router = Router()
      ..get('/', _handleIndex)
      ..get('/captions', _handleCaptions);
    return const Pipeline()
        .addMiddleware(requestLogger(_log))
        .addMiddleware(_noSniff)
        .addMiddleware(_hostGuard(port))
        .addHandler(router.call);
  }

  /// Stops the server and disconnects all SSE clients.
  Future<void> stop() async {
    _log.fine('stopping; closing ${_clients.length} client(s)');
    for (final c in List.of(_clients)) {
      unawaited(c.close());
    }
    _clients.clear();
    _activeClientCount = 0;
    _latestCaptions.clear();
    await _server?.close(force: true);
    _server = null;
    _token = null;
  }

  /// Pushes a caption event to all connected SSE clients and caches it for
  /// replay to new clients.
  ///
  /// Each [sourceId] has its own line on the page. Without one, the event
  /// replaces every line, which is how the page is cleared.
  void pushCaption(String text, {required bool isFinal, String? sourceId}) {
    final payload = json.encode({
      'text': text,
      'isFinal': isFinal,
      'sourceId': ?sourceId,
    });
    final event = 'data: $payload\n\n';
    if (sourceId == null) _latestCaptions.clear();
    _latestCaptions[sourceId ?? ''] = event;
    _log.finest(
      'pushCaption: $_activeClientCount client(s); isFinal=$isFinal',
    );
    _broadcast(event);
  }

  /// Pushes a session-state event (e.g. `'stopped'`) to all connected clients.
  void pushSessionState(String state) {
    final event = 'event: session\ndata: $state\n\n';
    _log.finest('pushSessionState: $state');
    _broadcast(event);
  }

  // ---------------------------------------------------------------------------
  // Route handlers
  // ---------------------------------------------------------------------------

  Response _handleIndex(Request request) {
    final nonce = _newNonce();
    final html = _buildHtml(_token ?? '', nonce);
    return Response.ok(
      html,
      headers: {
        'content-type': 'text/html; charset=utf-8',
        'content-security-policy':
            "default-src 'none'; "
            "script-src 'nonce-$nonce'; "
            "style-src 'nonce-$nonce'; "
            "connect-src 'self'; "
            "frame-ancestors 'none'; "
            "base-uri 'none'; "
            "form-action 'none'",
        'x-frame-options': 'DENY',
        'referrer-policy': 'strict-origin-when-cross-origin',
        // The page embeds the per-session token.
        'cache-control': 'no-store',
      },
    );
  }

  Future<Response> _handleCaptions(Request request) async {
    if (!_isLocalhost(request)) {
      final supplied = request.url.queryParameters['token'];
      // Fail closed: with no token generated, nothing is authorised.
      if (_token == null || supplied != _token) {
        _log.warning('captions: rejected unauthorized request');
        return Response(401, body: 'Unauthorized');
      }
    }

    if (_activeClientCount >= _maxClients) {
      _log.warning('captions: client cap reached ($_maxClients)');
      return Response(503, body: 'Too many clients');
    }

    _activeClientCount++;
    _log.fine('captions: client connected; count=$_activeClientCount');

    final controller = StreamController<List<int>>();
    _clients.add(controller);

    // Send a comment immediately so shelf flushes response headers to the
    // socket before any caption arrives (SSE comment lines start with ':').
    controller.add(utf8.encode(': connected\n\n'));

    // Replay the last known captions to the newly connected client.
    for (final latest in _latestCaptions.values) {
      controller.add(utf8.encode(latest));
    }

    // Detect clean disconnect via sink.done.
    unawaited(
      controller.sink.done.then((_) => _removeClient(controller)),
    );

    return Response.ok(
      controller.stream,
      headers: {
        'content-type': 'text/event-stream',
        'cache-control': 'no-cache',
        'x-accel-buffering': 'no',
      },
      context: {'shelf.io.buffer_output': false},
    );
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  void _broadcast(String event) {
    final bytes = utf8.encode(event);
    for (final client in List.of(_clients)) {
      try {
        client.add(bytes);
      } on SocketException {
        _removeClient(client);
      }
    }
  }

  void _removeClient(StreamController<List<int>> controller) {
    if (_clients.remove(controller)) {
      _activeClientCount--;
      _log.fine('client disconnected; count=$_activeClientCount');
    }
  }

  /// Whether [request] came from the loopback address.
  @visibleForTesting
  static bool isLocalhostRequest(Request request) {
    final context = request.context['shelf.io.connection_info'];
    if (context is HttpConnectionInfo) {
      final addr = context.remoteAddress.address;
      return addr == '127.0.0.1' || addr == '::1' || addr == 'localhost';
    }
    // Fail closed (BSRC-02): without connection information the request is
    // treated as remote, so the token is required.
    return false;
  }

  /// Sets `X-Content-Type-Options: nosniff` on every response.
  static Handler _noSniff(Handler inner) => (request) async {
    final response = await inner(request);
    return response.change(headers: {'x-content-type-options': 'nosniff'});
  };

  /// Rejects, with an empty 403, any request whose `Host` header is not this
  /// server on loopback (BSRC-01). [fixedPort] is for tests; otherwise the
  /// live port is read at request time, and a stopped server rejects all.
  Middleware _hostGuard(int? fixedPort) =>
      (inner) => (request) {
        final port = fixedPort ?? _server?.port;
        if (port == null || !isAllowedHost(request.headers['host'], port)) {
          // The route only: never the header, the query or a token.
          _log.warning('host rejected: ${request.method} ${_logPath(request)}');
          return Response.forbidden('');
        }
        return inner(request);
      };

  static String _newNonce() =>
      base64Url.encode(List.generate(16, (_) => _random.nextInt(256)));

  String _buildHtml(String token, String nonce) =>
      '''
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Zip Captions Browser Source</title>
<style nonce="$nonce">
  body { margin: 0; background: transparent; }
  #captions {
    font-family: sans-serif; font-size: 2em;
    color: white; text-shadow: 1px 1px 2px black;
    padding: 8px; word-wrap: break-word;
  }
</style>
</head>
<body>
<div id="captions"></div>
<script nonce="$nonce">
(function () {
  var token = '$token';
  var url = '/captions?token=' + encodeURIComponent(token);
  var es = new EventSource(url);
  var el = document.getElementById('captions');
  var lines = new Map();
  function clear() { lines.clear(); el.textContent = ''; }
  es.onmessage = function (e) {
    try {
      var d = JSON.parse(e.data);
      if (d.text === undefined) return;
      if (d.sourceId === undefined) clear();
      var line = lines.get(d.sourceId);
      if (!line) {
        line = el.appendChild(document.createElement('div'));
        lines.set(d.sourceId, line);
      }
      line.textContent = d.text;
    } catch (_) {}
  };
  es.addEventListener('session', function (e) {
    if (e.data === 'stopped') clear();
  });
})();
</script>
</body>
</html>
''';
}

/// Whether [host] (a `Host` header value) names this server on loopback at
/// [port].
///
/// Exactly three forms are accepted: `localhost:<port>`, `127.0.0.1:<port>`
/// and `[::1]:<port>`. The host part is compared with ASCII case folding; the
/// port must be the exact decimal string. A missing header, no port, a
/// trailing dot, user information or any other character is rejected.
bool isAllowedHost(String? host, int port) {
  if (host == null) return false;
  final lower = String.fromCharCodes([
    for (final c in host.codeUnits)
      if (c >= 0x41 && c <= 0x5a) c + 32 else c,
  ]);
  return lower == 'localhost:$port' ||
      lower == '127.0.0.1:$port' ||
      lower == '[::1]:$port';
}

const _maxLoggedPath = 120;

String _logPath(Request request) {
  final path = request.requestedUri.path;
  return path.length <= _maxLoggedPath
      ? path
      : '${path.substring(0, _maxLoggedPath)}...';
}

/// Request logging that never writes a query string, header or error detail.
///
/// It logs the method, a truncated path and the status, and for a failure only
/// the error's type. A hijack passes through untouched.
@visibleForTesting
Middleware requestLogger(Logger log) =>
    (inner) => (request) async {
      try {
        final response = await inner(request);
        log.fine(
          '${request.method} ${_logPath(request)} -> ${response.statusCode}',
        );
        return response;
      } on HijackException {
        rethrow;
      } on Object catch (error) {
        log.warning(
          '${request.method} ${_logPath(request)} failed: '
          '${error.runtimeType}',
        );
        rethrow;
      }
    };
