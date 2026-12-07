import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_broadcast/src/screens/broadcast_screen.dart';
import 'package:zip_broadcast/src/screens/home_screen.dart';
import 'package:zip_broadcast/src/screens/recording_screen.dart';
import 'package:zip_broadcast/src/screens/settings_screen.dart';

import '../support/actions.dart';
import '../support/test_world.dart';
import '../support/wait.dart';

void navigationFlows() {
  group('navigation', () {
    testWidgets('NAV-1 launch shows Home with Start enabled', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(NavigationRail), findsOneWidget);
      final start = tester.widget<ButtonStyleButton>(
        find.ancestor(
          of: find.text(l10n.homeStartBroadcast),
          matching: find.bySubtype<ButtonStyleButton>(),
        ),
      );
      expect(start.onPressed, isNotNull);
      await world.close(tester);
    });

    testWidgets('NAV-2 each rail destination shows its screen', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);

      await tapOn(tester, inRail(find.text(l10n.appTitleBroadcast)));
      await waitForFinder(tester, find.byType(RecordingScreen));

      await tapOn(tester, inRail(find.text(l10n.appTitleHistory)));
      await waitFor(tester, 'History', () => location == '/history');

      await tapOn(tester, inRail(find.text(l10n.appTitleGoLive)));
      await waitForFinder(tester, find.byType(BroadcastScreen));

      await tapOn(tester, inRail(find.byIcon(Icons.settings_outlined)));
      await waitForFinder(tester, find.byType(SettingsScreen));

      await tapOn(tester, inRail(find.text(l10n.appTitleDefault)));
      await waitForFinder(tester, find.byType(HomeScreen));
      await world.close(tester);
    });

    testWidgets('NAV-3 a narrow window navigates by drawer', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester, width: narrowWindow);
      expect(find.byType(NavigationRail), findsNothing);

      Future<void> open(IconData icon, String path, String title) async {
        await tapOn(tester, find.byIcon(Icons.menu));
        await tapOn(
          tester,
          find.descendant(
            of: find.byType(Drawer),
            matching: find.byIcon(icon),
          ),
        );
        await waitFor(tester, path, () => location == path);
        await waitForFinder(
          tester,
          find.descendant(of: find.byType(AppBar), matching: find.text(title)),
        );
      }

      await open(Icons.radio_outlined, '/recording', l10n.appTitleBroadcast);
      await open(Icons.history_outlined, '/history', l10n.appTitleHistory);
      await open(Icons.podcasts_outlined, '/broadcast', l10n.appTitleGoLive);
      await open(Icons.settings_outlined, '/settings', l10n.appTitleSettings);
      await open(Icons.home_outlined, '/', l10n.appTitleDefault);
      await world.close(tester);
    });
  });
}
