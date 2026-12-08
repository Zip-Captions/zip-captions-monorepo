import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:zip_captions/src/widgets/transcript_session_tile.dart';

import 'test_world.dart';

/// Taps Start and answers the system's microphone dialog with Allow.
Future<void> startAndAllow(PatrolIntegrationTester $) async {
  await $('Start Captioning').tap();
  await $.platform.mobile.grantPermissionWhenInUse();
  await waitForRecording($);
}

Future<void> waitForRecording(PatrolIntegrationTester $) =>
    $(find.byTooltip('Pause')).waitUntilVisible();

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

/// Starts a session on an app whose microphone is already allowed.
Future<void> launchAndRecord(PatrolIntegrationTester $, TestWorld world) async {
  await world.launch($);
  await startAndAllow($);
}
