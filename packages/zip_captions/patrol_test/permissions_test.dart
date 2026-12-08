import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import 'support/actions.dart';
import 'support/test_world.dart';

void main() {
  patrolTest('PERM-1 allowing the microphone starts captioning', ($) async {
    final world = await TestWorld.create();
    await world.launch($);

    await startAndAllow($);

    expect(world.engine.listening, isTrue);
  });

  patrolTest('PERM-2 a denial can be retried and allowed', ($) async {
    final world = await TestWorld.create();
    final strings = world.strings;
    await world.launch($);

    await $('Start Captioning').tap();
    await $.platform.mobile.denyPermission();
    await $(strings.failureMicDeniedTitle).waitUntilVisible();
    expect($(strings.failureOpenSettings), findsNothing);
    expect(world.engine.listening, isFalse);

    await $(strings.failureTryAgain).tap();
    await $.platform.mobile.grantPermissionWhenInUse();
    await waitForRecording($);
  });

  patrolTest('PERM-3 a blocked microphone is fixed in Settings', ($) async {
    final world = await TestWorld.create();
    final strings = world.strings;
    await world.launch($);

    await $('Start Captioning').tap();
    await $.platform.mobile.denyPermission();
    await $(strings.failureTryAgain).tap();
    await $.platform.mobile.denyPermission();
    await $(strings.failureMicPermanentlyDeniedTitle).waitUntilVisible();

    await $(strings.failureOpenSettings).tap();
    for (final label in [
      'Permissions',
      'Microphone',
      'Allow only while using the app',
    ]) {
      await $.platform.android.tap(AndroidSelector(text: label));
    }
    // Back out to the app, which also leaves Settings closed for the next run.
    for (var screen = 0; screen < 3; screen++) {
      await $.platform.android.pressBack();
    }

    await $(strings.failureTryAgain).tap();
    await waitForRecording($);
  });
}
