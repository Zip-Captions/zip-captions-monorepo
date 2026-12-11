import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:zip_core/src/local_stt/silence/silence_policy_provider.dart';
import 'package:zip_core/src/models/recording_state.dart';
import 'package:zip_core/src/models/stt_result.dart';
import 'package:zip_core/src/models/wake_lock_settings.dart';
import 'package:zip_core/src/providers/base_settings_notifier.dart';
import 'package:zip_core/src/providers/caption_bus_provider.dart';
import 'package:zip_core/src/providers/recording_state_notifier.dart';
import 'package:zip_core/src/providers/resolved_locale_id_provider.dart';
import 'package:zip_core/src/providers/session_stop_reason_provider.dart';
import 'package:zip_core/src/providers/stt_engine_provider.dart';
import 'package:zip_core/src/providers/stt_session_manager_provider.dart';
import 'package:zip_core/src/providers/wake_lock_service_provider.dart';
import 'package:zip_core/src/services/caption/caption_bus.dart';

import '../helpers/fake_preferences.dart';
import '../helpers/mock_stt_engine.dart';
import '../helpers/mock_stt_session_manager.dart';
import '../helpers/mock_wake_lock_service.dart';
import '../helpers/pbt.dart' as pbt;

class _Harness {
  _Harness({FakePreferences? preferences})
    : preferences = preferences ?? FakePreferences() {
    when(
      () => manager.initialize(
        engineId: any(named: 'engineId'),
        localeId: any(named: 'localeId'),
        onResult: any(named: 'onResult'),
        onError: any(named: 'onError'),
      ),
    ).thenAnswer((inv) async {
      emitResult = inv.namedArguments[#onResult] as void Function(SttResult);
      return true;
    });
    when(manager.startListening).thenAnswer((_) async => true);
    when(manager.pause).thenAnswer((_) async => true);
    when(manager.resume).thenAnswer((_) async => true);
    when(manager.stop).thenAnswer((_) async {});
    when(wakeLock.acquire).thenAnswer((_) async {});
    when(wakeLock.release).thenAnswer((_) async {});
    when(wakeLock.onPause).thenAnswer((_) async {});
    when(() => wakeLock.settings).thenReturn(const WakeLockSettings());

    container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(this.preferences),
        captionBusProvider.overrideWithValue(captionBus),
        sttSessionManagerProvider.overrideWithValue(manager),
        wakeLockServiceProvider.overrideWithValue(wakeLock),
        sttEngineProvider.overrideWithValue(MockSttEngine()),
        resolvedLocaleIdProvider.overrideWithValue('en-US'),
      ],
    );
  }

  final FakePreferences preferences;
  final captionBus = CaptionBus();
  final manager = MockSttSessionManager();
  final wakeLock = MockWakeLockService();
  late final ProviderContainer container;
  void Function(SttResult) emitResult = (_) => fail('onResult not captured');

  RecordingStateNotifier get notifier =>
      container.read(recordingStateNotifierProvider.notifier);
  SilencePolicyNotifier get silence =>
      container.read(silencePolicyNotifierProvider.notifier);
  RecordingState get state => container.read(recordingStateNotifierProvider);
  SessionStopReason? get reason =>
      container.read(sessionStopReasonNotifierProvider);

  void dispose() {
    container.dispose();
    captionBus.dispose();
  }
}

void _settle(FakeAsync async, [Duration d = Duration.zero]) {
  async
    ..flushMicrotasks()
    ..elapse(d)
    ..flushMicrotasks();
}

SttResult _result() => SttResult(
  text: 'the same words',
  isFinal: false,
  confidence: 1,
  timestamp: DateTime.utc(2026, 12, 10),
  sourceId: 'default',
);

void _start(FakeAsync async, _Harness h) {
  unawaited(h.notifier.start());
  _settle(async);
  expect(h.state, isA<RecordingActiveState>());
}

enum _Op {
  result,
  waitShort,
  waitLong,
  pause,
  resume,
  disable,
  enable,
  oneMinute,
  threeMinutes,
}

/// The silence timer as the rules state it (BR8.2, BR8.4, BR8.5).
class _Model {
  bool enabled = true;
  int minutes = 5;
  bool paused = false;
  bool stopped = false;
  Duration idle = Duration.zero;

  Duration get timeout => Duration(minutes: minutes);

  void apply(_Op op) {
    if (stopped) return;
    switch (op) {
      case _Op.result:
        if (!paused) idle = Duration.zero;
      case _Op.waitShort:
        _wait(const Duration(seconds: 40));
      case _Op.waitLong:
        _wait(const Duration(minutes: 2, seconds: 30));
      case _Op.pause:
        paused = true;
      case _Op.resume:
        if (paused) idle = Duration.zero;
        paused = false;
      case _Op.disable:
        _change(enabled: false, minutes: minutes);
      case _Op.enable:
        _change(enabled: true, minutes: minutes);
      case _Op.oneMinute:
        _change(enabled: enabled, minutes: 1);
      case _Op.threeMinutes:
        _change(enabled: enabled, minutes: 3);
    }
  }

  void _change({required bool enabled, required int minutes}) {
    // Only a change of the effective timeout restarts the timer.
    final before = this.enabled ? this.minutes : null;
    this.enabled = enabled;
    this.minutes = minutes;
    if (before != (enabled ? minutes : null)) idle = Duration.zero;
  }

  void _wait(Duration d) {
    if (paused || !enabled) return;
    idle += d;
    if (idle >= timeout) stopped = true;
  }
}

void main() {
  group('BR8.2, BR8.5: the silence setting drives the stop', () {
    test('a disabled rule never stops the session', () {
      fakeAsync((async) {
        final h = _Harness(
          preferences: FakePreferences()..values['silence.enabled'] = false,
        );
        _start(async, h);
        _settle(async, const Duration(hours: 3));
        expect(h.state, isA<RecordingActiveState>());
        expect(h.reason, isNull);
        h.dispose();
      });
    });

    test('the stored minutes are used', () {
      fakeAsync((async) {
        final h = _Harness(
          preferences: FakePreferences()..values['silence.minutes'] = 2,
        );
        _start(async, h);
        _settle(async, const Duration(seconds: 119));
        expect(h.state, isA<RecordingActiveState>());
        _settle(async, const Duration(seconds: 1));
        expect(h.state, isA<StoppedState>());
        expect(h.reason, SessionStopReason.inactivity);
        h.dispose();
      });
    });

    test('new minutes restart a running timer from now', () {
      fakeAsync((async) {
        final h = _Harness();
        _start(async, h);
        _settle(async, const Duration(minutes: 4));
        unawaited(h.silence.setMinutes(2));
        _settle(async, const Duration(seconds: 119));
        expect(h.state, isA<RecordingActiveState>());
        _settle(async, const Duration(seconds: 1));
        expect(h.state, isA<StoppedState>());
        h.dispose();
      });
    });

    test('disabling cancels and enabling starts it while recording', () {
      fakeAsync((async) {
        final h = _Harness();
        _start(async, h);
        unawaited(h.silence.setEnabled(enabled: false));
        _settle(async, const Duration(hours: 1));
        expect(h.state, isA<RecordingActiveState>());
        unawaited(h.silence.setEnabled(enabled: true));
        _settle(async, const Duration(minutes: 5));
        expect(h.state, isA<StoppedState>());
        h.dispose();
      });
    });

    test('a change while paused arms nothing', () {
      fakeAsync((async) {
        final h = _Harness();
        _start(async, h);
        unawaited(h.notifier.pause());
        _settle(async);
        unawaited(h.silence.setMinutes(1));
        _settle(async, const Duration(minutes: 10));
        expect(h.state, isA<PausedState>());
        h.dispose();
      });
    });
  });

  group('TP-9: the silence timer matches its model', () {
    final sequences = pbt.any.listWithLengthInRange(
      1,
      30,
      pbt.any.choose(_Op.values),
    );

    pbt.Glados<List<_Op>>(sequences).test('over generated commands', (ops) {
      fakeAsync((async) {
        final h = _Harness();
        final model = _Model();
        _start(async, h);
        for (var i = 0; i < ops.length; i++) {
          switch (ops[i]) {
            case _Op.result:
              if (!model.stopped) h.emitResult(_result());
              _settle(async);
            case _Op.waitShort:
              _settle(async, const Duration(seconds: 40));
            case _Op.waitLong:
              _settle(async, const Duration(minutes: 2, seconds: 30));
            case _Op.pause:
              unawaited(h.notifier.pause());
              _settle(async);
            case _Op.resume:
              unawaited(h.notifier.resume());
              _settle(async);
            case _Op.disable:
              unawaited(h.silence.setEnabled(enabled: false));
              _settle(async);
            case _Op.enable:
              unawaited(h.silence.setEnabled(enabled: true));
              _settle(async);
            case _Op.oneMinute:
              unawaited(h.silence.setMinutes(1));
              _settle(async);
            case _Op.threeMinutes:
              unawaited(h.silence.setMinutes(3));
              _settle(async);
          }
          model.apply(ops[i]);
          final why = 'ops: ${ops.sublist(0, i + 1)}';
          if (model.stopped) {
            expect(h.state, isA<StoppedState>(), reason: why);
          } else if (model.paused) {
            expect(h.state, isA<PausedState>(), reason: why);
          } else {
            expect(h.state, isA<RecordingActiveState>(), reason: why);
          }
        }
        h.dispose();
      });
    });
  });
}
