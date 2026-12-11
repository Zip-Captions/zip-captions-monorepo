import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_broadcast/src/models/audio_input_config.dart';
import 'package:zip_broadcast/src/models/broadcast_session_state.dart';
import 'package:zip_broadcast/src/providers/audio_input_config_notifier.dart';
import 'package:zip_broadcast/src/providers/broadcast_recording_notifier.dart';
import 'package:zip_broadcast/src/providers/stt_engine_factory_provider.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle;

import '../helpers/fake_services.dart';
import '../helpers/mock_caption_bus.dart';
import '../helpers/mock_stt_engine.dart';

class _Inputs extends AudioInputConfigNotifier {
  @override
  List<AudioInputConfig> build() => const [
    AudioInputConfig(deviceId: 'a', name: 'a', captureDeviceId: 'mic-a'),
    AudioInputConfig(deviceId: 'b', name: 'b', captureDeviceId: 'mic-b'),
  ];
}

SttResult _words() => SttResult(
  text: 'the same words',
  isFinal: false,
  confidence: 1,
  timestamp: DateTime.utc(2026),
  sourceId: 'raw',
);

void _settle(FakeAsync async, [Duration d = Duration.zero]) {
  async
    ..flushMicrotasks()
    ..elapse(d)
    ..flushMicrotasks();
}

void main() {
  late SharedPreferences prefs;
  late MockCaptionBus bus;
  late Map<String, MockSttEngine> engines;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    bus = MockCaptionBus();
    engines = {};
  });

  ProviderContainer containerWith({bool enabled = true}) {
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        captionBusProvider.overrideWithValue(bus),
        wakeLockServiceProvider.overrideWithValue(FakeWakeLockService()),
        resolvedLocaleIdProvider.overrideWithValue('en-US'),
        audioInputConfigNotifierProvider.overrideWith(_Inputs.new),
        silenceDefaultsProvider.overrideWithValue(
          SilencePolicy(
            enabled: enabled,
            minutes: 2,
            action: SilenceAction.pause,
          ),
        ),
        for (final id in ['a', 'b'])
          sttEngineFactoryProvider(
            id,
          ).overrideWith((_) => engines[id] = MockSttEngine()),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  BroadcastSessionState stateOf(ProviderContainer c) =>
      c.read(broadcastRecordingNotifierProvider);

  void start(FakeAsync async, ProviderContainer container) {
    unawaited(
      container.read(broadcastRecordingNotifierProvider.notifier).start(),
    );
    _settle(async);
    expect(stateOf(container), isA<BroadcastActiveState>());
  }

  test('BR8.3: silence pauses every input and says it was automatic', () {
    fakeAsync((async) {
      final container = containerWith();
      start(async, container);

      _settle(async, const Duration(minutes: 2));

      final state = stateOf(container);
      expect(state, isA<BroadcastPausedState>());
      expect(
        (state as BroadcastPausedState).reason,
        BroadcastPauseReason.silence,
      );
      expect(engines.values.map((e) => e.pauseCount), [1, 1]);
      expect(
        bus.published.whereType<SessionStateEvent>().last.state,
        isA<PausedState>(),
      );
    });
  });

  test('BR8.4: a result from any input restarts the one timer', () {
    fakeAsync((async) {
      final container = containerWith();
      start(async, container);

      _settle(async, const Duration(seconds: 90));
      engines['b']!.emit(_words());
      _settle(async, const Duration(seconds: 90));
      expect(stateOf(container), isA<BroadcastActiveState>());

      _settle(async, const Duration(seconds: 30));
      expect(stateOf(container), isA<BroadcastPausedState>());
    });
  });

  test('BR8.3: it stays paused until resumed by hand, then counts again', () {
    fakeAsync((async) {
      final container = containerWith();
      start(async, container);
      _settle(async, const Duration(hours: 1));
      expect(stateOf(container), isA<BroadcastPausedState>());

      unawaited(
        container.read(broadcastRecordingNotifierProvider.notifier).resume(),
      );
      _settle(async);
      expect(stateOf(container), isA<BroadcastActiveState>());
      _settle(async, const Duration(minutes: 2));
      expect(stateOf(container), isA<BroadcastPausedState>());
    });
  });

  test('BR8.3: disabled, silence changes nothing', () {
    fakeAsync((async) {
      final container = containerWith(enabled: false);
      start(async, container);
      _settle(async, const Duration(hours: 3));
      expect(stateOf(container), isA<BroadcastActiveState>());
    });
  });

  test('BR8.5: a change applies to the running session', () {
    fakeAsync((async) {
      final container = containerWith(enabled: false);
      start(async, container);
      final silence = container.read(silencePolicyNotifierProvider.notifier);

      unawaited(silence.setEnabled(enabled: true));
      _settle(async, const Duration(minutes: 2));

      expect(stateOf(container), isA<BroadcastPausedState>());
    });
  });
}
