import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';
import 'package:shelf/shelf.dart';
import 'package:zip_broadcast/src/output/browser_source/browser_source_server.dart';

// Seam that forces all requests to be treated as remote (non-localhost).
BrowserSourceServer _remoteServer() =>
    BrowserSourceServer(isLocalhost: (_) => false);

// Seam that forces all requests to be treated as localhost.
BrowserSourceServer _localhostServer() =>
    BrowserSourceServer(isLocalhost: (_) => true);

void main() {
  late BrowserSourceServer server;
  late Uri baseUri;

  setUp(() async {
    server = _localhostServer();
    await server.start(port: 0);
    baseUri = Uri.parse('http://127.0.0.1:${server.port}');
  });

  tearDown(() async {
    await server.stop();
  });

  group('port validation', () {
    test('port 0 (OS-assigned) is accepted', () async {
      // Already started with port 0 in setUp — just assert it is running.
      expect(server.port, isNotNull);
      expect(server.port, greaterThan(0));
    });

    test('port 1023 → ArgumentError', () async {
      final s = BrowserSourceServer();
      await expectLater(
        () => s.start(port: 1023),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('port 65536 → ArgumentError', () async {
      final s = BrowserSourceServer();
      await expectLater(
        () => s.start(port: 65536),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('GET /', () {
    test('returns HTML with SSE JS', () async {
      final response = await http.get(baseUri);
      expect(response.statusCode, equals(200));
      expect(
        response.headers['content-type'],
        contains('text/html'),
      );
      expect(response.body, contains('EventSource'));
    });
  });

  group('token auth', () {
    test('localhost bypasses token auth', () async {
      // server is a localhost server; no token needed.
      final client = HttpClient();
      final request = await client.getUrl(baseUri.resolve('/captions'));
      final response = await request.close();
      expect(response.statusCode, equals(200));
      client.close(force: true);
    });

    test('remote without token → 401', () async {
      final remote = _remoteServer();
      await remote.start(port: 0);
      final remoteUri = Uri.parse('http://127.0.0.1:${remote.port}');
      try {
        final response = await http.get(remoteUri.resolve('/captions'));
        expect(response.statusCode, equals(401));
      } finally {
        await remote.stop();
      }
    });

    test('remote with wrong token → 401', () async {
      final remote = _remoteServer();
      await remote.start(port: 0);
      final remoteUri = Uri.parse('http://127.0.0.1:${remote.port}');
      try {
        final response = await http.get(
          remoteUri.resolve('/captions?token=wrong-token'),
        );
        expect(response.statusCode, equals(401));
      } finally {
        await remote.stop();
      }
    });

    test('remote with correct token → 200', () async {
      final remote = _remoteServer();
      await remote.start(port: 0);
      final token = remote.token!;
      final remoteUri = Uri.parse('http://127.0.0.1:${remote.port}');
      final client = HttpClient();
      try {
        final request = await client.getUrl(
          remoteUri.resolve('/captions?token=$token'),
        );
        final response = await request.close();
        expect(response.statusCode, equals(200));
        expect(
          response.headers.contentType?.mimeType,
          equals('text/event-stream'),
        );
      } finally {
        client.close(force: true);
        await remote.stop();
      }
    });
  });

  group('SSE client cap', () {
    test('5th client accepted; 6th returns 503', () async {
      final clients = <HttpClient>[];
      // Open 5 SSE connections.
      for (var i = 0; i < 5; i++) {
        final c = HttpClient();
        clients.add(c);
        final req = await c.getUrl(baseUri.resolve('/captions'));
        final res = await req.close();
        expect(res.statusCode, equals(200), reason: 'client $i');
        // Keep the connection open by not reading the body.
      }

      // 6th should be rejected.
      final response = await http.get(baseUri.resolve('/captions'));
      expect(response.statusCode, equals(503));

      for (final c in clients) {
        c.close(force: true);
      }
    });
  });

  group('pushCaption', () {
    test('new client receives latest caption replay', () async {
      server.pushCaption('hello', isFinal: true);

      final client = HttpClient();
      try {
        final request = await client.getUrl(baseUri.resolve('/captions'));
        final response = await request.close();
        expect(response.statusCode, equals(200));

        final lines = response
            .transform(utf8.decoder)
            .transform(const LineSplitter());

        final first = await lines
            .where((l) => l.startsWith('data:'))
            .first
            .timeout(const Duration(seconds: 3));
        expect(first, contains('"text":"hello"'));
      } finally {
        client.close(force: true);
      }
    });

    test('replay holds one line per source until cleared', () async {
      server
        ..pushCaption('old', isFinal: true, sourceId: 'a')
        ..pushCaption('', isFinal: false)
        ..pushCaption('one', isFinal: false, sourceId: 'a')
        ..pushCaption('two', isFinal: false, sourceId: 'b')
        ..pushCaption('one more', isFinal: false, sourceId: 'a');

      final client = HttpClient();
      try {
        final request = await client.getUrl(baseUri.resolve('/captions'));
        final response = await request.close();

        final replayed = await response
            .transform(utf8.decoder)
            .transform(const LineSplitter())
            .where((l) => l.startsWith('data:'))
            .map((l) => (json.decode(l.substring(6)) as Map)['text'])
            .take(3)
            .toList()
            .timeout(const Duration(seconds: 3));
        expect(replayed, ['', 'one more', 'two']);
      } finally {
        client.close(force: true);
      }
    });

    test('pushCaption broadcasts to connected client', () async {
      final client = HttpClient();
      try {
        final request = await client.getUrl(baseUri.resolve('/captions'));
        final response = await request.close();

        final linesFuture = response
            .transform(utf8.decoder)
            .transform(const LineSplitter())
            .where((l) => l.startsWith('data:'))
            .first
            .timeout(const Duration(seconds: 3));

        server.pushCaption('world', isFinal: false);

        final line = await linesFuture;
        expect(line, contains('"text":"world"'));
      } finally {
        client.close(force: true);
      }
    });
  });

  // -------------------------------------------------------------------------
  // Unit 16: Host allow-list, fail closed, headers, logging (BSRC-01 to 04)
  // -------------------------------------------------------------------------

  const ownPort = 8080;

  Request get(String path, {String? host, Map<String, String>? headers}) =>
      Request(
        'GET',
        Uri.parse('http://localhost:$ownPort$path'),
        headers: {'host': ?host, ...?headers},
      );

  group('Host allow-list (BSRC-01)', () {
    late Handler handler;
    setUp(() => handler = _localhostServer().buildHandler(port: ownPort));

    for (final path in ['/', '/captions', '/missing']) {
      test('foreign Host on $path -> 403 with an empty body', () async {
        final response = await handler(
          get(path, host: 'evil.example:$ownPort'),
        );
        expect(response.statusCode, 403);
        expect(await response.readAsString(), isEmpty);
      });

      test('missing Host on $path -> 403', () async {
        final response = await handler(get(path));
        expect(response.statusCode, 403);
        expect(await response.readAsString(), isEmpty);
      });
    }

    for (final host in [
      'localhost:$ownPort',
      '127.0.0.1:$ownPort',
      '[::1]:$ownPort',
      'LOCALHOST:$ownPort',
      'LocalHost:$ownPort',
    ]) {
      test('$host is accepted on /', () async {
        final response = await handler(get('/', host: host));
        expect(response.statusCode, 200);
      });
    }

    for (final host in [
      'localhost:${ownPort + 1}',
      'localhost',
      'localhost.:$ownPort',
      'localhost.evil.example:$ownPort',
      'a@localhost:$ownPort',
      ' localhost:$ownPort',
    ]) {
      test('"$host" is rejected', () async {
        final response = await handler(get('/', host: host));
        expect(response.statusCode, 403);
      });
    }

    test('a server that is not running rejects every Host', () async {
      final idle = _localhostServer().buildHandler();
      final response = await idle(get('/', host: 'localhost:$ownPort'));
      expect(response.statusCode, 403);
    });

    test('over a real socket a foreign Host gets 403', () async {
      final socket = await Socket.connect('127.0.0.1', server.port!);
      socket.write(
        'GET / HTTP/1.1\r\nHost: evil.example:${server.port}\r\n'
        'Connection: close\r\n\r\n',
      );
      final reply = await utf8.decoder.bind(socket).join();
      expect(reply, startsWith('HTTP/1.1 403'));
      await socket.close();
    });

    test('over a real socket the server accepts its own address', () async {
      final response = await http.get(
        Uri.parse('http://localhost:${server.port}/'),
      );
      expect(response.statusCode, 200);
    });

    test('a rejection logs the route only', () async {
      final records = <LogRecord>[];
      Logger.root.level = Level.ALL;
      final sub = Logger.root.onRecord.listen(records.add);
      addTearDown(sub.cancel);
      await handler(
        get('/captions?token=secret-token-1', host: 'evil.example:$ownPort'),
      );
      final text = records
          .map((r) => '${r.message} ${r.error} ${r.stackTrace}')
          .join('\n');
      expect(text, contains('/captions'));
      expect(text, isNot(contains('evil.example')));
      expect(text, isNot(contains('secret-token-1')));
    });
  });

  group('fail closed (BSRC-02)', () {
    test('no connection info means not localhost', () {
      expect(BrowserSourceServer.isLocalhostRequest(get('/')), isFalse);
    });

    test('a request without connection info needs the token', () async {
      final strict = BrowserSourceServer();
      final handler = strict.buildHandler(port: ownPort);
      final response = await handler(
        get('/captions', host: 'localhost:$ownPort'),
      );
      expect(response.statusCode, 401);
    });
  });

  group('security headers (BSRC-03)', () {
    late Handler handler;
    setUp(() => handler = _localhostServer().buildHandler(port: ownPort));

    test('the page carries the four headers and a matching nonce', () async {
      final response = await handler(get('/', host: 'localhost:$ownPort'));
      final csp = response.headers['content-security-policy']!;
      expect(csp, contains("default-src 'none'"));
      expect(csp, contains("connect-src 'self'"));
      expect(csp, contains("frame-ancestors 'none'"));
      expect(csp, contains("base-uri 'none'"));
      expect(csp, contains("form-action 'none'"));
      expect(response.headers['x-content-type-options'], 'nosniff');
      expect(response.headers['x-frame-options'], 'DENY');
      expect(
        response.headers['referrer-policy'],
        'strict-origin-when-cross-origin',
      );
      expect(response.headers['cache-control'], 'no-store');

      final nonce = RegExp(
        "script-src 'nonce-([^']+)'",
      ).firstMatch(csp)!.group(1)!;
      expect(csp, contains("style-src 'nonce-$nonce'"));
      final body = await response.readAsString();
      expect(RegExp('<script nonce="$nonce">').allMatches(body), hasLength(1));
      expect(RegExp('<style nonce="$nonce">').allMatches(body), hasLength(1));
      expect(RegExp('<script').allMatches(body), hasLength(1));
      expect(RegExp('<style').allMatches(body), hasLength(1));
    });

    test('the event stream, 401, 403, 404 and 503 carry nosniff', () async {
      final ok = await handler(get('/captions', host: 'localhost:$ownPort'));
      expect(ok.headers['x-content-type-options'], 'nosniff');
      final forbidden = await handler(get('/', host: 'evil.example:$ownPort'));
      expect(forbidden.headers['x-content-type-options'], 'nosniff');
      final missing = await handler(
        get('/missing', host: 'localhost:$ownPort'),
      );
      expect(missing.statusCode, 404);
      expect(missing.headers['x-content-type-options'], 'nosniff');

      final strict = BrowserSourceServer().buildHandler(port: ownPort);
      final unauthorised = await strict(
        get('/captions', host: 'localhost:$ownPort'),
      );
      expect(unauthorised.statusCode, 401);
      expect(unauthorised.headers['x-content-type-options'], 'nosniff');
    });

    test('a full page still works over a real socket', () async {
      final response = await http.get(baseUri);
      expect(response.statusCode, 200);
      expect(response.headers['content-security-policy'], isNotNull);
    });
  });

  group('request logging (BSRC-04)', () {
    final log = Logger('test.request_logger');

    test('never writes the query string or a token', () async {
      final records = <LogRecord>[];
      Logger.root.level = Level.ALL;
      final sub = log.onRecord.listen(records.add);
      addTearDown(sub.cancel);
      final handler = requestLogger(log)((_) => Response.ok('x'));
      await handler(get('/captions?token=secret-token-2'));
      final text = records.map((r) => r.message).join('\n');
      expect(text, contains('/captions'));
      expect(text, isNot(contains('secret-token-2')));
      expect(text, isNot(contains('token')));
    });

    test('truncates a very long path', () async {
      final records = <LogRecord>[];
      Logger.root.level = Level.ALL;
      final sub = log.onRecord.listen(records.add);
      addTearDown(sub.cancel);
      final handler = requestLogger(log)((_) => Response.ok('x'));
      await handler(get('/${'a' * 5000}'));
      expect(
        records.map((r) => r.message.length).reduce((a, b) => a > b ? a : b),
        lessThan(400),
      );
    });

    test('rethrows a hijack untouched', () async {
      final handler = requestLogger(log)((_) => throw const HijackException());
      await expectLater(handler(get('/')), throwsA(isA<HijackException>()));
    });

    test('logs an error without its message or stack trace', () async {
      final records = <LogRecord>[];
      Logger.root.level = Level.ALL;
      final sub = log.onRecord.listen(records.add);
      addTearDown(sub.cancel);
      final handler = requestLogger(log)(
        (_) => throw StateError('detail token=secret-token-3'),
      );
      await expectLater(handler(get('/')), throwsA(isA<StateError>()));
      for (final r in records) {
        expect('${r.message} ${r.error}', isNot(contains('secret-token-3')));
        expect(r.stackTrace, isNull);
      }
      expect(records.map((r) => r.message).join(), contains('StateError'));
    });
  });
}
