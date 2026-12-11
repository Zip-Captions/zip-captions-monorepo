import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/audio/pcm_capture_service.dart';

import '../support/actions.dart';
import '../support/local_model.dart';
import '../support/test_world.dart';
import '../support/wait.dart';

Finder _key(String key) => find.byKey(Key(key));

/// Synthetic caption text: never real speech.
Finder _marker(int n) => find.textContaining('marker-$n');

Future<TestWorld> _launch(WidgetTester tester) async {
  final world = await TestWorld.create(localModel: LocalModelWorld());
  await world.launch(tester);
  return world;
}

/// Accepts the first-run offer; the view closes once the model is installed.
Future<void> _installAtFirstRun(WidgetTester tester) async {
  await tapOn(tester, _key('model-offer-download'));
  await waitFor(
    tester,
    'the download to finish',
    () => find.byType(AlertDialog).evaluate().isEmpty,
  );
}

void localEngineFlows() {
  group('local engine', () {
    testWidgets('LOC-1 Not now at first run, then start waits for the model', (
      tester,
    ) async {
      final world = await _launch(tester);
      final local = world.localModel!;

      await tapOn(tester, _key('model-offer-not-now'));
      expect(local.transport.requests, isEmpty);

      await goBroadcast(tester);
      await tapOn(tester, startButton);
      await tapOn(tester, _key('model-offer-download'));
      // Installed, then captioning starts by itself.
      await waitForFinder(
        tester,
        find.text(l10n.engineInUse('Test model')),
      );
      await waitFor(
        tester,
        'a recognition stream',
        () => local.recogniser.streams.isNotEmpty,
      );
      local.recogniser.streams.last.result('marker-1', isFinal: true);
      await waitForFinder(tester, _marker(1));
      await world.close(tester);
    });

    testWidgets('LOC-2 a lost input pauses captioning and Retry resumes', (
      tester,
    ) async {
      final world = await _launch(tester);
      final local = world.localModel!;
      await _installAtFirstRun(tester);
      await startCaptioning(tester, world);

      local.capture.current.send(
        const CaptureFailed(CaptureFailureKind.deviceUnavailable),
      );
      await waitForFinder(tester, find.text(l10n.noticeInputsLost));
      await tapOn(tester, _key('input-retry-default'));
      await waitForFinder(
        tester,
        find.byTooltip(l10n.recordingControlsPause),
      );
      expect(find.text(l10n.noticeInputsLost), findsNothing);
      expect(local.capture.opened, hasLength(2));
      await world.close(tester);
    });

    testWidgets('LOC-3 a chosen model that is missing offers a way on', (
      tester,
    ) async {
      final world = await TestWorld.create(
        localModel: LocalModelWorld(),
        settings: const {'stt.engineChoice': 'local:test-model'},
      );
      await world.launch(tester);
      await tapOn(tester, _key('model-offer-not-now'));

      await goBroadcast(tester);
      await tapOn(tester, startButton);

      await waitForFinder(
        tester,
        find.text(l10n.reasonExplicitChoiceNotInstalled),
      );
      expect(_key('start-action-downloadModel'), findsOneWidget);
      expect(_key('start-action-useAutomaticThisSession'), findsOneWidget);
      await world.close(tester);
    });

    testWidgets('LOC-4 the engine settings choose and remove the model', (
      tester,
    ) async {
      final world = await _launch(tester);
      await _installAtFirstRun(tester);

      await openSettingsSection(tester, l10n.engineSettingTitle);
      await tapOn(tester, _key('engine-model-test-model'));
      expect(world.prefs.getString('stt.engineChoice'), 'local:test-model');

      await tapOn(tester, _key('model-row-remove-test-model'));
      await waitForFinder(tester, _key('model-row-download-test-model'));
      await world.close(tester);
    });

    testWidgets('LOC-5 silence pauses captioning until Resume', (tester) async {
      final world = await TestWorld.create(
        localModel: LocalModelWorld(),
        settings: const {'silence.enabled': true, 'silence.minutes': 1},
      );
      await world.launch(tester);
      await _installAtFirstRun(tester);
      await startCaptioning(tester, world);

      // The shortest silence the setting allows.
      await waitFor(
        tester,
        'the automatic pause',
        () => find.text(l10n.noticeAutoPausedSilence(1)).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 75),
      );
      await tapOn(tester, _key('auto-pause-resume'));
      await waitForFinder(
        tester,
        find.byTooltip(l10n.recordingControlsPause),
      );
      await world.close(tester);
    });
  });
}
