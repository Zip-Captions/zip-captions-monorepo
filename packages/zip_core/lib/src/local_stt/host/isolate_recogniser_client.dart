import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:meta/meta.dart';
import 'package:zip_core/src/local_stt/host/host_messages.dart';
import 'package:zip_core/src/local_stt/host/recogniser_client.dart';
import 'package:zip_core/src/local_stt/host/recogniser_isolate.dart';
import 'package:zip_core/src/local_stt/local_stt_log.dart';

/// [RecogniserClient] over one isolate that owns the native recogniser.
class IsolateRecogniserClient implements RecogniserClient {
  /// Creates an [IsolateRecogniserClient]. [factory] is a test seam.
  IsolateRecogniserClient({RecogniserFactory factory = createSherpaRecognizer})
    : _factory = factory;

  final RecogniserFactory _factory;
  _Host? _host;
  int _nextStreamId = 0;

  /// Whether an isolate is alive.
  @visibleForTesting
  bool get isRunning => _host?.alive ?? false;

  @override
  String? get modelInUse {
    final host = _host;
    return host != null && host.alive && host.users > 0
        ? host.model.modelId
        : null;
  }

  @override
  Future<RecogniserHandle> acquire(RecogniserModel model) async {
    var host = _host;
    if (host != null && host.alive && host.model != model) {
      if (host.users > 0) throw const RecogniserLoadException();
      await host.stop();
    }
    host = _host;
    if (host == null || !host.alive || host.model != model) {
      host = _host = _Host(model, _factory);
    }
    host.users++;
    try {
      await host.loaded;
    } on RecogniserLoadException {
      host.users--;
      rethrow;
    }
    return _Handle(this, host);
  }
}

class _Handle implements RecogniserHandle {
  _Handle(this._client, this._host);

  final IsolateRecogniserClient _client;
  final _Host _host;
  bool _released = false;

  @override
  RecogniserStream openStream(String languageTag) {
    final id = ++_client._nextStreamId;
    final stream = _Stream(_host, id);
    if (_host.alive) {
      _host.streams[id] = stream;
      _host.send(OpenStreamCommand(id, languageTag));
    } else {
      stream.fail();
    }
    return stream;
  }

  @override
  Future<void> release() async {
    if (_released) return;
    _released = true;
    if (--_host.users == 0) await _host.stop();
  }
}

class _Stream implements RecogniserStream {
  _Stream(this._host, this._id);

  final _Host _host;
  final int _id;
  final StreamController<HostReply> _replies = StreamController();
  final Completer<void> _done = Completer();

  @override
  Stream<HostReply> get replies => _replies.stream;

  @override
  void feed(Uint8List pcm16) {
    if (_done.isCompleted) return;
    _host.send(
      FeedCommand(_id, TransferableTypedData.fromList([pcm16])),
    );
  }

  @override
  Future<void> finish() {
    if (!_done.isCompleted) _host.send(FinishStreamCommand(_id));
    return _done.future;
  }

  @override
  void close() {
    if (_done.isCompleted) return;
    _host.send(CloseStreamCommand(_id));
    end();
  }

  void add(HostReply reply) {
    if (_replies.isClosed) return;
    if (reply is HostStreamFinished) {
      end();
    } else {
      _replies.add(reply);
    }
  }

  void fail() {
    add(HostStreamError(_id, StreamErrorKind.hostFailed));
    end();
  }

  void end() {
    if (!_done.isCompleted) _done.complete();
    unawaited(_replies.close());
    _host.streams.remove(_id);
  }
}

class _Host {
  _Host(this.model, RecogniserFactory factory) {
    _port.listen(_receive);
    localSttLog(LocalSttEvent.modelLoadStarted);
    unawaited(
      Isolate.spawn(
        runRecogniserHost,
        (_port.sendPort, model, factory),
        onError: _port.sendPort,
        onExit: _port.sendPort,
      ).then((isolate) => _isolate = isolate),
    );
  }

  final RecogniserModel model;
  final ReceivePort _port = ReceivePort();
  final Completer<SendPort> _commands = Completer();
  final Completer<void> _exited = Completer();
  final Map<int, _Stream> streams = {};
  Isolate? _isolate;
  int users = 0;
  bool alive = true;

  Future<void> get loaded => _commands.future;

  void send(HostCommand command) {
    if (!alive) return;
    unawaited(_commands.future.then((port) => port.send(command)));
  }

  Future<void> stop() {
    if (alive) send(const DisposeCommand());
    alive = false;
    return _exited.future;
  }

  void _receive(Object? message) {
    switch (message) {
      case final SendPort port:
        localSttLog(LocalSttEvent.modelLoaded);
        _commands.complete(port);
      case final HostReply reply:
        streams[reply.streamId]?.add(reply);
      case HostLoadFailed():
        localSttLog(LocalSttEvent.modelLoadFailed);
        _close(const RecogniserLoadException());
      case null:
        // The isolate exited.
        _close(const RecogniserLoadException());
      default:
        // An uncaught error, which ends the isolate. It is not logged: it may
        // quote recognised text.
        localSttLog(LocalSttEvent.hostError);
        _isolate?.kill(priority: Isolate.immediate);
        _close(const RecogniserLoadException());
    }
  }

  void _close(RecogniserLoadException loadError) {
    alive = false;
    if (!_commands.isCompleted) {
      _commands.completeError(loadError);
    }
    for (final stream in streams.values.toList()) {
      stream.fail();
    }
    _port.close();
    if (!_exited.isCompleted) _exited.complete();
  }
}
