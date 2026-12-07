// The drawer must stay usable in a window too short for all its entries.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';
import 'package:zip_broadcast/src/shell/zb_nav_drawer.dart';

void main() {
  Future<void> pumpDrawer(
    WidgetTester tester, {
    required double height,
    ValueChanged<String>? onTap,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(600, height);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates:
            ZipBroadcastLocalizations.localizationsDelegates,
        supportedLocales: ZipBroadcastLocalizations.supportedLocales,
        home: Scaffold(
          body: ZbNavDrawer(currentLocation: '/', onTap: onTap ?? (_) {}),
        ),
      ),
    );
  }

  testWidgets('a short window scrolls to Settings', (tester) async {
    final tapped = <String>[];
    await pumpDrawer(tester, height: 300, onTap: tapped.add);
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));

    expect(tapped, ['/settings']);
  });

  testWidgets('a tall window pins Settings to the bottom', (tester) async {
    await pumpDrawer(tester, height: 900);

    final tile = find.widgetWithText(ListTile, 'Settings');
    expect(tester.getBottomLeft(tile).dy, 900);
  });
}
