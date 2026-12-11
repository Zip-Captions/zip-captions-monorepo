import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_captions/src/l10n/zc_model_strings.dart';
import 'package:zip_captions/src/l10n/zc_strings.dart';
import 'package:zip_captions/src/screens/recording_screen.dart';
import 'package:zip_captions/src/widgets/session_engine_views.dart';
import 'package:zip_core/zip_core.dart';

import '../helpers/fake_recording_state_notifier.dart';

class _Status extends SessionEngineStatusNotifier {
  _Status(this.initial);
  final SessionEngineStatus initial;

  @override
  SessionEngineStatus build() => initial;
}

class _Picker implements SessionEnginePicker {
  int automaticOnce = 0;

  @override
  Future<EnginePick> pick(String localeId) => throw UnimplementedError();

  @override
  Future<EnginePick> pickAfterFailure(String localeId, String modelId) =>
      throw UnimplementedError();

  @override
  Future<void> release() async {}

  @override
  void useAutomaticOnce() => automaticOnce++;
}

class _Downloads extends ModelDownloadController {
  int startOffers = 0;

  @override
  Map<String, InstallProgress> build() => const {};

  @override
  Future<ModelEntry?> takeStartOffer(String localeId) async {
    startOffers++;
    return null;
  }
}

const _fallback = SelectionResult(
  outcome: SelectionOutcome.useDeviceFallback,
  reason: ReasonKind.noModelInstalledUsingDevice,
);

void main() {
  late ZcStrings strings;
  late _Picker picker;
  late _Downloads downloads;

  setUpAll(() {
    final decoded =
        jsonDecode(File('l10n/arb/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    strings = ZcStrings.fromMap({
      for (final entry in decoded.entries)
        if (entry.value is String) entry.key: entry.value as String,
    });
  });

  setUp(() {
    picker = _Picker();
    downloads = _Downloads();
  });

  Future<void> pump(
    WidgetTester tester,
    FakeRecordingStateNotifier notifier,
    SessionEngineStatus status,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          recordingStateNotifierProvider.overrideWith(() => notifier),
          sessionEngineStatusNotifierProvider.overrideWith(
            () => _Status(status),
          ),
          sessionEnginePickerProvider.overrideWithValue(picker),
          modelDownloadControllerProvider.overrideWith(() => downloads),
          resolvedLocaleIdProvider.overrideWithValue('fr-FR'),
          deviceSecuredProvider.overrideWithValue(const AsyncData(true)),
          onScreenCaptionTargetProvider.overrideWith(
            (ref) => const Stream.empty(),
          ),
          zcStringsProvider.overrideWith((ref) async => strings),
        ],
        child: MaterialApp.router(
          routerConfig: GoRouter(
            initialLocation: '/recording',
            routes: [
              GoRoute(path: '/', builder: (c, s) => const Text('HOME')),
              GoRoute(
                path: '/recording',
                builder: (c, s) =>
                    const RecordingScreen(platform: TargetPlatform.android),
              ),
              GoRoute(
                path: '/settings',
                builder: (c, s) => const Scaffold(body: Text('SETTINGS')),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  FakeRecordingStateNotifier blocked() => FakeRecordingStateNotifier(
    const RecordingState.idle(),
  )..startError = RecordingErrorFactories.engineUnavailable();

  testWidgets('BR1.5: a blocked choice shows the reason and its actions', (
    tester,
  ) async {
    final notifier = blocked();
    await pump(
      tester,
      notifier,
      const SessionEngineStatus(
        selection: SelectionResult(
          outcome: SelectionOutcome.blocked,
          reason: ReasonKind.explicitChoiceLanguageNotCovered,
          modelId: 'local',
          actions: [
            RecoveryAction.changeLanguage,
            RecoveryAction.useAutomaticThisSession,
          ],
        ),
      ),
    );

    expect(
      find.text('The speech model you chose does not cover French.'),
      findsOneWidget,
    );
    // The app has no language picker, so that action is not offered.
    expect(find.text('Change language'), findsNothing);

    notifier.startError = null;
    await tester.tap(find.text('Use Automatic for this session'));
    await tester.pumpAndSettle();

    expect(picker.automaticOnce, 1);
    expect(notifier.startCalls, 2);
  });

  testWidgets('BR1.5: check model leads to the engine settings', (
    tester,
  ) async {
    await pump(
      tester,
      blocked(),
      const SessionEngineStatus(
        selection: SelectionResult(
          outcome: SelectionOutcome.blocked,
          reason: ReasonKind.explicitChoiceFailedToStart,
          actions: [RecoveryAction.retry, RecoveryAction.checkModel],
        ),
      ),
    );

    expect(find.text('Retry'), findsOneWidget);
    await tester.tap(find.text('Check model'));
    await tester.pumpAndSettle();

    expect(find.text('SETTINGS'), findsOneWidget);
  });

  testWidgets('BR1.7: a fallback is named as one, and offered once', (
    tester,
  ) async {
    await pump(
      tester,
      FakeRecordingStateNotifier(const RecordingState.idle()),
      const SessionEngineStatus(
        selection: _fallback,
        engineName: 'Platform recogniser',
      ),
    );

    expect(
      find.text('Engine: Device recogniser (fallback)'),
      findsOneWidget,
    );
    expect(find.text('The device recogniser is being used.'), findsOneWidget);
    expect(downloads.startOffers, 1);
  });

  testWidgets('BR1.7: a local engine is shown by its name', (tester) async {
    await pump(
      tester,
      FakeRecordingStateNotifier(const RecordingState.idle()),
      const SessionEngineStatus(
        selection: SelectionResult(
          outcome: SelectionOutcome.useLocal,
          reason: ReasonKind.fitsAndCoversLanguage,
        ),
        engineName: 'Nemotron 3.5',
        behind: true,
        interrupted: true,
      ),
    );

    expect(find.text('Engine: Nemotron 3.5'), findsOneWidget);
    expect(find.text('Captions are running behind.'), findsOneWidget);
    expect(
      find.text(
        'Captioning paused because another app is using the microphone.',
      ),
      findsOneWidget,
    );
    expect(downloads.startOffers, 0);
  });

  testWidgets('BR1.8: a model finished during a fallback is for next time', (
    tester,
  ) async {
    final strings = await tester.runAsync(ZcStrings.load);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SessionEngineBanner(
            status: const SessionEngineStatus(
              selection: SelectionResult(
                outcome: SelectionOutcome.useDeviceFallback,
                reason: ReasonKind.noModelInstalledUsingDevice,
              ),
            ),
            strings: strings!,
            modelReady: true,
          ),
        ),
      ),
    );

    expect(
      find.text(strings.noticeModelReadyNextStart),
      findsOneWidget,
    );
  });
}
