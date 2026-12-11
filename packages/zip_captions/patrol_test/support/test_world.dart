import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:patrol/patrol.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_captions/src/app.dart';
import 'package:zip_captions/src/l10n/zc_strings.dart';
import 'package:zip_captions/src/providers/language_pack_providers.dart';
import 'package:zip_captions/src/routing/zc_router.dart';
import 'package:zip_core/zip_core.dart';

import '../../test/helpers/fake_language_pack_service.dart';
import 'fakes.dart';
import 'local_model.dart';

/// Everything outside the app, faked, for one test. Microphone permission is
/// the exception: it is the system's own.
class TestWorld {
  TestWorld._(this.prefs, this.strings);

  static Future<TestWorld> create() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    // This is test code, though not under test/.
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues({});
    final world = TestWorld._(
      await SharedPreferences.getInstance(),
      await ZcStrings.load(),
    );
    addTearDown(world.transcripts.dispose);
    return world;
  }

  final SharedPreferences prefs;
  final ZcStrings strings;
  final engine = ScriptedSttEngine();
  final transcripts = TranscriptRepository(
    TranscriptDatabase(NativeDatabase.memory()),
  );

  /// The local speech engine, for the flows that use it. Without it, the
  /// scripted engine captions.
  LocalModelWorld? localModel;

  /// Whether the device reports a screen lock.
  bool deviceSecured = true;

  /// How long without speech before the app stops the session.
  Duration inactivityTimeout = defaultSpeechInactivityTimeout;

  /// Starts the app as `bootstrap.dart` composes it.
  Future<void> launch(PatrolIntegrationTester $) async {
    zcRouter.go('/');
    await $.pumpWidgetAndSettle(
      ProviderScope(
        key: UniqueKey(),
        retry: noProviderRetry,
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          audioDeviceServiceProvider.overrideWithValue(
            MobileAudioDeviceService(prefs),
          ),
          languagePackServiceProvider.overrideWithValue(
            FakeLanguagePackService(),
          ),
          sttEngineRegistryProvider.overrideWithValue(
            SttEngineRegistry()..register(engine),
          ),
          resolvedLocaleIdProvider.overrideWithValue('en-US'),
          transcriptRepositoryProvider.overrideWith((ref) async => transcripts),
          deviceSecuredProvider.overrideWith((ref) async => deviceSecured),
          wakeLockServiceProvider.overrideWithValue(FakeWakeLockService()),
          speechInactivityTimeoutProvider.overrideWithValue(inactivityTimeout),
          ...?localModel?.overrides,
        ],
        child: const ZipCaptionsApp(),
      ),
    );
    // With the local engine, the first-run offer covers the home screen.
    if (localModel == null) {
      await $('Start Captioning').waitUntilVisible();
    } else {
      await $('Start Captioning').waitUntilExists();
    }
  }
}
