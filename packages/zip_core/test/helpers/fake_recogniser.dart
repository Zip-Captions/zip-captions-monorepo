import 'dart:async';
import 'dart:typed_data';

import 'package:zip_core/src/local_stt/audio/pcm_capture_service.dart';
import 'package:zip_core/src/local_stt/host/host_messages.dart';
import 'package:zip_core/src/local_stt/host/recogniser_client.dart';

/// A [RecogniserClient] whose replies the test sends.
class FakeRecogniserClient implements RecogniserClient {
  bool failLoad = false;
  int acquired = 0;
  int released = 0;
  final List<FakeRecogniserStream> streams = [];

  @override
  String? get modelInUse => acquired > released ? 'model' : null;

  @override
  Future<RecogniserHandle> acquire(RecogniserModel model) async {
    if (failLoad) throw const RecogniserLoadException();
    acquired++;
    return _FakeHandle(this);
  }
}

class _FakeHandle implements RecogniserHandle {
  _FakeHandle(this._client);

  final FakeRecogniserClient _client;

  @override
  RecogniserStream openStream(String languageTag) {
    final stream = FakeRecogniserStream(languageTag, _client.streams.length);
    _client.streams.add(stream);
    return stream;
  }

  @override
  Future<void> release() async => _client.released++;
}

class FakeRecogniserStream implements RecogniserStream {
  FakeRecogniserStream(this.languageTag, this.id);

  final String languageTag;
  final int id;
  final List<int> fed = [];
  bool finished = false;
  bool closed = false;

  /// Delivered as the final text when the stream is finished.
  String? pending;

  final StreamController<HostReply> _replies = StreamController();

  @override
  Stream<HostReply> get replies => _replies.stream;

  void send(HostReply reply) => _replies.add(reply);

  void result(String text, {bool isFinal = false}) =>
      send(HostResult(id, text, isFinal: isFinal));

  @override
  void feed(Uint8List pcm16) => fed.addAll(pcm16);

  @override
  Future<void> finish() async {
    finished = true;
    final text = pending;
    if (text != null) result(text, isFinal: true);
    await _replies.close();
  }

  @override
  void close() {
    closed = true;
    unawaited(_replies.close());
  }
}

/// A [PcmCaptureService] whose audio the test sends.
class FakePcmCaptureService implements PcmCaptureService {
  CaptureFailureKind? failWith;
  final List<FakePcmCapture> opened = [];
  final List<String?> requested = [];

  FakePcmCapture get current => opened.last;

  @override
  bool canOpenSeveralInputs = true;

  @override
  Future<List<CaptureDevice>> devices() async => const [];

  @override
  Future<PcmCapture> open({String? deviceId}) async {
    requested.add(deviceId);
    final kind = failWith;
    if (kind != null) throw CaptureException(kind);
    final capture = FakePcmCapture();
    opened.add(capture);
    return capture;
  }
}

class FakePcmCapture implements PcmCapture {
  bool closed = false;
  final StreamController<CaptureEvent> _events = StreamController();

  @override
  Stream<CaptureEvent> get events => _events.stream;

  void send(CaptureEvent event) => _events.add(event);

  @override
  Future<void> close() async {
    closed = true;
    unawaited(_events.close());
  }
}
