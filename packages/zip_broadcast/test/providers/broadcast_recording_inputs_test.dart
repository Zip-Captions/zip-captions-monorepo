import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_broadcast/src/models/audio_input_config.dart';
import 'package:zip_broadcast/src/models/broadcast_session_state.dart';
import 'package:zip_broadcast/src/providers/audio_input_config_notifier.dart';
import 'package:zip_broadcast/src/providers/broadcast_engine_source_provider.dart';
import 'package:zip_broadcast/src/providers/broadcast_recording_notifier.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle;

import '../helpers/fake_services.dart';
import '../helpers/mock_caption_bus.dart';
import '../helpers/mock_stt_engine.dart';

class _Engine extends MockSttEngine
    implements SttErrorSource, SttSessionEventSource {
  void Function(SttEngineError)? errors;
  void Function(SttSessionEvent)? events;
  bool disposed = false;

  /// Holds [initialize] open, as a model that is still loading does.
  Completer<void>? loading;
  bool interruptOnStart = false;

  @override
  Future<bool> initialize() async {
    await loading?.future;
    return super.initialize();
  }

  @override
  Future<bool> startListening({
    required String localeId,
    required void Function(SttResult result) onResult,
  }) async {
    final started = await super.startListening(
      localeId: localeId,
      onResult: onResult,
    );
    if (interruptOnStart) events!(SttSessionEvent.interrupted);
    return started;
  }

  @override
  void setErrorListener(void Function(SttEngineError error)? listener) =>
      errors = listener;

  @override
  void setSessionEventListener(
    void Function(SttSessionEvent event)? listener,
  ) => events = listener;

  @override
  void dispose() {
    disposed = true;
    super.dispose();
  }

  void fail() => errors!(
    const SttEngineError(SttEngineErrorKind.recognizerUnavailable),
  );
}

const _local = SelectionResult(
  outcome: SelectionOutcome.useLocal,
  reason: ReasonKind.fitsAndCoversLanguage,
  modelId: 'local',
);

/// Makes a new [_Engine] per call and remembers them by input.
class _Source implements InputEngineSource {
  final Map<String, List<_Engine>> engines = {};
  final Set<String> failingInit = {};
  final List<String> failedModels = [];
  final Map<String, String?> opened = {};
  SelectionResult selection = _local;
  SelectionResult? afterFailure;
  bool blocked = false;

  /// Applied to every engine made from now on.
  Completer<void>? loading;
  bool failStart = false;
  bool interruptOnStart = false;

  _Engine last(String input) => engines[input]!.last;

  InputEnginePlan _plan(SelectionResult selection) => InputEnginePlan(
    selection,
    blocked
        ? null
        : ({required inputId, captureDeviceId}) {
            opened[inputId] = captureDeviceId;
            final engine = _Engine()
              ..shouldFailInit = failingInit.contains(inputId)
              ..shouldFailStart = failStart
              ..loading = loading
              ..interruptOnStart = interruptOnStart;
            (engines[inputId] ??= []).add(engine);
            return engine;
          },
    displayName: 'Local model',
  );

  @override
  Future<InputEnginePlan> planInputs(String localeId) async => _plan(selection);

  @override
  Future<InputEnginePlan> planInputsAfterFailure(
    String localeId,
    String modelId,
  ) async {
    failedModels.add(modelId);
    failingInit.clear();
    return _plan(afterFailure ?? selection);
  }
}

class _Inputs extends AudioInputConfigNotifier {
  _Inputs(this.ids, this.microphones);
  final List<String> ids;

  /// The microphone of an input, where it is not one of its own.
  final Map<String, String?> microphones;

  @override
  List<AudioInputConfig> build() => [
    for (final id in ids)
      AudioInputConfig(
        deviceId: id,
        name: id,
        captureDeviceId: microphones.containsKey(id)
            ? microphones[id]
            : 'usb-$id',
      ),
  ];
}

void main() {
  late _Source source;
  late MockCaptionBus bus;

  setUp(() {
    source = _Source();
    bus = MockCaptionBus();
  });

  ProviderContainer containerWith({
    List<String> inputs = const ['a', 'b'],
    int limit = 4,
    Map<String, String?> microphones = const {},
  }) {
    final container = ProviderContainer(
      overrides: [
        captionBusProvider.overrideWithValue(bus),
        wakeLockServiceProvider.overrideWithValue(FakeWakeLockService()),
        resolvedLocaleIdProvider.overrideWithValue('en-US'),
        audioInputConfigNotifierProvider.overrideWith(
          () => _Inputs(inputs, microphones),
        ),
        broadcastEngineSourceProvider.overrideWithValue(source),
        broadcastInputLimitProvider.overrideWithValue(limit),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  Future<ProviderContainer> started({
    List<String> inputs = const ['a', 'b'],
  }) async {
    final container = containerWith(inputs: inputs);
    await container.read(broadcastRecordingNotifierProvider.notifier).start();
    return container;
  }

  BroadcastRecordingNotifier notifierOf(ProviderContainer c) =>
      c.read(broadcastRecordingNotifierProvider.notifier);

  Map<String, EngineSessionState> inputsOf(ProviderContainer c) =>
      switch (c.read(broadcastRecordingNotifierProvider)) {
        BroadcastActiveState(:final perEngineStates) => perEngineStates,
        BroadcastPausedState(:final perEngineStates) => perEngineStates,
        _ => fail('no session'),
      };

  void say(_Engine engine) => engine.emit(
    SttResult(
      text: 'words',
      isFinal: true,
      confidence: 1,
      timestamp: DateTime.utc(2026),
      sourceId: 'raw',
    ),
  );

  List<String> heard() => [
    for (final e in bus.published.whereType<SttResultEvent>())
      e.result.sourceId,
  ];

  test('BR12.2: an input that fails stops, and the others caption', () async {
    final container = await started();
    final failed = source.last('a')..fail();
    await pumpEventQueue();

    expect(
      container.read(broadcastRecordingNotifierProvider),
      isA<BroadcastActiveState>(),
    );
    expect(inputsOf(container)['a'], isA<EngineErrorState>());
    expect(failed.disposed, isTrue);
    say(failed);
    say(source.last('b'));
    expect(heard(), ['b']);
  });

  test('BR12.3: losing every input pauses with inputLost', () async {
    final container = await started();

    source.last('a').fail();
    source.last('b').fail();
    await pumpEventQueue();

    final state = container.read(broadcastRecordingNotifierProvider);
    expect(state, isA<BroadcastPausedState>());
    expect(
      (state as BroadcastPausedState).reason,
      BroadcastPauseReason.inputLost,
    );
    expect(
      bus.published.whereType<SessionStateEvent>().last.state,
      isA<PausedState>(),
    );
  });

  test('retry reopens one input with a new engine', () async {
    final container = await started();
    source.last('a').fail();
    await pumpEventQueue();

    await notifierOf(container).retryInput('a');

    expect(source.engines['a'], hasLength(2));
    expect(inputsOf(container)['a'], isA<EngineActiveState>());
    say(source.last('a'));
    expect(heard(), ['a']);
  });

  test('retry after every input was lost resumes the session', () async {
    final container = await started();
    source.last('a').fail();
    source.last('b').fail();
    await pumpEventQueue();

    await notifierOf(container).retryInput('b');

    expect(
      container.read(broadcastRecordingNotifierProvider),
      isA<BroadcastActiveState>(),
    );
    expect(inputsOf(container)['a'], isA<EngineErrorState>());
  });

  test('resuming the session reopens the errored inputs', () async {
    final container = await started();
    source.last('a').fail();
    source.last('b').fail();
    await pumpEventQueue();

    await notifierOf(container).resume();

    expect(
      inputsOf(container).values,
      everyElement(isA<EngineActiveState>()),
    );
  });

  test('BR12.2: nothing reopens by itself', () async {
    await started();
    source.last('a').fail();
    await pumpEventQueue();

    expect(source.engines['a'], hasLength(1));
  });

  test('inputs over the limit show an error', () async {
    final container = containerWith(limit: 1);
    await notifierOf(container).start();

    expect(inputsOf(container)['a'], isA<EngineActiveState>());
    expect(inputsOf(container)['b'], isA<EngineErrorState>());
    expect(source.engines.keys, ['a']);
  });

  test('a blocked start stays idle and says why', () async {
    const waiting = SelectionResult(
      outcome: SelectionOutcome.needsDownload,
      reason: ReasonKind.waitingForModel,
      modelId: 'local',
    );
    source
      ..blocked = true
      ..selection = waiting;
    final container = containerWith();

    await notifierOf(container).start();

    final state = container.read(broadcastRecordingNotifierProvider);
    expect((state as BroadcastIdleState).lastError, isNotNull);
    expect(
      container.read(sessionEngineStatusNotifierProvider).selection?.reason,
      ReasonKind.waitingForModel,
    );
  });

  test('BR1.6: a model that fails to load is planned around once', () async {
    source.failingInit.addAll(['a', 'b']);

    final container = await started();

    expect(source.failedModels, ['local']);
    expect(
      inputsOf(container).values,
      everyElement(isA<EngineActiveState>()),
    );
  });

  test('a microphone that will not open is not planned around', () async {
    source.failStart = true;
    final container = containerWith();

    await notifierOf(container).start();

    expect(source.failedModels, isEmpty);
    expect(
      container.read(broadcastRecordingNotifierProvider),
      isA<BroadcastIdleState>(),
    );
  });

  test('Stop while a retry loads the model opens no microphone', () async {
    final container = await started();
    source.last('a').fail();
    source.last('b').fail();
    await pumpEventQueue();
    source.loading = Completer();

    final retry = notifierOf(container).retryInput('a');
    await pumpEventQueue();
    await notifierOf(container).stop();
    source.loading!.complete();
    await retry;

    expect(source.last('a').startCount, 0);
    expect(source.last('a').disposed, isTrue);
    expect(
      container.read(broadcastRecordingNotifierProvider),
      isA<BroadcastStoppedState>(),
    );
  });

  test('Stop during Resume leaves the session stopped', () async {
    final container = await started();
    source.last('a').fail();
    source.last('b').fail();
    await pumpEventQueue();
    source.loading = Completer();

    final resume = notifierOf(container).resume();
    // A second tap does nothing while the first is running.
    await notifierOf(container).resume();
    await pumpEventQueue();
    expect(source.engines['a'], hasLength(2));
    await notifierOf(container).stop();
    source.loading!.complete();
    await resume;

    expect(
      container.read(broadcastRecordingNotifierProvider),
      isA<BroadcastStoppedState>(),
    );
    expect(source.engines['b'], hasLength(1));
  });

  test('an interruption while starting pauses the session', () async {
    source.interruptOnStart = true;

    final container = await started();

    expect(
      container.read(broadcastRecordingNotifierProvider),
      isA<BroadcastPausedState>(),
    );
    expect(
      container.read(sessionEngineStatusNotifierProvider).interrupted,
      isTrue,
    );
  });

  test('BR11.5: behind is shown until caught up', () async {
    final container = await started();
    bool behind() => container.read(sessionEngineStatusNotifierProvider).behind;

    source.last('a').events!(SttSessionEvent.behind);
    expect(behind(), isTrue);
    source.last('a').events!(SttSessionEvent.caughtUp);
    expect(behind(), isFalse);
  });

  test('an input that fails mid-sentence has its words made final', () async {
    final container = await started();
    source.last('a')
      ..emit(
        SttResult(
          text: 'half a',
          isFinal: false,
          confidence: 1,
          timestamp: DateTime.utc(2026),
          sourceId: 'raw',
        ),
      )
      ..fail();
    await pumpEventQueue();

    final results = bus.published.whereType<SttResultEvent>().toList();
    expect(results.last.result.isFinal, isTrue);
    expect(results.last.result.sourceId, 'a');
    expect(results, hasLength(2));
    expect(inputsOf(container)['a'], isA<EngineErrorState>());
  });

  test('D5: each input opens its own device', () async {
    await started();

    expect(source.opened, {'a': 'usb-a', 'b': 'usb-b'});
  });

  test('D5: a lone input may use the system default', () async {
    final container = containerWith(
      inputs: ['a'],
      microphones: {'a': null},
    );
    await notifierOf(container).start();

    expect(source.opened, {'a': null});
  });

  for (final (name, microphones, opened) in [
    ('the same device', {'a': 'usb', 'b': 'usb'}, {'a': 'usb'}),
    ('both the default', {'a': null, 'b': null}, {'a': null}),
    ('a default beside a device', {'a': null, 'b': 'usb'}, {'b': 'usb'}),
  ]) {
    test('BR12.6: two inputs, $name, open one microphone', () async {
      final container = containerWith(microphones: microphones);
      await notifierOf(container).start();

      expect(source.opened, opened);
      final refused = ['a', 'b'].singleWhere((id) => !opened.containsKey(id));
      expect(
        inputsOf(container)[refused],
        isA<EngineErrorState>().having(
          (e) => e.message,
          'message',
          sharedMicrophoneError,
        ),
      );

      // Neither a retry nor a resume opens it.
      await notifierOf(container).retryInput(refused);
      await notifierOf(container).pause();
      await notifierOf(container).resume();
      expect(source.opened, opened);
    });
  }

  test('the engine in use is recorded', () async {
    final container = await started();

    expect(
      container.read(sessionEngineStatusNotifierProvider).engineName,
      'Local model',
    );
  });
}
