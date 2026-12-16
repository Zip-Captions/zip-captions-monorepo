// Unit 16 (NET-01, NET-03): sign-in and broadcasting stay visible and inert in
// the alpha, show one notice, and start no network request. The default
// `backendAvailableProvider` (false) is what these tests exercise; the
// existing sign-in and go-live tests override it with true.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';
import 'package:zip_broadcast/src/providers/audio_input_config_notifier.dart';
import 'package:zip_broadcast/src/providers/backend_available_provider.dart';
import 'package:zip_broadcast/src/providers/broadcast_recording_notifier.dart';
import 'package:zip_broadcast/src/screens/account_section.dart';
import 'package:zip_broadcast/src/screens/broadcast_screen.dart';
import 'package:zip_broadcast/src/shell/zb_app_shell.dart';
import 'package:zip_core/zip_core.dart';

import '../helpers/fake_notifiers.dart';

const _notice = 'Not available in this alpha';
const _noticeKey = Key('alpha-not-available-notice');

/// Everything a screen could call to reach a backend, recorded.
class _Calls {
  final List<String> signIn = [];
  int goLive = 0;
  int identityFetches = 0;
  int connections = 0;
}

class _FakeAuthNotifier extends AuthNotifier {
  _FakeAuthNotifier(this._initial, this._calls);
  final AuthState _initial;
  final _Calls _calls;

  @override
  AuthState build() => _initial;

  @override
  Future<void> signIn(String providerId) async => _calls.signIn.add(providerId);
}

class _FakeSession extends BroadcastSessionNotifier {
  _FakeSession(this._calls);
  final _Calls _calls;

  @override
  BroadcasterSessionState build() => const BroadcasterSessionState.offline();

  @override
  Future<void> goLive() async => _calls.goLive++;
}

class _FakeBroadcastSettings extends BroadcastSettingsNotifier {
  @override
  BroadcastSettings build() =>
      const BroadcastSettings(sessionName: 'My Stream');
}

class _FakeIdentity implements BroadcastIdentityRepository {
  _FakeIdentity(this._calls);
  final _Calls _calls;

  @override
  Future<BroadcastId> getOrCreateMine() async {
    _calls.identityFetches++;
    return BroadcastId.parse('K7M9X2');
  }
}

Future<_Calls> _pump(
  WidgetTester tester, {
  required Widget child,
  AuthState auth = const AuthState.signedOut(),
  bool? backendAvailable,
}) async {
  final calls = _Calls();
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        authNotifierProvider.overrideWith(() => _FakeAuthNotifier(auth, calls)),
        broadcastSessionNotifierProvider.overrideWith(
          () => _FakeSession(calls),
        ),
        broadcastSettingsNotifierProvider.overrideWith(
          _FakeBroadcastSettings.new,
        ),
        broadcastIdentityRepositoryProvider.overrideWithValue(
          _FakeIdentity(calls),
        ),
        audioInputConfigNotifierProvider.overrideWith(
          FakeEmptyAudioInputConfigNotifier.new,
        ),
        broadcastRecordingNotifierProvider.overrideWith(
          FakeIdleBroadcastRecordingNotifier.new,
        ),
        if (backendAvailable != null)
          backendAvailableProvider.overrideWithValue(backendAvailable),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          ZipBroadcastLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: ZipBroadcastLocalizations.supportedLocales,
        home: ZbSignOutScope(
          requestSignOut: () async {},
          child: Scaffold(body: child),
        ),
      ),
    ),
  );
  await tester.pump();
  return calls;
}

OutlinedButton _googleButton(WidgetTester tester) => tester.widget(
  find.byKey(const Key('sign-in-provider-google-button')),
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('sign-in (AccountSection), default alpha build', () {
    testWidgets('stays visible, is inert and shows the notice', (tester) async {
      final calls = await _pump(tester, child: const AccountSection());

      expect(find.byKey(const Key('sign-in-signed-out-card')), findsOneWidget);
      expect(find.byKey(_noticeKey), findsOneWidget);
      expect(find.text(_notice), findsOneWidget);
      expect(_googleButton(tester).onPressed, isNull);

      await tester.tap(
        find.byKey(const Key('sign-in-provider-google-button')),
        warnIfMissed: false,
      );
      await tester.pump();
      expect(calls.signIn, isEmpty);
    });

    testWidgets('a failed-sign-in card cannot retry', (tester) async {
      final calls = await _pump(
        tester,
        child: const AccountSection(),
        auth: const AuthState.authFailed(
          providerId: 'google',
          reason: AuthFailure.cancelled,
        ),
      );

      expect(find.text(_notice), findsOneWidget);
      final retry = tester.widget<OutlinedButton>(
        find.byKey(const Key('sign-in-retry-button')),
      );
      expect(retry.onPressed, isNull);
      expect(calls.signIn, isEmpty);
    });

    testWidgets('with a backend, sign-in works and no notice shows', (
      tester,
    ) async {
      final calls = await _pump(
        tester,
        child: const AccountSection(),
        backendAvailable: true,
      );

      expect(find.byKey(_noticeKey), findsNothing);
      await tester.tap(find.byKey(const Key('sign-in-provider-google-button')));
      await tester.pump();
      expect(calls.signIn, ['google']);
    });
  });

  group('broadcasting (BroadcastScreen), default alpha build', () {
    testWidgets('signed out: the overlay shows the notice', (tester) async {
      final calls = await _pump(tester, child: const BroadcastScreen());

      expect(find.byKey(const Key('broadcast-signed-out-overlay')), findsOne);
      expect(find.byKey(_noticeKey), findsOneWidget);
      expect(calls.identityFetches, 0);
      expect(calls.goLive, 0);
    });

    testWidgets('even with a stored session it is treated as signed out', (
      tester,
    ) async {
      final calls = await _pump(
        tester,
        child: const BroadcastScreen(),
        auth: const AuthState.signedIn(userId: 'u1'),
      );

      expect(find.byKey(_noticeKey), findsOneWidget);
      expect(find.byKey(const Key('broadcast-url-row')), findsNothing);
      final goLive = tester.widget<FilledButton>(
        find.byKey(const Key('broadcast-go-live-button')),
      );
      expect(goLive.onPressed, isNull);
      expect(calls.identityFetches, 0);
      expect(calls.goLive, 0);
    });

    testWidgets('with a backend, signed in, Go live works', (tester) async {
      final calls = await _pump(
        tester,
        child: const BroadcastScreen(),
        auth: const AuthState.signedIn(userId: 'u1'),
        backendAvailable: true,
      );

      expect(find.byKey(_noticeKey), findsNothing);
      expect(calls.identityFetches, 1);
      final goLive = find.byKey(const Key('broadcast-go-live-button'));
      await tester.ensureVisible(goLive);
      await tester.tap(goLive);
      await tester.pump();
      expect(calls.goLive, 1);
    });
  });

  group('no network from the notice path (NET-01)', () {
    testWidgets('opening both screens and tapping every control connects to '
        'nothing', (tester) async {
      var attempts = 0;
      await HttpOverrides.runZoned(
        () => IOOverrides.runZoned(
          () async {
            for (final child in <Widget>[
              const AccountSection(),
              const BroadcastScreen(),
            ]) {
              await _pump(tester, child: child);
              for (final key in const [
                'sign-in-provider-google-button',
                'sign-in-retry-button',
                'broadcast-go-live-button',
              ]) {
                final finder = find.byKey(Key(key));
                if (finder.evaluate().isNotEmpty) {
                  await tester.tap(finder, warnIfMissed: false);
                  await tester.pump();
                }
              }
            }
          },
          socketConnect:
              (host, port, {sourceAddress, sourcePort = 0, timeout}) {
                attempts++;
                throw const SocketException('recorded');
              },
        ),
        createHttpClient: (context) {
          attempts++;
          throw const SocketException('recorded');
        },
      );
      expect(attempts, 0);
    });
  });
}
