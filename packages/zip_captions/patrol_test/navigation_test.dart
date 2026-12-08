import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import 'support/test_world.dart';

void main() {
  patrolTest('NAV-1 visits each screen and returns Home', ($) async {
    final world = await TestWorld.create();
    await world.launch($);

    Future<void> open(String entry, Finder landmark) async {
      await $(Icons.menu).tap();
      await $(Drawer).$(entry).tap();
      await $(landmark).waitUntilVisible();
    }

    for (final (entry, landmark) in [
      ('History', $(SearchBar).finder),
      ('Settings', $('Save transcripts').finder),
    ]) {
      await open(entry, landmark);
      await $.platform.android.pressBack();
      await $('Start Captioning').waitUntilVisible();
    }

    // Join focuses its field, so Back would only close the keyboard.
    await open(world.strings.navJoinBroadcast, $(TextField).finder);
    await open('Home', $('Start Captioning').finder);
  });
}
