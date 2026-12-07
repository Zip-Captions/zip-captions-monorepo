import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_broadcast/src/screens/audio_source_config_screen.dart';
import 'package:zip_broadcast/src/screens/settings_screen.dart';

import '../support/actions.dart';
import '../support/test_world.dart';
import '../support/wait.dart';

/// Disposes the app and starts it again over the same stores.
Future<void> _relaunch(WidgetTester tester, TestWorld world) async {
  await world.close(tester);
  await world.launch(tester);
}

Future<void> _choose(WidgetTester tester, String current, String next) async {
  await tapOn(tester, find.text(current));
  await waitForFinder(tester, find.text(next));
  await tester.tap(find.text(next).last);
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _addInput(WidgetTester tester) =>
    tapOn(tester, find.text(l10n.audioSourceAddInput));

Future<void> _openInputs(WidgetTester tester) async {
  await tapOn(tester, find.text(l10n.homeManage));
  await waitForFinder(tester, find.text(l10n.audioSourceAddInput));
}

void settingsFlows() {
  group('settings and audio inputs', () {
    testWidgets('SET-1 appearance applies and survives a relaunch', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await openSettingsSection(tester, l10n.settingsAppearance);

      await _choose(
        tester,
        l10n.appearanceNewAtBottom,
        l10n.appearanceNewAtTop,
      );
      await tapOn(tester, switchTile(l10n.appearanceDarkTheme));
      await waitFor(
        tester,
        'the dark theme',
        () =>
            Theme.of(tester.element(find.byType(SettingsScreen))).brightness ==
            Brightness.dark,
      );

      await _relaunch(tester, world);
      await openSettingsSection(tester, l10n.settingsAppearance);
      expect(find.text(l10n.appearanceNewAtTop), findsOneWidget);
      expect(switchValue(tester, l10n.appearanceDarkTheme), isTrue);
      await world.close(tester);
    });

    testWidgets('SET-2 transcript and wake lock switches persist', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await openSettingsSection(tester, l10n.settingsTranscripts);
      final titles = [
        l10n.settingsSaveTranscripts,
        l10n.settingsKeepScreenOn,
        l10n.settingsReleaseOnPause,
      ];
      await waitForFinder(tester, switchTile(titles.first));
      final before = [for (final t in titles) switchValue(tester, t)];
      for (final title in titles) {
        await tapOn(tester, switchTile(title));
      }

      await _relaunch(tester, world);
      await openSettingsSection(tester, l10n.settingsTranscripts);
      await waitForFinder(tester, switchTile(titles.first));
      expect(
        [for (final t in titles) switchValue(tester, t)],
        [for (final value in before) !value],
      );
      await world.close(tester);
    });

    testWidgets('SET-3 OBS connection details persist', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await openSettingsSection(tester, l10n.settingsObs);

      await type(tester, l10n.settingsObsHost, 'obs.test');
      await type(tester, l10n.settingsObsPort, '4466');
      await type(tester, l10n.settingsObsPassword, 'not-a-secret');
      // The form saves after a 300 ms debounce.
      await waitFor(
        tester,
        'the settings to be saved',
        () => world.prefs.getInt('obs.port') == 4466,
      );

      // The password is written after the port, so wait for it too.
      var stored = await const FlutterSecureStorage().read(key: 'obs.password');
      for (var i = 0; i < 100 && stored != 'not-a-secret'; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        stored = await const FlutterSecureStorage().read(key: 'obs.password');
      }
      expect(stored == 'not-a-secret', isTrue, reason: 'password stored');

      await _relaunch(tester, world);
      await openSettingsSection(tester, l10n.settingsObs);
      await waitFor(
        tester,
        'the stored host',
        () => fieldText(tester, l10n.settingsObsHost) == 'obs.test',
      );
      expect(fieldText(tester, l10n.settingsObsPort), '4466');
      await waitFor(
        tester,
        'the stored password',
        () => fieldText(tester, l10n.settingsObsPassword) == 'not-a-secret',
      );
      await world.close(tester);
    });

    testWidgets('AUD-1 a labelled input shows on Home and persists', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await _openInputs(tester);

      await _addInput(tester);
      await waitForFinder(
        tester,
        find.text(l10n.audioSourceInputPosition(2), skipOffstage: false),
      );
      await type(tester, l10n.audioSourceLabel, 'Presenter');
      final colour = find
          .bySemanticsLabel(l10n.audioSourceColourOption(3))
          .last;
      await tester.ensureVisible(colour);
      await tester.tap(colour);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.byType(BackButton));

      await waitForFinder(tester, find.text('Presenter'));
      await _relaunch(tester, world);
      await waitForFinder(tester, find.text('Presenter'));
      expect(
        world.prefs.getString('zip_broadcast.audioInputConfigs'),
        contains('"colorIndex":2'),
      );
      await world.close(tester);
    });

    testWidgets('AUD-2 removing every input disables Start', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await _openInputs(tester);

      await tapOn(tester, find.byTooltip(l10n.audioSourceRemoveTooltip));

      await waitForFinder(tester, find.text(l10n.audioSourceNoInputs));
      await tester.tap(find.byType(BackButton));
      // The two screens share this message, so wait for the screen itself.
      await waitFor(
        tester,
        'Home',
        () =>
            location == '/' &&
            find.byType(AudioSourceConfigScreen).evaluate().isEmpty,
      );
      expect(buttonEnabled(tester, l10n.homeStartBroadcast), isFalse);
      await world.close(tester);
    });
  });
}
