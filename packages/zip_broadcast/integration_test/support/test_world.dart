import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_broadcast/src/app.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations_en.dart';
import 'package:zip_broadcast/src/providers/broadcast_captioning_starter.dart';
import 'package:zip_broadcast/src/providers/obs_connection_notifier.dart';
import 'package:zip_broadcast/src/providers/overlay_window_controller_provider.dart';
import 'package:zip_broadcast/src/providers/pop_out_providers.dart';
import 'package:zip_broadcast/src/providers/stt_engine_factory_provider.dart';
import 'package:zip_broadcast/src/routing/zb_router.dart';
import 'package:zip_core/overlay.dart';
import 'package:zip_core/zip_core.dart' hide Failed;

import '../../test/helpers/mock_obs_websocket_target.dart';
import '../../test/helpers/mock_stt_engine.dart';
import 'fakes.dart';
import 'wait.dart';

/// A logical width above the shell's breakpoint: navigation rail.
const wideWindow = 1280.0;

/// A logical width below the shell's breakpoint: app bar and drawer.
const narrowWindow = 600.0;

final l10n = ZipBroadcastLocalizationsEn();

/// Everything outside the app, faked, for one test.
class TestWorld {
  TestWorld._(this.prefs, this.browserSourcePort, this.auth);

  static Future<TestWorld> create({
    bool signedIn = true,
    Map<String, Object> settings = const {},
  }) async {
    GoogleFonts.config.allowRuntimeFetching = false;
    final port = await freePort();
    SharedPreferences.setMockInitialValues({
      'output.browserSourcePort': port,
      ...settings,
    });
    FlutterSecureStorage.setMockInitialValues({});
    final world = TestWorld._(
      await SharedPreferences.getInstance(),
      port,
      FakeAuthService(signedIn: signedIn),
    );
    addTearDown(world.transcripts.dispose);
    return world;
  }

  final SharedPreferences prefs;
  final int browserSourcePort;
  final FakeAuthService auth;

  final transcripts = TranscriptRepository(
    TranscriptDatabase(NativeDatabase.memory()),
  );
  final wakeLock = CountingWakeLockService();
  final identity = FakeIdentityRepository();
  final ice = FakeIceServerProvider();
  final signaling = FakeSignalingService();
  final transport = FakeBroadcastTransport();
  final obs = MockObsWebSocketTarget();
  final externalWindow = FakeWindowPlatform();
  final popOutWindow = FakeWindowPlatform();

  /// The latest engine built for each audio input id.
  final engines = <String, MockSttEngine>{};

  /// Input ids whose engine fails to initialise.
  final failingInit = <String>{};

  /// Input ids whose engine fails to start listening.
  final failingStart = <String>{};

  MockSttEngine get engine => engines['default']!;

  /// Starts the app as `main.dart` composes it.
  Future<void> launch(WidgetTester tester, {double width = wideWindow}) async {
    // Only the pixel ratio changes. Overriding the physical size makes the app
    // render frames that do not match the real window, which then never shows
    // them: it stays on "Test starting...".
    tester.view.devicePixelRatio = tester.view.physicalSize.width / width;
    zbRouter.go('/');
    // Without this, `enterText` has no keyboard to type into on a live device.
    tester.testTextInput.register();
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        retry: noProviderRetry,
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          authServiceProvider.overrideWithValue(auth),
          captioningStarterProvider.overrideWith(
            BroadcastCaptioningStarter.new,
          ),
          transcriptRepositoryProvider.overrideWith((ref) async => transcripts),
          wakeLockServiceProvider.overrideWithValue(wakeLock),
          sttEngineFactoryProvider.overrideWith((ref, id) {
            return engines[id] = MockSttEngine()
              ..shouldFailInit = failingInit.contains(id)
              ..shouldFailStart = failingStart.contains(id);
          }),
          broadcastIdentityRepositoryProvider.overrideWithValue(identity),
          iceServerProviderProvider.overrideWithValue(ice),
          signalingServiceProvider.overrideWithValue(signaling),
          broadcastTransportFactoryProvider.overrideWithValue(() => transport),
          obsWebSocketTargetProvider.overrideWithValue(obs),
          overlayWindowControllerProvider.overrideWith((ref) {
            final controller = externalWindow.controller(
              const ExternalDisplayMode(),
            );
            ref.onDispose(controller.dispose);
            return controller;
          }),
          popOutWindowControllerProvider.overrideWith((ref) {
            final controller = popOutWindow.controller(const PopOutMode());
            ref.onDispose(controller.dispose);
            return controller;
          }),
          displayListProvider.overrideWith(
            (ref) => Stream.value(testDisplays),
          ),
        ],
        child: const ZipBroadcastApp(),
      ),
    );
    await waitForFinder(tester, find.text(l10n.homeStartBroadcast));
  }

  /// Removes the app, which disposes every provider and output target.
  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 300));
    tester.view.reset();
  }

  /// Emits one scripted result from the engine of input [id].
  void say(String text, {bool isFinal = true, String id = 'default'}) {
    engines[id]!.emit(
      SttResult(
        text: text,
        isFinal: isFinal,
        confidence: 1,
        timestamp: DateTime.now().toUtc(),
        sourceId: id,
      ),
    );
  }
}
