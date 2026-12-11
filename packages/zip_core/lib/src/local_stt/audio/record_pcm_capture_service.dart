import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:record/record.dart';
import 'package:zip_core/src/local_stt/audio/pcm_capture_service.dart';
import 'package:zip_core/src/local_stt/local_stt_constants.dart';
import 'package:zip_core/src/local_stt/local_stt_log.dart';

/// [PcmCaptureService] over the `record` package.
class RecordPcmCaptureService implements PcmCaptureService {
  /// Creates a [RecordPcmCaptureService]. The arguments are test seams.
  RecordPcmCaptureService({
    AudioRecorder Function()? createRecorder,
    bool? canOpenSeveralInputs,
  }) : _createRecorder = createRecorder ?? AudioRecorder.new,
       canOpenSeveralInputs =
           canOpenSeveralInputs ??
           (Platform.isMacOS || Platform.isWindows || Platform.isLinux);

  final AudioRecorder Function() _createRecorder;

  @override
  final bool canOpenSeveralInputs;

  @override
  Future<List<CaptureDevice>> devices() async {
    final recorder = _createRecorder();
    try {
      return [
        for (final device in await recorder.listInputDevices())
          CaptureDevice(id: device.id, name: device.label),
      ];
    } on Object {
      return const [];
    } finally {
      await recorder.dispose();
    }
  }

  @override
  Future<PcmCapture> open({String? deviceId}) async {
    final recorder = _createRecorder();
    try {
      if (!await recorder.hasPermission()) {
        throw const CaptureException(CaptureFailureKind.permissionDenied);
      }
      InputDevice? device;
      if (deviceId != null) {
        final matches = (await recorder.listInputDevices()).where(
          (candidate) => candidate.id == deviceId,
        );
        if (matches.isEmpty) {
          throw const CaptureException(CaptureFailureKind.deviceUnavailable);
        }
        device = matches.first;
      }
      // Where several inputs are open, losing one is that input's failure
      // (BR12.2); on a phone it interrupts the session (BR6.4).
      final capture = _RecordCapture(
        recorder,
        routeLossIsFailure: canOpenSeveralInputs,
      );
      // Platform processing stays off (BR6.5), as it is by default.
      final audio = await recorder.startStream(
        RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: localSampleRate,
          numChannels: 1,
          device: device,
          audioRouteChange: canOpenSeveralInputs
              ? AudioRouteChangeMode.stop
              : AudioRouteChangeMode.pause,
        ),
      );
      capture.listen(audio);
      return capture;
    } on CaptureException {
      await recorder.dispose();
      rethrow;
    } on Object {
      localSttLog(LocalSttEvent.captureFailed);
      await recorder.dispose();
      throw const CaptureException(CaptureFailureKind.failed);
    }
  }
}

class _RecordCapture implements PcmCapture {
  _RecordCapture(this._recorder, {required this.routeLossIsFailure});

  final AudioRecorder _recorder;
  final bool routeLossIsFailure;
  final StreamController<CaptureEvent> _events = StreamController();
  final List<StreamSubscription<Object?>> _subscriptions = [];
  bool _over = false;
  Future<void>? _closing;

  @override
  Stream<CaptureEvent> get events => _events.stream;

  void listen(Stream<Uint8List> audio) {
    _subscriptions.addAll([
      audio.listen(
        (chunk) {
          if (!_over) _events.add(CaptureData(chunk));
        },
        onError: (Object _) => unawaited(_fail()),
        onDone: () => unawaited(_fail()),
      ),
      // This app never pauses the recorder, so a pause is the system's.
      _recorder.onStateChanged().listen((state) {
        if (state == RecordState.pause) _end(const CaptureInterrupted());
      }),
      _recorder.onStopped().listen((stop) {
        switch (stop.reason) {
          case RecordStopReason.stop:
            break;
          case RecordStopReason.routeChange when routeLossIsFailure:
            _end(const CaptureFailed(CaptureFailureKind.deviceUnavailable));
          case RecordStopReason.routeChange || RecordStopReason.interruption:
            _end(const CaptureInterrupted());
          case RecordStopReason.error:
            unawaited(_fail());
        }
      }),
    ]);
  }

  Future<void> _fail() async {
    if (_over) return;
    var kind = CaptureFailureKind.failed;
    try {
      if (!await _recorder.hasPermission(request: false)) {
        kind = CaptureFailureKind.permissionDenied;
      }
    } on Object {
      // The recorder is gone; the cause stays unknown.
    }
    _end(CaptureFailed(kind));
  }

  void _end(CaptureEvent event) {
    if (_over) return;
    _over = true;
    if (event is CaptureFailed) localSttLog(LocalSttEvent.captureFailed);
    _events.add(event);
  }

  @override
  Future<void> close() => _closing ??= _close();

  Future<void> _close() async {
    _over = true;
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    try {
      await _recorder.stop();
    } on Object {
      // Already stopped by the system.
    }
    await _recorder.dispose();
    unawaited(_events.close());
  }
}
