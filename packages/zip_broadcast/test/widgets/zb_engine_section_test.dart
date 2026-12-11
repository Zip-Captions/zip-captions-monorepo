import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';
import 'package:zip_broadcast/src/models/broadcast_session_state.dart';
import 'package:zip_broadcast/src/providers/broadcast_engine_source_provider.dart';
import 'package:zip_broadcast/src/providers/broadcast_recording_notifier.dart';
import 'package:zip_broadcast/src/widgets/zb_engine_section.dart';
import 'package:zip_broadcast/src/widgets/zb_model_copy.dart';
import 'package:zip_core/src/local_stt/catalog/catalog_repository.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle;

class _Recording extends BroadcastRecordingNotifier {
  _Recording(this.initial);
  final BroadcastSessionState initial;
  int starts = 0;
  int resumes = 0;

  @override
  BroadcastSessionState build() => initial;

  @override
  Future<void> start() async => starts++;

  @override
  Future<void> resume() async => resumes++;

  final List<String> retried = [];

  @override
  Future<void> retryInput(String inputId) async => retried.add(inputId);
}

class _Status extends SessionEngineStatusNotifier {
  _Status(this.initial);
  final SessionEngineStatus initial;

  @override
  SessionEngineStatus build() => initial;
}

class _Downloads extends ModelDownloadController {
  _Downloads(this.model);
  final ModelEntry model;
  // Made on first use, inside the test's clock.
  late final installed = Completer<bool>();

  @override
  Map<String, InstallProgress> build() => const {};

  @override
  Future<ModelEntry?> modelToOffer(String localeId) async => model;

  bool alreadyInstalled = false;

  @override
  Future<bool> isInstalled(ModelEntry model) async => alreadyInstalled;

  @override
  Future<bool> download(ModelEntry model) {
    state = {
      model.modelId: InstallProgress(
        modelId: model.modelId,
        phase: InstallPhase.downloading,
        receivedBytes: 1,
        totalBytes: 2,
      ),
    };
    return installed.future;
  }

  final List<String> cancelled = [];

  @override
  Future<void> cancel(String modelId) async {
    cancelled.add(modelId);
    installed.complete(false);
  }

  @override
  Future<ModelEntry?> takeFirstRunOffer(String localeId) async => model;

  @override
  Future<void> viewVisible({
    required bool visible,
    required bool sessionActive,
  }) async {}
}

const _waiting = SessionEngineStatus(
  selection: SelectionResult(
    outcome: SelectionOutcome.needsDownload,
    reason: ReasonKind.waitingForModel,
    modelId: 'nemotron-3_5-streaming-560ms-int8',
  ),
);

DeviceProfile _mac() => const DeviceProfile(
  platform: DevicePlatform.macos,
  architecture: CpuArchitecture.arm64,
);

void main() {
  late ModelEntry model;
  late _Recording recording;
  late _Downloads downloads;

  setUp(() async {
    model = (await loadBundledCatalog()).models.first;
    downloads = _Downloads(model);
  });

  Future<void> pump(
    WidgetTester tester, {
    BroadcastSessionState state = const BroadcastIdleState(),
    SessionEngineStatus status = const SessionEngineStatus(),
    List<ModelEntry>? models,
  }) async {
    recording = _Recording(state);
    final eligible = models ?? [model];
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(preferences),
          localSpeechEngineProvider.overrideWithValue(true),
          broadcastRecordingNotifierProvider.overrideWith(() => recording),
          sessionEngineStatusNotifierProvider.overrideWith(
            () => _Status(status),
          ),
          modelDownloadControllerProvider.overrideWith(() => downloads),
          silencePolicyNotifierProvider.overrideWithBuild(
            (ref, notifier) => const SilencePolicy(
              minutes: 7,
              action: SilenceAction.pause,
            ),
          ),
          resolvedLocaleIdProvider.overrideWithValue('en-US'),
          speechEngineViewProvider('en-US').overrideWith(
            (ref) async => SpeechEngineView(
              device: _mac(),
              models: eligible,
              states: const {},
              automatic: SelectionResult(
                outcome: eligible.isEmpty
                    ? SelectionOutcome.noEngine
                    : SelectionOutcome.needsDownload,
                reason: ReasonKind.waitingForModel,
                modelId: eligible.isEmpty ? null : eligible.first.modelId,
              ),
            ),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates:
              ZipBroadcastLocalizations.localizationsDelegates,
          supportedLocales: ZipBroadcastLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(child: ZbEngineSection()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('BR1.7: the engine of a running session is shown', (
    tester,
  ) async {
    await pump(
      tester,
      state: const BroadcastActiveState(sessionId: 's', perEngineStates: {}),
      status: const SessionEngineStatus(
        selection: SelectionResult(
          outcome: SelectionOutcome.useLocal,
          reason: ReasonKind.fitsAndCoversLanguage,
        ),
        engineName: 'Local model',
        behind: true,
      ),
    );

    expect(find.text('Engine: Local model'), findsOneWidget);
    expect(find.text('Captions are running behind.'), findsOneWidget);
  });

  testWidgets('BR8.3: a silence pause says why and offers Resume', (
    tester,
  ) async {
    await pump(
      tester,
      state: const BroadcastPausedState(
        sessionId: 's',
        perEngineStates: {},
        reason: BroadcastPauseReason.silence,
      ),
    );

    expect(
      find.text(
        'Captioning paused automatically after 7 minutes without speech.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const Key('auto-pause-resume')));
    expect(recording.resumes, 1);
  });

  testWidgets('BR12.3: losing every input says so', (tester) async {
    await pump(
      tester,
      state: const BroadcastPausedState(
        sessionId: 's',
        perEngineStates: {},
        reason: BroadcastPauseReason.inputLost,
      ),
    );

    expect(
      find.text('Captioning paused because every audio input was lost.'),
      findsOneWidget,
    );
  });

  testWidgets('BR4.11: waiting for the model starts once it is installed', (
    tester,
  ) async {
    await pump(tester, status: _waiting);

    // The offer opens by itself; Download and confirm, then close.
    await tester.tap(find.byKey(const Key('model-offer-download')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('model-confirm-download')));
    await tester.pump();
    Navigator.of(
      tester.element(find.byKey(const Key('model-download-cancel'))),
    ).pop(false);
    await tester.pump(const Duration(seconds: 1));

    expect(
      find.text('Captioning starts when the speech model is installed.'),
      findsOneWidget,
    );
    expect(recording.starts, 0);

    downloads.installed.complete(true);
    await tester.pumpAndSettle();
    expect(recording.starts, 1);
  });

  testWidgets('an installed model is not offered again', (tester) async {
    downloads.alreadyInstalled = true;

    await pump(tester, status: _waiting);

    expect(find.byKey(const Key('model-offer-download')), findsNothing);
    expect(recording.starts, 0);
  });

  testWidgets('BR1.4: Not now leaves captioning waiting', (tester) async {
    await pump(tester, status: _waiting);

    await tester.tap(find.byKey(const Key('model-offer-not-now')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('start-action-downloadModel')), findsNothing);
    expect(
      find.text('Captioning starts when the speech model is installed.'),
      findsOneWidget,
    );
    expect(recording.starts, 0);
  });

  testWidgets('BR9.2: the untested banner can be dismissed', (tester) async {
    await pump(
      tester,
      models: [model.copyWith(measurements: const [])],
    );

    const text =
        'The speech model has not been tested on this kind of computer.';
    expect(find.text(text), findsOneWidget);
    await tester.tap(find.byKey(const Key('untested-banner-dismiss')));
    await tester.pumpAndSettle();
    expect(find.text(text), findsNothing);
  });

  testWidgets('BR12.2: an input in error can be retried', (tester) async {
    await pump(
      tester,
      state: const BroadcastActiveState(
        sessionId: 's',
        perEngineStates: {
          'default': EngineErrorState('lost'),
          'other': EngineActiveState(),
        },
      ),
    );

    expect(find.byKey(const Key('input-retry-other')), findsNothing);
    await tester.tap(find.byKey(const Key('input-retry-default')));
    expect(recording.retried, ['default']);
  });

  testWidgets('BR9.1: no model that fits means no engine', (tester) async {
    await pump(tester, models: const []);

    expect(
      find.text('No speech engine is available on this computer.'),
      findsOneWidget,
    );
  });

  const blocked = SessionEngineStatus(
    selection: SelectionResult(
      outcome: SelectionOutcome.blocked,
      reason: ReasonKind.explicitChoiceFailedToStart,
      modelId: 'nemotron-3_5-streaming-560ms-int8',
      actions: RecoveryAction.values,
    ),
  );

  testWidgets('BR3.3: a blocked start offers each way on but language', (
    tester,
  ) async {
    await pump(tester, status: blocked);

    for (final action in RecoveryAction.values) {
      expect(
        find.byKey(Key('start-action-${action.name}')),
        action == RecoveryAction.changeLanguage ? findsNothing : findsOneWidget,
      );
    }
    await tester.tap(find.byKey(const Key('start-action-retry')));
    await tester.tap(
      find.byKey(const Key('start-action-useAutomaticThisSession')),
    );
    await tester.pumpAndSettle();
    expect(recording.starts, 2);
  });

  testWidgets('BR3.3: download again opens the offer', (tester) async {
    await pump(tester, status: blocked);

    await tester.tap(find.byKey(const Key('start-action-downloadAgain')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('model-offer-download')), findsOneWidget);
  });

  testWidgets('BR3.3: checking the model goes to the settings', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(
            body: SingleChildScrollView(child: ZbEngineSection()),
          ),
        ),
        GoRoute(path: '/settings', builder: (_, _) => const Text('settings')),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(preferences),
          localSpeechEngineProvider.overrideWithValue(true),
          broadcastRecordingNotifierProvider.overrideWith(
            () => _Recording(const BroadcastIdleState()),
          ),
          sessionEngineStatusNotifierProvider.overrideWith(
            () => _Status(blocked),
          ),
          resolvedLocaleIdProvider.overrideWithValue('en-US'),
          speechEngineViewProvider('en-US').overrideWith(
            (ref) => Completer<SpeechEngineView>().future,
          ),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates:
              ZipBroadcastLocalizations.localizationsDelegates,
          supportedLocales: ZipBroadcastLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('start-action-checkModel')));
    await tester.pumpAndSettle();

    expect(find.text('settings'), findsOneWidget);
  });

  testWidgets('BR4.11: waiting for the model can be cancelled', (tester) async {
    await pump(tester, status: _waiting);
    await tester.tap(find.byKey(const Key('model-offer-download')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('model-confirm-download')));
    await tester.pump();
    Navigator.of(
      tester.element(find.byKey(const Key('model-download-cancel'))),
    ).pop(false);
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(find.byKey(const Key('waiting-cancel')));
    await tester.pumpAndSettle();

    expect(downloads.cancelled, [model.modelId]);
    expect(find.byKey(const Key('waiting-for-model')), findsNothing);
    expect(recording.starts, 0);
  });

  testWidgets('BR4.1: the first-run offer copies the licence link', (
    tester,
  ) async {
    final copied = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') copied.add(call.arguments);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          modelDownloadControllerProvider.overrideWith(() => downloads),
          resolvedLocaleIdProvider.overrideWithValue('en-US'),
        ],
        child: const MaterialApp(
          localizationsDelegates:
              ZipBroadcastLocalizations.localizationsDelegates,
          supportedLocales: ZipBroadcastLocalizations.supportedLocales,
          home: Scaffold(
            body: ZbModelOffer(enabled: true, child: Text('home')),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining(model.licenceName));
    await tester.pumpAndSettle();

    expect(copied, [
      {'text': model.licenceUrl},
    ]);
  });

  test('BR1.6: every reason, accuracy and delay has its own line', () async {
    final l10n = await ZipBroadcastLocalizations.delegate.load(
      const Locale('en'),
    );
    final copy = zbSpeechEngineCopy(l10n);

    final reasons = {
      for (final kind in ReasonKind.values) copy.reason(kind, 'English'),
    };
    final accuracy = {
      for (final tier in AccuracyTier.values) copy.accuracy(tier, 'English'),
    };
    final delays = {for (final tier in DelayTier.values) copy.delay(tier)};

    expect(reasons, hasLength(ReasonKind.values.length));
    expect(accuracy, hasLength(AccuracyTier.values.length));
    expect(delays, hasLength(DelayTier.values.length));
  });
}
