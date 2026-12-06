/// Widget tests for SettingsScreen device-auth guard on the transcript toggle.
///
/// Covers: toggle disabled when device has no screen lock; toggle enabled and
/// functional when device is secured.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_captions/src/l10n/zc_strings.dart';
import 'package:zip_captions/src/providers/device_auth_provider.dart';
import 'package:zip_captions/src/providers/external_link_provider.dart';
import 'package:zip_captions/src/screens/settings_screen.dart';
import 'package:zip_core/zip_core.dart';

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

Future<void> _pump(
  WidgetTester tester, {
  required bool deviceSecured,
  // TranscriptSettingsNotifier defaults to true when no key is stored,
  // so we always write an explicit value.
  bool captureEnabled = false,
  ExternalLinkOpener? openExternalLink,
}) async {
  SharedPreferences.setMockInitialValues({
    'transcript.captureEnabled': captureEnabled,
  });
  final prefs = await SharedPreferences.getInstance();
  // The privacy-policy copy comes from the ARB, as it does in the app.
  // `ZcStrings.load` reads the asset file directly, so this works in the
  // test binding.

  // The privacy-policy copy comes from the ARB, as it does in the app. The
  // file is read directly: the test binding does not serve it through
  // `rootBundle`.
  final arb =
      jsonDecode(File(ZcStrings.assetPath).readAsStringSync())
          as Map<String, dynamic>;
  final loadedStrings = ZcStrings.fromMap({
    for (final entry in arb.entries)
      if (!entry.key.startsWith('@') && entry.value is String)
        entry.key: entry.value as String,
  });
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        zcStringsProvider.overrideWith((_) async => loadedStrings),
        deviceSecuredProvider.overrideWith(
          (_) => Future.value(deviceSecured),
        ),
        if (openExternalLink != null)
          externalLinkOpenerProvider.overrideWithValue(openExternalLink),
      ],
      child: MaterialApp(
        theme: ThemeData(splashFactory: NoSplash.splashFactory),
        home: const SettingsScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

const _noLockSubtitle =
    'Requires a screen lock (PIN, pattern, or biometrics) '
    'to protect stored data.';

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  group('SettingsScreen — transcript toggle, unauthenticated device', () {
    testWidgets('toggle is disabled when device has no screen lock', (
      tester,
    ) async {
      await _pump(tester, deviceSecured: false);

      final toggle = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Save transcripts'),
      );
      expect(
        toggle.onChanged,
        isNull,
        reason: 'onChanged must be null to disable the toggle',
      );
    });

    testWidgets('toggle is off when device has no screen lock', (tester) async {
      await _pump(tester, deviceSecured: false, captureEnabled: true);

      final toggle = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Save transcripts'),
      );
      expect(
        toggle.value,
        isFalse,
        reason: 'value is always false when device is not secured',
      );
    });

    testWidgets('shows explanation subtitle when device has no screen lock', (
      tester,
    ) async {
      await _pump(tester, deviceSecured: false);

      expect(
        find.text(
          _noLockSubtitle,
        ),
        findsOneWidget,
      );
    });
  });

  group('SettingsScreen — transcript toggle, secured device', () {
    testWidgets('toggle is enabled when device has a screen lock', (
      tester,
    ) async {
      await _pump(tester, deviceSecured: true);

      final toggle = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Save transcripts'),
      );
      expect(
        toggle.onChanged,
        isNotNull,
        reason: 'onChanged must be non-null to enable the toggle',
      );
    });

    testWidgets('no subtitle shown when device is secured', (tester) async {
      await _pump(tester, deviceSecured: true);

      expect(
        find.text(
          _noLockSubtitle,
        ),
        findsNothing,
      );
    });

    testWidgets('toggle reflects stored captureEnabled state', (tester) async {
      await _pump(tester, deviceSecured: true, captureEnabled: true);

      final toggle = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Save transcripts'),
      );
      expect(toggle.value, isTrue);
    });

    testWidgets('tapping toggle calls setCaptureEnabled', (tester) async {
      await _pump(tester, deviceSecured: true);

      await tester.tap(find.widgetWithText(SwitchListTile, 'Save transcripts'));
      await tester.pumpAndSettle();

      final toggle = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Save transcripts'),
      );
      expect(toggle.value, isTrue);
    });
  });
  group('SettingsScreen — privacy policy link (NFR-U11-PRV-01)', () {
    const openFailedText =
        "Couldn't open the privacy policy. You can read it at "
        'zipsolutions.org/privacy.';

    testWidgets('the About section shows the privacy policy tile', (
      tester,
    ) async {
      await _pump(
        tester,
        deviceSecured: true,
        openExternalLink: (_) async => true,
      );

      expect(
        find.byKey(const Key('settings-privacy-policy-tile')),
        findsOneWidget,
      );
      expect(find.text('Privacy policy'), findsOneWidget);
    });

    testWidgets('tapping the tile opens the privacy policy URL once', (
      tester,
    ) async {
      final opened = <Uri>[];
      await _pump(
        tester,
        deviceSecured: true,
        openExternalLink: (uri) async {
          opened.add(uri);
          return true;
        },
      );

      // The section sits below the other groups, off-screen in the default
      // test viewport.
      final tile = find.byKey(const Key('settings-privacy-policy-tile'));
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      await tester.tap(tile);
      await tester.pump();
      await tester.pump();

      expect(opened, [Uri.parse('https://www.zipsolutions.org/privacy')]);
    });

    testWidgets('a refused launch shows the open-failed notice', (
      tester,
    ) async {
      await _pump(
        tester,
        deviceSecured: true,
        openExternalLink: (_) async => false,
      );

      // The section sits below the other groups, off-screen in the default
      // test viewport.
      final tile = find.byKey(const Key('settings-privacy-policy-tile'));
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      await tester.tap(tile);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text(openFailedText), findsOneWidget);
    });

    testWidgets('a successful launch shows no notice', (tester) async {
      await _pump(
        tester,
        deviceSecured: true,
        openExternalLink: (_) async => true,
      );

      // The section sits below the other groups, off-screen in the default
      // test viewport.
      final tile = find.byKey(const Key('settings-privacy-policy-tile'));
      await tester.ensureVisible(tile);
      await tester.tap(tile);
      await tester.pump();

      expect(find.text(openFailedText), findsNothing);
    });
  });
}
