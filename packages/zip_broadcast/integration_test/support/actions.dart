import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_broadcast/src/routing/zb_router.dart';
import 'package:zip_broadcast/src/screens/settings_screen.dart';
import 'package:zip_broadcast/src/widgets/zb_recording_controls_bar.dart';

import 'test_world.dart';
import 'wait.dart';

/// The route currently shown.
String get location => zbRouter.routerDelegate.currentConfiguration.uri.path;

/// [finder], limited to the navigation rail.
Finder inRail(Finder finder) =>
    find.descendant(of: find.byType(NavigationRail), matching: finder);

Future<void> goHome(WidgetTester tester) =>
    tapOn(tester, inRail(find.text(l10n.appTitleDefault)));

Future<void> goBroadcast(WidgetTester tester) =>
    tapOn(tester, inRail(find.text(l10n.appTitleBroadcast)));

Future<void> goLiveScreen(WidgetTester tester) =>
    tapOn(tester, inRail(find.text(l10n.appTitleGoLive)));

Future<void> goSettings(WidgetTester tester) =>
    tapOn(tester, inRail(find.byIcon(Icons.settings_outlined)));

/// Opens one section of the Settings screen and waits for the section list to
/// be gone. Home and Settings share labels, so the tap is limited to Settings.
Future<void> openSettingsSection(WidgetTester tester, String title) async {
  await goSettings(tester);
  await tapOn(
    tester,
    find.descendant(
      of: find.byType(SettingsScreen),
      matching: find.text(title),
    ),
  );
  await waitFor(
    tester,
    'the $title section',
    () => find.byKey(const ValueKey('list')).evaluate().isEmpty,
  );
}

/// The Start button in the recording screen's control bar.
Finder get startButton => find.descendant(
  of: find.byType(ZbRecordingControlsBar),
  matching: find.text(l10n.homeStartBroadcast),
);

/// From any screen: open the recording screen and start captioning.
Future<void> startCaptioning(WidgetTester tester, TestWorld world) async {
  await goBroadcast(tester);
  await tapOn(tester, startButton);
  await waitForFinder(tester, find.byTooltip(l10n.recordingControlsStop));
}

/// The switch or switch tile that shows [title].
Finder switchTile(String title) => find.widgetWithText(SwitchListTile, title);

bool switchValue(WidgetTester tester, String title) =>
    tester.widget<SwitchListTile>(switchTile(title)).value;

/// Types into the text field labelled [label].
Future<void> type(WidgetTester tester, String label, String text) async {
  final field = find.widgetWithText(TextField, label);
  await waitForFinder(tester, field);
  await tester.ensureVisible(field.last);
  await tester.enterText(field.last, text);
  await tester.pump(const Duration(milliseconds: 100));
}

String fieldText(WidgetTester tester, String label) => tester
    .widget<TextField>(find.widgetWithText(TextField, label).last)
    .controller!
    .text;

/// Whether the button showing [label] accepts a press.
bool buttonEnabled(WidgetTester tester, String label) =>
    tester
        .widget<ButtonStyleButton>(
          find.ancestor(
            of: find.text(label),
            matching: find.bySubtype<ButtonStyleButton>(),
          ),
        )
        .onPressed !=
    null;
