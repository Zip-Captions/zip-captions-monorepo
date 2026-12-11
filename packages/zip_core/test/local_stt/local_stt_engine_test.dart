import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:zip_core/src/local_stt/audio/pcm_capture_service.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/engine/local_stt_engine.dart';
import 'package:zip_core/src/local_stt/host/host_messages.dart';
import 'package:zip_core/src/local_stt/host/recogniser_client.dart';
import 'package:zip_core/src/models/stt_result.dart';
import 'package:zip_core/src/stt/stt_error_source.dart';
import 'package:zip_core/src/stt/stt_session_event_source.dart';

import '../helpers/fake_recogniser.dart';
import '../helpers/local_stt_generators.dart';
import '../helpers/pbt.dart';

final ModelEntry _model = genModelEntry(Random(1), modelId: 'model').copyWith(
  displayName: 'Test model',
  languages: const [
    LanguageCoverage(
      languageCode: 'en',
      defaultModelTag: 'en-US',
      locales: [LocaleMapping(appLocaleId: 'en-US', modelTag: 'en-US')],
    ),
  ],
);

const _files = RecogniserModel(
  modelId: 'model',
  encoder: 'e',
  decoder: 'd',
  joiner: 'j',
  tokens: 't',
);

/// Words that cannot occur in a log message by chance.
List<String> _words(Random r) => List.generate(
  1 + r.nextInt(6),
  (_) => 'zq${r.nextInt(1 << 30)}xv',
);

void main() {
  late FakeRecogniserClient client;
  late FakePcmCaptureService capture;
  late LocalSttEngine engine;
  late List<SttResult> results;
  late List<SttEngineError> errors;
  late List<SttSessionEvent> events;
  late List<Duration> delays;

  void build({String? deviceId}) {
    client = FakeRecogniserClient();
    capture = FakePcmCaptureService();
    results = [];
    errors = [];
    events = [];
    delays = [];
    engine =
        LocalSttEngine(
            model: _model,
            files: _files,
            client: client,
            capture: capture,
            captureDeviceId: deviceId,
            onResultDelay: delays.add,
          )
          ..setErrorListener(errors.add)
          ..setSessionEventListener(events.add);
  }

  setUp(build);

  Future<void> start({String localeId = 'en-US'}) async {
    expect(await engine.initialize(), isTrue);
    expect(
      await engine.startListening(localeId: localeId, onResult: results.add),
      isTrue,
    );
  }

  test('disposed while loading, it keeps no recogniser', () async {
    final loading = engine.initialize();
    engine.dispose();

    expect(await loading, isFalse);
    await pumpEventQueue();
    expect(client.released, client.acquired);
    expect(
      await engine.startListening(localeId: 'en-US', onResult: results.add),
      isFalse,
    );
    expect(capture.opened, isEmpty);
  });

  test('it is identified by its model and works offline', () {
    expect(engine.engineId, 'model');
    expect(engine.displayName, 'Test model');
    expect(engine.requiresNetwork, isFalse);
    expect(engine.requiresDownload, isTrue);
    expect(engine.requiresMicrophone, isTrue);
  });

  test('BR11.4: results carry confidence 1 and the model id', () async {
    await start();

    client.streams.single.result('hello');
    client.streams.single.result('hello there', isFinal: true);
    await pumpEventQueue();

    expect(
      [for (final r in results) (r.text, r.isFinal)],
      [('hello', false), ('hello there', true)],
    );
    expect(results.first.confidence, 1.0);
    expect(results.first.sourceId, 'model');
  });

  test('audio goes to the stream and delays are numbers', () async {
    await start();

    capture.current.send(CaptureData(Uint8List.fromList([1, 2])));
    await pumpEventQueue();
    client.streams.single.result('a');
    await pumpEventQueue();

    expect(client.streams.single.fed, [1, 2]);
    expect(delays, hasLength(1));
  });

  test('the chosen capture device is opened', () async {
    build(deviceId: 'usb');
    await start();

    expect(capture.requested, ['usb']);
  });

  test('a locale the model does not cover does not start', () async {
    await engine.initialize();

    final started = await engine.startListening(
      localeId: 'de-DE',
      onResult: results.add,
    );

    expect(started, isFalse);
    expect(capture.opened, isEmpty);
  });

  test('a load failure fails initialize', () async {
    client.failLoad = true;

    expect(await engine.initialize(), isFalse);
  });

  test('a capture failure at start does not start', () async {
    capture.failWith = CaptureFailureKind.deviceUnavailable;
    await engine.initialize();

    final started = await engine.startListening(
      localeId: 'en-US',
      onResult: results.add,
    );

    expect(started, isFalse);
  });

  test('BR11.3: stop closes the capture, then takes the final text', () async {
    await start();
    client.streams.single.pending = 'last words';

    await engine.stopListening();

    expect(capture.current.closed, isTrue);
    expect(client.streams.single.finished, isTrue);
    expect(results.single.text, 'last words');
    expect(results.single.isFinal, isTrue);
  });

  test('pause releases the microphone; resume opens a new stream', () async {
    await start();

    expect(await engine.pause(), isTrue);
    expect(capture.current.closed, isTrue);
    expect(await engine.resume(), isTrue);

    expect(capture.opened, hasLength(2));
    expect(client.streams, hasLength(2));
    expect(client.acquired, 1);
  });

  test('BR11.5: dispose gives up the recogniser once', () async {
    await start();

    engine
      ..dispose()
      ..dispose();
    await pumpEventQueue();

    expect(client.released, 1);
    expect(capture.current.closed, isTrue);
  });

  test('BR6.4: an interruption is a session event', () async {
    await start();

    capture.current.send(const CaptureInterrupted());
    await pumpEventQueue();

    expect(events, [SttSessionEvent.interrupted]);
    expect(errors, isEmpty);
  });

  test('BR11.5: behind and caught up are session events', () async {
    await start();

    client.streams.single
      ..send(const HostBehind(0, 1))
      ..send(const HostCaughtUp(0));
    await pumpEventQueue();

    expect(events, [SttSessionEvent.behind, SttSessionEvent.caughtUp]);
  });

  for (final (kind, expected) in [
    (CaptureFailureKind.permissionDenied, SttEngineErrorKind.permissionRevoked),
    (CaptureFailureKind.failed, SttEngineErrorKind.recognizerUnavailable),
  ]) {
    test('BR11.6: a ${kind.name} capture is one lasting error', () async {
      await start();

      capture.current.send(CaptureFailed(kind));
      await pumpEventQueue();

      expect(errors.single.kind, expected);
      expect(capture.current.closed, isTrue);
      expect(client.streams.single.closed, isTrue);
    });
  }

  test('a host failure is reported and the next start reloads', () async {
    await start();

    client.streams.single.send(
      const HostStreamError(0, StreamErrorKind.hostFailed),
    );
    await pumpEventQueue();

    expect(errors.single.kind, SttEngineErrorKind.recognizerUnavailable);
    expect(client.released, 1);

    await engine.stopListening();
    await start();
    expect(client.acquired, 2);
  });

  const Glados<List<String>>(_words).test(
    'TP-15: no recognised text reaches the log',
    (words) async {
      final records = <String>[];
      Logger.root.level = Level.ALL;
      final subscription = Logger.root.onRecord.listen(
        (record) => records.add(
          '${record.message} ${record.error} ${record.stackTrace}',
        ),
      );
      build();
      await start();

      for (final word in words) {
        client.streams.single.result(word);
        client.streams.single.result('$word done', isFinal: true);
      }
      client.streams.single.pending = words.last;
      await engine.stopListening();
      await engine.startListening(localeId: 'en-US', onResult: results.add);
      expect(await engine.pause(), isTrue);
      expect(await engine.resume(), isTrue);
      client.streams.last.send(
        const HostStreamError(0, StreamErrorKind.decodeFailed),
      );
      await pumpEventQueue();
      engine.dispose();
      await subscription.cancel();

      expect(results, isNotEmpty);
      for (final word in words) {
        expect(records.where((r) => r.contains(word)), isEmpty);
      }
    },
  );
}
