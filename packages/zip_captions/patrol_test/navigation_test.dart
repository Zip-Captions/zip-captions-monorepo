import 'dart:io';

import 'package:flutter/material.dart';
import 'package:patrol/patrol.dart';

import 'support/actions.dart';
import 'support/test_world.dart';

void main() {
  patrolTest('NAV-1 visits each screen and returns Home', ($) async {
    final world = await TestWorld.create();
    await world.launch($);

    for (final (entry, landmark) in [
      ('History', $(SearchBar).finder),
      ('Settings', $('Save transcripts').finder),
    ]) {
      await openFromMenu($, entry);
      await $(landmark).waitUntilVisible();
      // Android returns with Back; iOS has only the menu.
      if (Platform.isAndroid) {
        await $.platform.android.pressBack();
      } else {
        await openFromMenu($, 'Home');
      }
      await $('Start Captioning').waitUntilVisible();
    }

    // Join focuses its field, so Back would only close the keyboard.
    await openFromMenu($, world.strings.navJoinBroadcast);
    await $(TextField).waitUntilVisible();
    await openFromMenu($, 'Home');
    await $('Start Captioning').waitUntilVisible();
  });
}
