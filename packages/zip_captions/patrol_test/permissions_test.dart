import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import 'support/actions.dart';
import 'support/test_world.dart';

void main() {
  patrolTest(
    'PERM-1 allowing the microphone starts captioning',
    tags: [
      'fresh',
      'perm1',
    ],
    ($) async {
      final world = await TestWorld.create();
      await world.launch($);

      await startAndAllow($, world);

      expect(world.engine.listening, isTrue);
    },
  );

  patrolTest(
    'PERM-2 a denial can be retried and allowed',
    skip: patrolTargetPlatform != PatrolTargetPlatform.android,
    (
      $,
    ) async {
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
    },
  );

  patrolTest(
    'PERM-3 a blocked microphone is fixed in Settings',
    skip: patrolTargetPlatform != PatrolTargetPlatform.android,
    (
      $,
    ) async {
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
      // Back out to the app, which also closes Settings for the next run.
      for (var screen = 0; screen < 3; screen++) {
        await $.platform.android.pressBack();
      }

      await $(strings.failureTryAgain).tap();
      await waitForRecording($);
    },
  );

  // iOS asks once, and ends an app whose permission changes in Settings, so
  // the flow stops when Settings opens.
  patrolTest(
    'PERM-4 blocked leads to Settings',
    tags: ['fresh', 'perm4'],
    skip: patrolTargetPlatform != PatrolTargetPlatform.iOS,
    (
      $,
    ) async {
      final world = await TestWorld.create();
      final strings = world.strings;
      await world.launch($);

      await tapStart($, world);
      await $.platform.mobile.denyPermission();
      await $(strings.failureMicPermanentlyDeniedTitle).waitUntilVisible();
      await $(strings.failureOpenSettings).tap();

      // The Simulator lands on Settings' first page, not the app's own.
      await $.platform.ios.waitUntilVisible(
        const IOSSelector(text: 'General'),
        appId: 'com.apple.Preferences',
      );
      await $.platform.mobile.openApp();
    },
  );

  patrolTest(
    'EXP-1 the explainer asks nothing until Continue',
    tags: ['fresh', 'exp1'],
    skip: patrolTargetPlatform != PatrolTargetPlatform.iOS,
    (
      $,
    ) async {
      final world = await TestWorld.create();
      final strings = world.strings;
      await world.launch($);

      await $('Start Captioning').tap();
      await $(strings.speechExplainerNotNow).tap();
      await $('Start Captioning').waitUntilVisible();
      expect(world.engine.listening, isFalse);

      await startAndAllow($, world);
    },
  );
}
