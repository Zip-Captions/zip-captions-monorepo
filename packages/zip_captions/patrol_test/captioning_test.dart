import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:zip_captions/src/widgets/transcript_segment_tile.dart';
import 'package:zip_captions/src/widgets/transcript_session_tile.dart';
import 'package:zip_core/zip_core.dart';

import 'support/actions.dart';
import 'support/test_world.dart';

void main() {
  patrolTest('CAP-1, CAP-2 captions are paused and saved', ($) async {
    final world = await TestWorld.create();
    await launchAndRecord($, world);

    world.engine.say('marker-one', sourceId: 'one');
    await $(caption('marker-one')).waitUntilVisible();
    await $(find.byTooltip('Pause')).tap();
    await $(find.byTooltip('Resume')).waitUntilVisible();
    expect(world.engine.listening, isFalse);
    await $(find.byTooltip('Resume')).tap();
    await waitForRecording($);
    expect(world.engine.listening, isTrue);
    // A second source, so the two results are not merged into one segment.
    world.engine.say('marker-two', sourceId: 'two');
    await $(caption('marker-two')).waitUntilVisible();

    await stop($);
    await $(TranscriptSessionTile).waitUntilVisible();
    expect(sessionRows(), 1);
    expect(notice(), isNull);

    await $(TranscriptSessionTile).tap();
    await $(TranscriptSegmentTile).waitUntilVisible();
    expect(find.byType(TranscriptSegmentTile), findsNWidgets(2));
  });

  patrolTest('CAP-3 a session with no speech saves nothing', ($) async {
    final world = await TestWorld.create();
    await launchAndRecord($, world);

    await stop($);

    await $(SnackBar).waitUntilVisible();
    expect(notice(), world.strings.noTranscriptSavedNotice);
    expect(sessionRows(), 0);
  });

  patrolTest('CAP-4 an engine failure stops and keeps the speech', ($) async {
    final world = await TestWorld.create();
    await launchAndRecord($, world);
    world.engine.say('marker-one');
    await $(caption('marker-one')).waitUntilVisible();

    // The app restarts the engine once; a second failure stops the session.
    world.engine.fail(SttEngineErrorKind.restartCapReached);
    // The Pause button may not have left yet, so wait for the second start.
    for (var wait = 0; wait < 50 && world.engine.starts < 2; wait++) {
      await $.pump(const Duration(milliseconds: 100));
    }
    expect(world.engine.starts, 2);
    await waitForRecording($);
    world.engine.fail(SttEngineErrorKind.restartCapReached);

    await $(TranscriptSessionTile).waitUntilVisible();
    expect(sessionRows(), 1);
    expect(notice(), world.strings.failureEngineStartFailedTitle);
  });

  patrolTest('CAP-5 silence stops the session with one notice', ($) async {
    final world = await TestWorld.create()
      // Longer than the wait for an iOS dialog while starting.
      ..inactivityTimeout = const Duration(seconds: 8);
    await launchAndRecord($, world);

    await $(SnackBar).waitUntilVisible();

    expect(notice(), world.strings.inactivityStopNoTranscriptNoticeFor(1));
    expect(sessionRows(), 0);
  });

  patrolTest('CAP-6 a device with no lock saves nothing', ($) async {
    final world = await TestWorld.create()
      ..deviceSecured = false;
    await launchAndRecord($, world);
    world.engine.say('marker-one');
    await $(caption('marker-one')).waitUntilVisible();

    await stop($);

    expect(await world.transcripts.getSessions(), isEmpty);
    expect(sessionRows(), 0);
    expect(notice(), isNull);
  });
}
