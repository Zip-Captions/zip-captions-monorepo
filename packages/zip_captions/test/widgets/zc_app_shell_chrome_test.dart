/// Widget tests for ZcAppShell navigation chrome.
///
/// Regression coverage for the R1 bug where a BottomNavigationBar appeared on
/// mobile screens instead of the hamburger + ZcNavDrawer layout.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_captions/src/l10n/zc_strings.dart';
import 'package:zip_captions/src/providers/pop_out_providers.dart';
import 'package:zip_captions/src/shell/zc_app_shell.dart';
import 'package:zip_core/overlay.dart';
import 'package:zip_core/zip_core.dart';

import '../helpers/fake_pop_out_controller.dart';

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

GoRouter _router(String initialLocation) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    ShellRoute(
      builder: (ctx, state, child) => ZcAppShell(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (ctx, s) => const SizedBox(key: Key('home')),
        ),
        GoRoute(
          path: '/join',
          builder: (ctx, s) => const SizedBox(key: Key('join')),
        ),
        GoRoute(
          path: '/recording',
          builder: (ctx, s) => const SizedBox(key: Key('recording')),
        ),
        GoRoute(
          path: '/settings',
          builder: (ctx, s) => const SizedBox(key: Key('settings')),
        ),
        GoRoute(
          path: '/history',
          builder: (ctx, s) => const SizedBox(key: Key('history')),
          routes: [
            GoRoute(
              path: ':sessionId',
              builder: (ctx, s) => const SizedBox(key: Key('transcript')),
            ),
          ],
        ),
      ],
    ),
  ],
);

Future<void> _pump(
  WidgetTester tester,
  String initialLocation, {
  Size physicalSize = const Size(375, 812),
  List<Override> overrides = const [],
}) async {
  // Riverpod 3 rejects the same provider twice in one container. A caller's
  // [overrides] wins over the defaults below (an override list is last-wins,
  // but a duplicate is an error), so drop the default [zcStringsProvider]
  // entry when the caller supplies its own.
  final callerOverridesStrings = overrides.any(
    (o) => o is $ProviderOverride && o.origin == zcStringsProvider,
  );
  tester.view.physicalSize = physicalSize;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        transcriptWriterTargetProvider.overrideWith((_) {}),
        // The shell only builds its chrome once the copy has loaded, exactly
        // as it does in the app; without this the ARB would be read through
        // `rootBundle` and the shell would render the bare child.
        if (!callerOverridesStrings)
          zcStringsProvider.overrideWith(
            (ref) async => const ZcStrings.fromMap({
              'navJoinBroadcast': 'Join Broadcast',
              'joinBroadcastSubmit': 'Join',
            }),
          ),
        // The shell now owns a pop-out target. The controller runs over fakes
        // so no platform channel or display observer is opened per test.
        popOutWindowControllerProvider.overrideWithValue(
          fakePopOutController(),
        ),
        displayListProvider.overrideWith(
          (ref) => Stream<List<DisplayInfo>>.value(const <DisplayInfo>[]),
        ),
        ...overrides,
      ],
      child: MaterialApp.router(
        // NoSplash prevents the ink_sparkle.frag shader from being loaded
        // in the test environment, where the shader binary is unavailable.
        theme: ThemeData(splashFactory: NoSplash.splashFactory),
        routerConfig: _router(initialLocation),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  group('ZcAppShell — mobile chrome (≤ 768px)', () {
    testWidgets('shows AppBar and hamburger icon', (tester) async {
      await _pump(tester, '/');

      expect(find.byType(AppBar), findsOneWidget);
      expect(find.byIcon(Icons.menu), findsOneWidget);
    });

    testWidgets('no BottomNavigationBar on any route', (tester) async {
      for (final route in ['/', '/history', '/settings', '/recording']) {
        await _pump(tester, route);
        expect(
          find.byType(BottomNavigationBar),
          findsNothing,
          reason: 'BottomNavigationBar must not appear on $route',
        );
      }
    });

    testWidgets('no NavigationRail on mobile width', (tester) async {
      await _pump(tester, '/');

      expect(find.byType(NavigationRail), findsNothing);
    });

    testWidgets('tapping hamburger opens drawer with 5 destinations', (
      tester,
    ) async {
      await _pump(tester, '/');

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Caption'), findsOneWidget);
      expect(find.text('Join Broadcast'), findsOneWidget);
      expect(find.text('History'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
    });

    testWidgets('the drawer reads its join label from the ARB', (
      tester,
    ) async {
      await _pump(
        tester,
        '/',
        overrides: [
          zcStringsProvider.overrideWith(
            (ref) async => const ZcStrings.fromMap({
              'navJoinBroadcast': 'SENTINEL-JOIN',
            }),
          ),
        ],
      );

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();

      expect(find.text('SENTINEL-JOIN'), findsOneWidget);
    });

    testWidgets('the drawer joins the broadcast screen', (tester) async {
      await _pump(
        tester,
        '/',
        overrides: [
          zcStringsProvider.overrideWith(
            (ref) async => const ZcStrings.fromMap({
              'navJoinBroadcast': 'Join Broadcast',
            }),
          ),
        ],
      );

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Join Broadcast'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('join')), findsOneWidget);
    });

    testWidgets('AppBar title reflects current route', (tester) async {
      await _pump(tester, '/history');
      expect(find.text('History'), findsOneWidget);

      await _pump(tester, '/settings');
      expect(find.text('Settings'), findsOneWidget);

      await _pump(tester, '/');
      expect(find.text('Zip Captions'), findsOneWidget);
    });

    testWidgets('the join title is read from the ARB', (tester) async {
      await _pump(
        tester,
        '/join',
        overrides: [
          zcStringsProvider.overrideWith(
            (ref) async => const ZcStrings.fromMap({
              'joinBroadcastSubmit': 'SENTINEL-JOIN-TITLE',
            }),
          ),
        ],
      );

      expect(find.text('SENTINEL-JOIN-TITLE'), findsOneWidget);
      expect(find.text('Join'), findsNothing);
    });
  });

  group('ZcAppShell — desktop chrome (> 768px)', () {
    testWidgets('shows NavigationRail instead of AppBar hamburger', (
      tester,
    ) async {
      await _pump(tester, '/', physicalSize: const Size(1200, 800));

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byIcon(Icons.menu), findsNothing);
    });

    testWidgets('no BottomNavigationBar on desktop', (tester) async {
      await _pump(tester, '/', physicalSize: const Size(1200, 800));

      expect(find.byType(BottomNavigationBar), findsNothing);
    });
  });
}
