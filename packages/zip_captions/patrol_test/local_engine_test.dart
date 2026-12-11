import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:zip_captions/src/l10n/zc_model_strings.dart';

import 'support/actions.dart';
import 'support/local_model.dart';
import 'support/test_world.dart';

Finder _key(String key) => find.byKey(Key(key));

/// The download dialog closes itself once the model is installed. The install
/// runs on real I/O, so this waits in real time.
Future<void> _installed(PatrolIntegrationTester $) async {
  final deadline = DateTime.now().add(const Duration(seconds: 30));
  while (find.byType(AlertDialog).evaluate().isNotEmpty) {
    if (DateTime.now().isAfter(deadline)) fail('The model never installed');
    await $.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  patrolTest('LOC-1 with no model the device recogniser is the named '
      'fallback', ($) async {
    final local = LocalModelWorld();
    final world = await TestWorld.create()
      ..localModel = local;
    await world.launch($);
    await $(_key('model-offer-not-now')).tap();
    expect(local.transport.requests, isEmpty);

    await tapStart($, world);
    await allowMicrophoneIfAsked($);
    // The offer again, once, over the running session.
    await $(_key('model-offer-not-now')).tap();
    await waitForRecording($);

    await $(
      world.strings.engineInUse(
        '${world.strings.engineDeviceRecogniser} '
        '(${world.strings.engineFallbackSuffix})',
      ),
    ).waitUntilVisible();
    world.engine.say('marker-one');
    await $(caption('marker-one')).waitUntilVisible();
  });

  patrolTest('LOC-2 a model downloaded at first run captions the session', (
    $,
  ) async {
    final local = LocalModelWorld();
    final world = await TestWorld.create()
      ..localModel = local;
    await world.launch($);
    await $(_key('model-offer-download')).tap();
    await _installed($);

    await startRecording($, world);

    await $(world.strings.engineInUse('Test model')).waitUntilVisible();
    expect(local.capture.opened, hasLength(1));
    local.recogniser.streams.last.result('marker-one', isFinal: true);
    await $(caption('marker-one')).waitUntilVisible();
    // The download was the only request; captioning makes none (AC24.1).
    expect(local.transport.requests, hasLength(1));
  });

  patrolTest('LOC-3 a chosen model that is missing offers a way on', ($) async {
    final world = await TestWorld.create()
      ..localModel = LocalModelWorld();
    await world.prefs.setString('stt.engineChoice', 'local:test-model');
    await world.launch($);
    await $(_key('model-offer-not-now')).tap();

    await tapStart($, world);

    await $(
      world.strings.reason('reasonExplicitChoiceNotInstalled', ''),
    ).waitUntilVisible();
    await $(_key('start-action-useAutomaticThisSession')).tap();
    await allowMicrophoneIfAsked($);
    await $(_key('model-offer-not-now')).tap();
    await waitForRecording($);
  });
}
