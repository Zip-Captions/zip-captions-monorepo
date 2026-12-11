import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:zip_captions/src/widgets/transcript_session_tile.dart';

import 'test_world.dart';

/// Taps Start. On iOS the app first explains the coming dialog, once.
Future<void> tapStart(PatrolIntegrationTester $, TestWorld world) async {
  await $('Start Captioning').tap();
  if (Platform.isIOS) await $(world.strings.speechExplainerContinue).tap();
}

/// Starts and answers the system's microphone dialog with Allow.
Future<void> startAndAllow(
  PatrolIntegrationTester $,
  TestWorld world,
) async {
  await tapStart($, world);
  await $.platform.mobile.grantPermissionWhenInUse();
  await waitForRecording($);
}

Future<void> waitForRecording(PatrolIntegrationTester $) =>
    $(find.byTooltip('Pause')).waitUntilVisible();

/// Opens [entry] from the navigation drawer.
Future<void> openFromMenu(PatrolIntegrationTester $, String entry) async {
  await $(Icons.menu).tap();
  await $(Drawer).$(entry).tap();
}

/// A caption on screen. Described without its text, which must not reach logs.
Finder caption(String marker) => find.byWidgetPredicate(
  (w) => w is Text && (w.data?.contains(marker) ?? false),
  description: 'a caption',
);

/// Stops the session, which lands on History.
Future<void> stop(PatrolIntegrationTester $) async {
  await $(find.byTooltip('Stop')).tap();
  await $(SearchBar).waitUntilVisible();
}

int sessionRows() => find.byType(TranscriptSessionTile).evaluate().length;

/// The text of the one notice on screen, or null for none.
String? notice() {
  final bars = find.byType(SnackBar).evaluate().toList();
  if (bars.isEmpty) return null;
  expect(bars, hasLength(1));
  return ((bars.single.widget as SnackBar).content as Text).data;
}

/// Allows the microphone if the system asks, in a test that is not about
/// permission.
///
/// Android clears app data between tests, so the dialog always comes. iOS
/// cannot: the microphone stays allowed after the first test of a run.
Future<void> allowMicrophoneIfAsked(PatrolIntegrationTester $) async {
  if (Platform.isAndroid ||
      await $.platform.mobile.isPermissionDialogVisible(
        timeout: const Duration(seconds: 5),
      )) {
    await $.platform.mobile.grantPermissionWhenInUse();
  }
}

/// Starts a session in a test that is not about permission.
Future<void> startRecording(
  PatrolIntegrationTester $,
  TestWorld world,
) async {
  await tapStart($, world);
  await allowMicrophoneIfAsked($);
  await waitForRecording($);
}

/// Launches the app and starts a session.
Future<void> launchAndRecord(PatrolIntegrationTester $, TestWorld world) async {
  await world.launch($);
  await startRecording($, world);
}
