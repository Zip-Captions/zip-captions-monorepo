import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:zip_core/src/local_stt/audio/pcm_capture_service.dart';
import 'package:zip_core/src/local_stt/audio/record_pcm_capture_service.dart';

class _MockRecorder extends Mock implements AudioRecorder {}

void main() {
  late _MockRecorder recorder;
  late StreamController<Uint8List> audio;
  late StreamController<RecordState> states;
  late StreamController<RecordStop> stops;
  late bool permitted;

  const usb = InputDevice(id: 'usb-1', label: 'USB microphone');

  setUpAll(() => registerFallbackValue(const RecordConfig()));

  setUp(() {
    recorder = _MockRecorder();
    audio = StreamController();
    states = StreamController();
    stops = StreamController();
    permitted = true;
    when(
      () => recorder.hasPermission(request: any(named: 'request')),
    ).thenAnswer((_) async => permitted);
    when(() => recorder.listInputDevices()).thenAnswer((_) async => [usb]);
    when(
      () => recorder.startStream(any()),
    ).thenAnswer((_) async => audio.stream);
    when(() => recorder.onStateChanged()).thenAnswer((_) => states.stream);
    when(() => recorder.onStopped()).thenAnswer((_) => stops.stream);
    when(() => recorder.stop()).thenAnswer((_) async => null);
    when(() => recorder.dispose()).thenAnswer((_) async {});
  });

  RecordPcmCaptureService service({bool desktop = true}) =>
      RecordPcmCaptureService(
        createRecorder: () => recorder,
        canOpenSeveralInputs: desktop,
      );

  Matcher fails(CaptureFailureKind kind) => throwsA(
    isA<CaptureException>().having((e) => e.kind, 'kind', kind),
  );

  RecordConfig started() =>
      verify(() => recorder.startStream(captureAny())).captured.single
          as RecordConfig;

  Future<List<CaptureEvent>> collect(
    PcmCapture capture,
    void Function() act,
  ) async {
    final events = <CaptureEvent>[];
    capture.events.listen(events.add);
    act();
    await pumpEventQueue();
    return events;
  }

  test('BR6.1 and BR6.5: PCM16 16 kHz mono with processing off', () async {
    await service().open();

    final config = started();
    expect(config.encoder, AudioEncoder.pcm16bits);
    expect(config.sampleRate, 16000);
    expect(config.numChannels, 1);
    expect(config.autoGain, isFalse);
    expect(config.echoCancel, isFalse);
    expect(config.noiseSuppress, isFalse);
    expect(config.device, isNull);
  });

  test('BR6.3: the chosen device is opened', () async {
    await service().open(deviceId: 'usb-1');

    expect(started().device, usb);
  });

  test('a chosen device that is gone is an error, not the default', () async {
    await expectLater(
      service().open(deviceId: 'gone'),
      fails(CaptureFailureKind.deviceUnavailable),
    );
    verifyNever(() => recorder.startStream(any()));
    verify(() => recorder.dispose()).called(1);
  });

  test('refused permission is reported', () async {
    permitted = false;

    await expectLater(
      service().open(),
      fails(CaptureFailureKind.permissionDenied),
    );
  });

  test('a start failure is reported and the recorder released', () async {
    when(() => recorder.startStream(any())).thenThrow(StateError('no'));

    await expectLater(service().open(), fails(CaptureFailureKind.failed));
    verify(() => recorder.dispose()).called(1);
  });

  test('audio is passed through', () async {
    final capture = await service().open();

    final events = await collect(
      capture,
      () => audio.add(Uint8List.fromList([1, 2, 3])),
    );

    expect((events.single as CaptureData).pcm16, [1, 2, 3]);
  });

  test('BR6.4: a pause by the system is one interruption', () async {
    final capture = await service().open();

    final events = await collect(capture, () {
      states
        ..add(RecordState.record)
        ..add(RecordState.pause);
      stops.add(const RecordStop(reason: RecordStopReason.interruption));
    });

    expect(events.single, isA<CaptureInterrupted>());
  });

  test('BR12.2: with several inputs, a lost device fails that one', () async {
    final capture = await service().open();
    expect(started().audioRouteChange, AudioRouteChangeMode.stop);

    final events = await collect(capture, () {
      stops.add(const RecordStop(reason: RecordStopReason.routeChange));
    });

    expect(
      (events.single as CaptureFailed).kind,
      CaptureFailureKind.deviceUnavailable,
    );
  });

  test('BR6.4: on a phone, a lost device is an interruption', () async {
    final capture = await service(desktop: false).open();

    final events = await collect(capture, () {
      stops.add(const RecordStop(reason: RecordStopReason.routeChange));
    });

    expect(events.single, isA<CaptureInterrupted>());
  });

  test('BR6.4: revoked permission mid-capture is a failure', () async {
    final capture = await service().open();

    final events = await collect(capture, () {
      permitted = false;
      stops.add(const RecordStop(reason: RecordStopReason.error));
    });

    expect(
      (events.single as CaptureFailed).kind,
      CaptureFailureKind.permissionDenied,
    );
  });

  test('a stream that ends or errors is a failure', () async {
    final capture = await service().open();

    final events = await collect(capture, () {
      audio.addError(StateError('lost'));
      unawaited(audio.close());
    });

    expect((events.single as CaptureFailed).kind, CaptureFailureKind.failed);
  });

  test('BR6.3: close releases the microphone and sends nothing more', () async {
    final capture = await service().open();
    final events = <CaptureEvent>[];
    final done = capture.events.listen(events.add).asFuture<void>();

    await capture.close();
    await capture.close();
    await done;

    expect(events, isEmpty);
    verify(() => recorder.stop()).called(1);
    verify(() => recorder.dispose()).called(1);
  });

  test('devices are listed and the capability reported', () async {
    final listed = await service().devices();

    expect(listed.single.id, 'usb-1');
    expect(listed.single.name, 'USB microphone');
    expect(service().canOpenSeveralInputs, isTrue);
    expect(service(desktop: false).canOpenSeveralInputs, isFalse);
  });
}
