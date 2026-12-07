// The Save Transcripts switch on a device without authentication.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';
import 'package:zip_broadcast/src/screens/settings_screen.dart';
import 'package:zip_core/zip_core.dart';

void main() {
  testWidgets('the stored choice can be turned off but not on', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 900);
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'transcript.captureEnabled': true,
    });
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          deviceSecuredProvider.overrideWithValue(const AsyncData(false)),
        ],
        child: const MaterialApp(
          localizationsDelegates:
              ZipBroadcastLocalizations.localizationsDelegates,
          supportedLocales: ZipBroadcastLocalizations.supportedLocales,
          home: SettingsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Transcripts & Behaviour'));
    await tester.pumpAndSettle();
    final toggle = find.widgetWithText(SwitchListTile, 'Save Transcripts');
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);

    await tester.tap(toggle);
    await tester.pumpAndSettle();

    expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
    expect(tester.widget<SwitchListTile>(toggle).onChanged, isNull);
  });
}
