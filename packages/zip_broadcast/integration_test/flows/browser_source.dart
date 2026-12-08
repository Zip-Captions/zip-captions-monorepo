import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../support/actions.dart';
import '../support/sse.dart';
import '../support/test_world.dart';
import '../support/wait.dart';

/// Turns the browser source on from Home and returns the address shown.
Future<Uri> _enable(WidgetTester tester, TestWorld world) async {
  await tapOn(tester, switchTile(l10n.settingsBrowserSource));
  final address = 'http://localhost:${world.browserSourcePort}/';
  await waitForFinder(tester, find.text(address));
  final shown = Uri.parse(address);
  // The server starts after the switch moves.
  var answer = await probe(shown);
  for (var i = 0; i < 40 && answer == null; i++) {
    await tester.pump(const Duration(milliseconds: 100));
    answer = await probe(shown);
  }
  expect(answer, (200, 'text/html'));
  return shown;
}

void browserSourceFlows() {
  group('browser source', () {
    testWidgets('BRS-1 and BRS-2 captions reach a client until switched off', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      final page = await _enable(tester, world);
      final client = await CaptionClient.connect(page);
      addTearDown(client.close);

      await startCaptioning(tester, world);
      world
        ..say('marker-1')
        ..say('marker-2');
      await waitFor(tester, 'two events', () => client.captions >= 2);

      await tapOn(tester, find.byTooltip(l10n.recordingControlsStop));
      await waitFor(tester, 'the stopped event', () => client.stopped >= 1);

      await goHome(tester);
      await tapOn(tester, switchTile(l10n.settingsBrowserSource));
      await tester.pump(const Duration(milliseconds: 500));
      expect(await probe(page), isNull);
      await world.close(tester);
    });

    testWidgets('BRS-3 a taken port shows a failure', (tester) async {
      final world = await TestWorld.create();
      final blocker = await ServerSocket.bind(
        InternetAddress.loopbackIPv4,
        world.browserSourcePort,
      );
      addTearDown(blocker.close);
      await world.launch(tester);

      await tapOn(tester, switchTile(l10n.settingsBrowserSource));

      await waitForFinder(
        tester,
        find.textContaining('Browser source failed to start'),
      );
      await world.close(tester);
    });

    testWidgets('closing the app releases the port', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      final page = await _enable(tester, world);

      await world.close(tester);
      await tester.pump(const Duration(milliseconds: 500));

      expect(await probe(page), isNull);
    });
  });
}
