import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_broadcast/src/screens/home_screen.dart';

import '../support/actions.dart';
import '../support/test_world.dart';
import '../support/wait.dart';

/// Synthetic caption text: never real speech.
Finder _marker(int n) => find.textContaining('marker-$n');

void captioningFlows() {
  group('captioning', () {
    testWidgets('CAP-1 start shows scripted captions', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);

      await tapOn(tester, find.text(l10n.homeStartBroadcast));
      await tapOn(tester, startButton);
      await waitForFinder(tester, find.byTooltip(l10n.recordingControlsStop));
      world.say('marker-1');

      await waitForFinder(tester, _marker(1));
      expect(world.engine.startCount, 1);
      expect(world.wakeLock.acquireCount, 1);
      await world.close(tester);
    });

    testWidgets('CAP-2 pause holds captions back until resume', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await startCaptioning(tester, world);

      await tapOn(tester, find.byTooltip(l10n.recordingControlsPause));
      await waitForFinder(tester, find.text(l10n.recordingPaused));
      world.say('marker-1');
      await tester.pump(const Duration(milliseconds: 300));
      expect(_marker(1), findsNothing);
      expect(world.engine.pauseCount, 1);

      await tapOn(tester, find.text(l10n.recordingResume));
      await waitForFinder(
        tester,
        find.byTooltip(l10n.recordingControlsPause),
      );
      world.say('marker-2');
      await waitForFinder(tester, _marker(2));
      expect(world.engine.resumeCount, 1);
      await world.close(tester);
    });

    testWidgets('CAP-3 stop saves a transcript and opens History', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await startCaptioning(tester, world);
      world.say('marker-1');
      await waitForFinder(tester, _marker(1));

      await tapOn(tester, find.byTooltip(l10n.recordingControlsStop));

      await waitFor(tester, 'History', () => location == '/history');
      expect(world.engine.stopCount, 1);
      expect(world.wakeLock.releaseCount, 1);
      await tester.pump(const Duration(milliseconds: 500));
      final sessions = await world.transcripts.getSessions();
      expect(sessions.length, 1, reason: 'saved sessions');
      final segments = await world.transcripts.getSegments(
        sessions.single.sessionId,
      );
      expect(segments.length, 1, reason: 'saved segments');
      await world.close(tester);
    });

    testWidgets('CAP-4 stop with transcripts off returns Home', (tester) async {
      final world = await TestWorld.create(
        settings: {'transcript.captureEnabled': false},
      );
      await world.launch(tester);
      await startCaptioning(tester, world);
      world.say('marker-1');
      await waitForFinder(tester, _marker(1));

      await tapOn(tester, find.byTooltip(l10n.recordingControlsStop));

      await waitForFinder(tester, find.byType(HomeScreen));
      // Let the outgoing screen, which has the same label, leave the tree.
      await waitFor(
        tester,
        'one Start button',
        () => find.text(l10n.homeStartBroadcast).evaluate().length == 1,
      );
      expect(buttonEnabled(tester, l10n.homeStartBroadcast), isTrue);
      expect((await world.transcripts.getSessions()).length, 0);
      await world.close(tester);
    });

    testWidgets('CAP-4 an unsecured device saves no transcript', (
      tester,
    ) async {
      final world = await TestWorld.create()
        ..deviceSecured = false;
      await world.launch(tester);
      await startCaptioning(tester, world);
      world.say('marker-1');
      await waitForFinder(tester, _marker(1));

      await tapOn(tester, find.byTooltip(l10n.recordingControlsStop));

      await waitForFinder(tester, find.byType(HomeScreen));
      expect((await world.transcripts.getSessions()).length, 0);
      await world.close(tester);
    });

    for (final failure in ['initialise', 'start listening']) {
      testWidgets('CAP-5 an engine that fails to $failure shows an error', (
        tester,
      ) async {
        final world = await TestWorld.create();
        (failure == 'initialise' ? world.failingInit : world.failingStart).add(
          'default',
        );
        await world.launch(tester);
        await goBroadcast(tester);

        await tapOn(tester, startButton);

        await waitForFinder(
          tester,
          find.text(l10n.recordingStartError('All engines failed')),
        );
        expect(startButton, findsOneWidget);
        expect(world.wakeLock.acquireCount, 0);
        await world.close(tester);
      });
    }

    testWidgets('CAP-6 one failed input leaves the other captioning', (
      tester,
    ) async {
      final world = await TestWorld.create(
        settings: {
          'zip_broadcast.audioInputConfigs': jsonEncode([
            // Each input needs a microphone of its own (BR12.6).
            {'deviceId': 'default', 'name': 'First', 'captureDeviceId': 'a'},
            {'deviceId': 'second', 'name': 'Second', 'captureDeviceId': 'b'},
          ]),
        },
      );
      world.failingStart.add('second');
      await world.launch(tester);
      await startCaptioning(tester, world);

      world.say('marker-1');

      await waitForFinder(tester, _marker(1));
      expect(world.engines.keys, containsAll(['default', 'second']));
      await world.close(tester);
    });
  });
}
