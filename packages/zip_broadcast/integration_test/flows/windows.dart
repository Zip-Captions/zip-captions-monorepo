import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/actions.dart';
import '../support/test_world.dart';
import '../support/wait.dart';

/// The switch on the row of the display called [label].
Finder _displaySwitch(String label) => find.descendant(
  // The nearest Row holds the label; the next one holds the switch.
  of: find.ancestor(of: find.text(label), matching: find.byType(Row)).at(1),
  matching: find.byType(Switch),
);

bool _isOn(WidgetTester tester, String label) =>
    tester.widget<Switch>(_displaySwitch(label)).value;

/// The display list arrives after the first frame.
Future<void> _waitForDisplays(WidgetTester tester) =>
    waitForFinder(tester, find.text('Projector'));

Future<void> _openOn(
  WidgetTester tester,
  TestWorld world,
  String label,
) async {
  await _waitForDisplays(tester);
  final windows = world.externalWindow;
  final count = windows.created.length;
  await tapOn(tester, _displaySwitch(label));
  await waitFor(tester, 'a window', () => windows.created.length > count);
  await windows.reportReady();
  await waitFor(tester, 'the switch on', () => _isOn(tester, label));
}

const _popOut = Key('popOutInSurfaceToggle');
const _popOutBanner = Key('popOutBanner');

Future<void> _enterPopOut(WidgetTester tester, TestWorld world) async {
  await startCaptioning(tester, world);
  await tapOn(tester, find.byKey(_popOut));
  await waitFor(
    tester,
    'a pop-out window',
    () => world.popOutWindow.created.isNotEmpty,
  );
  await world.popOutWindow.reportReady();
  await waitForFinder(tester, find.byKey(_popOutBanner));
}

void windowFlows() {
  group('external display and pop-out', () {
    testWidgets('EXT-1 a display can be switched on and off', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);

      await _openOn(tester, world, 'Projector');
      expect(world.externalWindow.shown.length, 1);

      await tapOn(tester, _displaySwitch('Projector'));
      await waitFor(
        tester,
        'the window to close',
        () => world.externalWindow.closedByApp.length == 1,
      );
      expect(_isOn(tester, 'Projector'), isFalse);
      await world.close(tester);
    });

    testWidgets('EXT-2 position persists and a new display reopens', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await tapOn(tester, find.text(l10n.externalDisplayPositionTop));
      await waitFor(
        tester,
        'the saved position',
        () =>
            world.prefs.getString('output.externalDisplayCaptionPosition') ==
            'top',
      );
      await _openOn(tester, world, 'Built-in');

      await tapOn(tester, _displaySwitch('Projector'));

      await waitFor(
        tester,
        'a second window',
        () => world.externalWindow.created.length == 2,
      );
      expect(world.externalWindow.closedByApp.length, 1);
      expect(world.prefs.getString('output.externalDisplayId'), 'second');
      await world.close(tester);
    });

    testWidgets('EXT-3 a window that fails to open switches off', (
      tester,
    ) async {
      final world = await TestWorld.create();
      world.externalWindow.failCreate = true;
      await world.launch(tester);
      await _waitForDisplays(tester);

      await tapOn(tester, _displaySwitch('Projector'));

      await waitForFinder(
        tester,
        find.text(l10n.externalDisplayFailedCreate, skipOffstage: false),
      );
      expect(_isOn(tester, 'Projector'), isFalse);
      await world.close(tester);
    });

    testWidgets('EXT-3 a window closed from outside switches off', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await _openOn(tester, world, 'Projector');

      world.externalWindow.closeFromOutside();

      await waitFor(
        tester,
        'the switch off',
        () => !_isOn(tester, 'Projector'),
      );
      await world.close(tester);
    });

    testWidgets('POP-1 pop out and return', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await _enterPopOut(tester, world);

      await tapOn(tester, find.byKey(const Key('popOutReturn')));

      await waitFor(
        tester,
        'the captions to return',
        () => find.byKey(_popOutBanner).evaluate().isEmpty,
      );
      expect(world.popOutWindow.closedByApp.length, 1);
      await world.close(tester);
    });

    testWidgets('POP-2 stopping closes the pop-out', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await _enterPopOut(tester, world);

      await tapOn(tester, find.byTooltip(l10n.recordingControlsStop));

      await waitFor(
        tester,
        'the pop-out to close',
        () => world.popOutWindow.closedByApp.length == 1,
      );
      await world.close(tester);
    });
  });
}
