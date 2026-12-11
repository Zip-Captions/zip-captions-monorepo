import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:zip_core/src/local_stt/selection/selection_result.dart';
import 'package:zip_core/src/local_stt/session/session_engine_picker.dart';
import 'package:zip_core/src/local_stt/session/session_engine_providers.dart';
import 'package:zip_core/src/models/recording_error.dart';
import 'package:zip_core/src/models/recording_error_factories.dart';
import 'package:zip_core/src/models/recording_state.dart';
import 'package:zip_core/src/models/wake_lock_settings.dart';
import 'package:zip_core/src/providers/caption_bus_provider.dart';
import 'package:zip_core/src/providers/recording_state_notifier.dart';
import 'package:zip_core/src/providers/resolved_locale_id_provider.dart';
import 'package:zip_core/src/providers/stt_session_manager_provider.dart';
import 'package:zip_core/src/providers/wake_lock_service_provider.dart';
import 'package:zip_core/src/services/caption/caption_bus.dart';
import 'package:zip_core/src/stt/stt_session_event_source.dart';

import '../helpers/fake_preferences.dart';
import '../helpers/mock_stt_engine.dart';
import '../helpers/mock_stt_session_manager.dart';
import '../helpers/mock_wake_lock_service.dart';

const _local = EnginePick(
  SelectionResult(
    outcome: SelectionOutcome.useLocal,
    reason: ReasonKind.fitsAndCoversLanguage,
    modelId: 'local',
  ),
  null,
);

class _Picker implements SessionEnginePicker {
  _Picker(this.first, [this.second]);

  final EnginePick first;
  final EnginePick? second;
  final List<String> failed = [];
  int releases = 0;

  @override
  Future<EnginePick> pick(String localeId) async => first;

  @override
  Future<EnginePick> pickAfterFailure(String localeId, String modelId) async {
    failed.add(modelId);
    return second!;
  }

  @override
  void useAutomaticOnce() {}

  @override
  Future<void> release() async => releases++;
}

void main() {
  late MockSttSessionManager manager;
  late CaptionBus bus;
  late void Function(SttSessionEvent)? events;
  late Map<String, bool> initializes;

  final localEngine = MockSttEngine(engineId: 'local', displayName: 'Local');
  final deviceEngine = MockSttEngine(engineId: 'platform');
  final local = EnginePick(_local.selection, localEngine);
  final fallback = EnginePick(
    const SelectionResult(
      outcome: SelectionOutcome.useDeviceFallback,
      reason: ReasonKind.localFailedUsingDevice,
    ),
    deviceEngine,
  );
  const blocked = EnginePick(
    SelectionResult(
      outcome: SelectionOutcome.blocked,
      reason: ReasonKind.explicitChoiceNotInstalled,
    ),
    null,
  );

  setUp(() {
    manager = MockSttSessionManager();
    bus = CaptionBus();
    events = null;
    initializes = {'local': true, 'platform': true};
    when(() => manager.sessionEventListener = any()).thenAnswer((invocation) {
      events =
          invocation.positionalArguments.single
              as void Function(SttSessionEvent)?;
      return null;
    });
    when(
      () => manager.initialize(
        engineId: any(named: 'engineId'),
        localeId: any(named: 'localeId'),
        onResult: any(named: 'onResult'),
        onError: any(named: 'onError'),
      ),
    ).thenAnswer(
      (i) async => initializes[i.namedArguments[#engineId]]!,
    );
    when(manager.startListening).thenAnswer((_) async => true);
    when(manager.pause).thenAnswer((_) async => true);
    when(manager.resume).thenAnswer((_) async => true);
    when(manager.stop).thenAnswer((_) async {});
  });

  tearDown(() => bus.dispose());

  ProviderContainer containerWith(_Picker picker) {
    final wakeLock = MockWakeLockService();
    when(wakeLock.acquire).thenAnswer((_) async {});
    when(wakeLock.release).thenAnswer((_) async {});
    when(wakeLock.onPause).thenAnswer((_) async {});
    when(() => wakeLock.settings).thenReturn(const WakeLockSettings());
    final container = ProviderContainer(
      overrides: [
        emptyPreferencesOverride,
        captionBusProvider.overrideWithValue(bus),
        sttSessionManagerProvider.overrideWithValue(manager),
        wakeLockServiceProvider.overrideWithValue(wakeLock),
        resolvedLocaleIdProvider.overrideWithValue('en-US'),
        sessionEnginePickerProvider.overrideWithValue(picker),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('the picked engine starts and is shown', () async {
    final picker = _Picker(local);
    final container = containerWith(picker);

    await container.read(recordingStateNotifierProvider.notifier).start();

    expect(
      container.read(recordingStateNotifierProvider),
      isA<RecordingActiveState>(),
    );
    final status = container.read(sessionEngineStatusNotifierProvider);
    expect(status.engineName, 'Local');
    expect(status.preparing, isFalse);
    expect(picker.releases, 0);
  });

  test('BR1.6: a local engine that fails is replaced for this start', () async {
    initializes['local'] = false;
    final picker = _Picker(local, fallback);
    final container = containerWith(picker);

    await container.read(recordingStateNotifierProvider.notifier).start();

    expect(picker.failed, ['local']);
    expect(
      container.read(recordingStateNotifierProvider),
      isA<RecordingActiveState>(),
    );
    expect(
      container.read(sessionEngineStatusNotifierProvider).selection?.reason,
      ReasonKind.localFailedUsingDevice,
    );
  });

  test('BR1.5: a blocked pick starts nothing and says why', () async {
    final picker = _Picker(blocked);
    final container = containerWith(picker);
    final notifier = container.read(recordingStateNotifierProvider.notifier);

    await notifier.start();

    expect(container.read(recordingStateNotifierProvider), isA<IdleState>());
    expect(notifier.lastError, isNotNull);
    expect(
      container.read(sessionEngineStatusNotifierProvider).selection?.reason,
      ReasonKind.explicitChoiceNotInstalled,
    );
    verifyNever(manager.startListening);
  });

  test('BR11.5: stopping releases the local engine', () async {
    final picker = _Picker(local);
    final container = containerWith(picker);
    final notifier = container.read(recordingStateNotifierProvider.notifier);
    await notifier.start();

    await notifier.stop();
    await pumpEventQueue();

    expect(picker.releases, 1);
  });

  test('BR6.4: an interruption pauses with a notice until resumed', () async {
    final container = containerWith(_Picker(local));
    final notifier = container.read(recordingStateNotifierProvider.notifier);
    await notifier.start();

    events!(SttSessionEvent.interrupted);
    await pumpEventQueue();

    expect(container.read(recordingStateNotifierProvider), isA<PausedState>());
    expect(
      container.read(sessionEngineStatusNotifierProvider).interrupted,
      isTrue,
    );

    await notifier.resume();
    expect(
      container.read(sessionEngineStatusNotifierProvider).interrupted,
      isFalse,
    );
  });

  test('BR1.7: a local engine that fails mid-session and cannot restart stops '
      'the session, with no switch to another engine', () async {
    late void Function(RecordingError) emitError;
    when(
      () => manager.initialize(
        engineId: any(named: 'engineId'),
        localeId: any(named: 'localeId'),
        onResult: any(named: 'onResult'),
        onError: any(named: 'onError'),
      ),
    ).thenAnswer((i) async {
      emitError = i.namedArguments[#onError] as void Function(RecordingError);
      return true;
    });
    when(
      () => manager.handleEngineError(any()),
    ).thenAnswer((_) async => false);
    final picker = _Picker(local, fallback);
    final container = containerWith(picker);
    final notifier = container.read(recordingStateNotifierProvider.notifier);
    await notifier.start();

    emitError(RecordingErrorFactories.engineStartFailed());
    await pumpEventQueue();

    expect(container.read(recordingStateNotifierProvider), isA<StoppedState>());
    expect(notifier.lastError, isNotNull);
    expect(picker.failed, isEmpty);
    expect(picker.releases, 1);
    expect(
      container.read(sessionEngineStatusNotifierProvider).engineName,
      'Local',
    );
  });

  test('BR11.5: behind is shown until caught up', () async {
    final container = containerWith(_Picker(local));
    await container.read(recordingStateNotifierProvider.notifier).start();
    bool behind() => container.read(sessionEngineStatusNotifierProvider).behind;

    events!(SttSessionEvent.behind);
    expect(behind(), isTrue);
    events!(SttSessionEvent.caughtUp);
    expect(behind(), isFalse);
  });
}
