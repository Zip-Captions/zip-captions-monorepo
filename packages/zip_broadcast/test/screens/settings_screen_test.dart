import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_broadcast/src/providers/broadcast_engine_source_provider.dart';
import 'package:zip_broadcast/src/providers/obs_connection_notifier.dart';
import 'package:zip_broadcast/src/providers/overlay_window_controller_provider.dart';
import 'package:zip_broadcast/src/widgets/external_display_controls.dart';
import 'package:zip_core/overlay.dart';
import 'package:zip_core/zip_core.dart' hide Failed;

import '../helpers/fake_notifiers.dart';
import '../helpers/zb_test_harness.dart';

class _FakeSignedOutAuthNotifier extends AuthNotifier {
  @override
  AuthState build() => const AuthState.signedOut();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('SettingsScreen', () {
    testWidgets('BR1.2: the speech engine detail and licences open',
        (tester) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        buildZbApp(
          prefs: prefs,
          initialLocation: '/settings',
          overrides: [
            obsConnectionNotifierProvider
                .overrideWith(FakeDisconnectedObsConnectionNotifier.new),
            localSpeechEngineProvider.overrideWithValue(true),
            speechEngineViewProvider.overrideWith(
              (ref, localeId) async => const SpeechEngineView(
                device: DeviceProfile(
                  platform: DevicePlatform.macos,
                  architecture: CpuArchitecture.arm64,
                ),
                models: [],
                states: {},
                automatic: SelectionResult(
                  outcome: SelectionOutcome.noEngine,
                  reason: ReasonKind.noModelFitsThisComputer,
                ),
              ),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('settings-speech-engine')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('engine-automatic')), findsOneWidget);

      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('settings-licences-tile')));
      await tester.pumpAndSettle();
      expect(find.byType(LicensePage), findsOneWidget);
    });

    testWidgets('shows all 6 category rows in list view', (tester) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        buildZbApp(
          prefs: prefs,
          initialLocation: '/settings',
          overrides: [
            obsConnectionNotifierProvider
                .overrideWith(FakeDisconnectedObsConnectionNotifier.new),
          ],
        ),
      );
      await tester.pumpAndSettle();

      for (final label in [
        'Appearance',
        'OBS WebSocket',
        'Output Targets',
        'Audio Inputs',
        'Transcripts & Behaviour',
        'Account',
      ]) {
        expect(find.text(label), findsOneWidget, reason: '$label not found');
      }
    });

    testWidgets('tapping Account shows the sign-in card (S-15)',
        (tester) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        buildZbApp(
          prefs: prefs,
          initialLocation: '/settings',
          overrides: [
            obsConnectionNotifierProvider
                .overrideWith(FakeDisconnectedObsConnectionNotifier.new),
            authNotifierProvider.overrideWith(_FakeSignedOutAuthNotifier.new),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Account'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('sign-in-signed-out-card')), findsOneWidget);
    });

    testWidgets('tapping OBS WebSocket shows OBS detail view', (tester) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        buildZbApp(
          prefs: prefs,
          initialLocation: '/settings',
          overrides: [
            obsConnectionNotifierProvider
                .overrideWith(FakeDisconnectedObsConnectionNotifier.new),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('OBS WebSocket'));
      await tester.pumpAndSettle();

      expect(find.text('Host'), findsOneWidget);
      expect(find.text('Port'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Test Connection'), findsOneWidget);
    });

    testWidgets('OBS password field uses obscureText', (tester) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        buildZbApp(
          prefs: prefs,
          initialLocation: '/settings',
          overrides: [
            obsConnectionNotifierProvider
                .overrideWith(FakeDisconnectedObsConnectionNotifier.new),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('OBS WebSocket'));
      await tester.pumpAndSettle();

      final passwordField = tester.widget<TextField>(
        find
            .ancestor(
              of: find.text('Password'),
              matching: find.byType(TextField),
            )
            .first,
      );
      expect(passwordField.obscureText, isTrue);
    });

    testWidgets('back button from OBS detail returns to list', (tester) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        buildZbApp(
          prefs: prefs,
          initialLocation: '/settings',
          overrides: [
            obsConnectionNotifierProvider
                .overrideWith(FakeDisconnectedObsConnectionNotifier.new),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('OBS WebSocket'));
      await tester.pumpAndSettle();

      expect(find.byType(BackButton), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();

      // Back in list view — all category rows visible again.
      expect(find.text('Appearance'), findsOneWidget);
      expect(find.text('OBS WebSocket'), findsOneWidget);
    });

    testWidgets('tapping Appearance shows Appearance detail', (tester) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        buildZbApp(
          prefs: prefs,
          initialLocation: '/settings',
          overrides: [
            obsConnectionNotifierProvider
                .overrideWith(FakeDisconnectedObsConnectionNotifier.new),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Appearance'));
      await tester.pumpAndSettle();

      expect(find.text('Text size'), findsOneWidget);
    });

    testWidgets(
        'Output Targets detail contains ComingSoonCard for Remote Viewers',
        (tester) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        buildZbApp(
          prefs: prefs,
          initialLocation: '/settings',
          overrides: [
            obsConnectionNotifierProvider
                .overrideWith(FakeDisconnectedObsConnectionNotifier.new),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Output Targets'));
      await tester.pumpAndSettle();

      expect(find.text('Remote Viewers'), findsOneWidget);
      expect(find.text('Coming soon'), findsAtLeastNWidgets(1));
    });

    testWidgets(
        'Output Targets detail hosts the external display controls and no '
        'Phase 1 overlay switch', (tester) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        buildZbApp(
          prefs: prefs,
          initialLocation: '/settings',
          overrides: [
            obsConnectionNotifierProvider
                .overrideWith(FakeDisconnectedObsConnectionNotifier.new),
            externalDisplayStatusProvider.overrideWith(
              (ref) => Stream.value(const Off()),
            ),
            displayListProvider.overrideWith(
              (ref) => Stream.value(const <DisplayInfo>[]),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Output Targets'));
      await tester.pumpAndSettle();

      expect(find.byType(ExternalDisplayControls), findsOneWidget);
      expect(find.text('External Display'), findsOneWidget);
      expect(find.text('Available Displays'), findsOneWidget);
      expect(find.text('Caption Overlay'), findsNothing);
    });
  });
}
