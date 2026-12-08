import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:zip_core/zip_core.dart';

import 'support/actions.dart';
import 'support/test_world.dart';

Future<void> _openSettings(PatrolIntegrationTester $) async {
  await $(Icons.menu).tap();
  await $(Drawer).$('Settings').tap();
  await $('Save transcripts').waitUntilVisible();
}

Set<ScrollDirection> _direction(PatrolIntegrationTester $) => $.tester
    .widget<SegmentedButton<ScrollDirection>>(
      find.byType(SegmentedButton<ScrollDirection>),
    )
    .selected;

void main() {
  patrolTest('SET-1 display settings survive a restart', ($) async {
    final world = await TestWorld.create();
    await world.launch($);
    await _openSettings($);

    await $('↓ New').tap();
    await $.pumpWidgetAndSettle(const SizedBox.shrink());
    await world.launch($);
    await _openSettings($);

    expect(_direction($), {ScrollDirection.topToBottom});
  });

  patrolTest('SET-2 with saving off, nothing is stored', ($) async {
    final world = await TestWorld.create();
    await world.launch($);
    await _openSettings($);
    await $('Save transcripts').tap();
    await $.platform.android.pressBack();

    await startAndAllow($);
    world.engine.say('marker-one');
    await $(caption('marker-one')).waitUntilVisible();
    await stop($);

    expect(await world.transcripts.getSessions(), isEmpty);
  });
}
