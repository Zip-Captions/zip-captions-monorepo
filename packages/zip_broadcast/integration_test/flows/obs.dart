import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/actions.dart';
import '../support/test_world.dart';
import '../support/wait.dart';

Future<void> _verifyConnection(WidgetTester tester) async {
  await openSettingsSection(tester, l10n.settingsObs);
  await tapOn(tester, find.text(l10n.settingsObsTestConnection));
  await waitForFinder(tester, find.text(l10n.settingsObsConnectedSuccess));
}

void obsFlows() {
  group('OBS', () {
    testWidgets('OBS-1 a tested connection can be enabled', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      expect(
        tester.widget<SwitchListTile>(switchTile(l10n.settingsObs)).onChanged,
        isNull,
      );
      await _verifyConnection(tester);
      await goHome(tester);

      await tapOn(tester, switchTile(l10n.settingsObs));

      await waitForFinder(tester, find.text(l10n.obsStatusConnected));
      expect(world.obs.connectCount, greaterThanOrEqualTo(1));
      await world.close(tester);
    });

    testWidgets('OBS-2 a failed connection leaves OBS off', (tester) async {
      final world = await TestWorld.create(
        settings: {'obs.connectionVerified': true},
      );
      world.obs
        ..shouldTimeoutTest = true
        ..testDelay = const Duration(milliseconds: 200);
      await world.launch(tester);

      await tapOn(tester, switchTile(l10n.settingsObs));

      await waitForFinder(tester, find.text(l10n.obsConnectionError));
      expect(switchValue(tester, l10n.settingsObs), isFalse);
      expect(world.obs.connectCount, 0);
      await world.close(tester);
    });

    testWidgets('OBS-3 only final results are sent', (tester) async {
      final world = await TestWorld.create(
        settings: {'obs.connectionVerified': true},
      );
      await world.launch(tester);
      await tapOn(tester, switchTile(l10n.settingsObs));
      await waitForFinder(tester, find.text(l10n.obsStatusConnected));
      await startCaptioning(tester, world);

      world
        ..say('marker-1', isFinal: false)
        ..say('marker-1')
        ..say('marker-2', isFinal: false)
        ..say('marker-2');

      await waitFor(
        tester,
        'two sends',
        () => world.obs.sentCaptions.length >= 2,
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(world.obs.sentCaptions.length, 2);
      await world.close(tester);
    });
  });
}
