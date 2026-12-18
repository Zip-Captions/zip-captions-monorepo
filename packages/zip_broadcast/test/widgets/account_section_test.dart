import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';
import 'package:zip_broadcast/src/providers/backend_available_provider.dart';
import 'package:zip_broadcast/src/screens/account_section.dart';
import 'package:zip_broadcast/src/shell/zb_app_shell.dart';
import 'package:zip_broadcast/src/widgets/alpha_not_available_notice.dart';
import 'package:zip_core/zip_core.dart';

class _FakeAuthNotifier extends AuthNotifier {
  _FakeAuthNotifier(this._initial);

  final AuthState _initial;
  final List<String> signInCalls = [];
  int signOutCalls = 0;

  @override
  AuthState build() => _initial;

  @override
  Future<void> signIn(String providerId) async {
    signInCalls.add(providerId);
  }

  @override
  Future<void> signOut() async {
    signOutCalls++;
  }
}

Widget _wrap(
  Widget child, {
  required _FakeAuthNotifier notifier,
  Future<void> Function()? requestSignOut,
  bool available = true,
}) => ProviderScope(
  overrides: [
    // These tests cover live sign-in; the alpha notice has its own tests
    // (`alpha_notice_test.dart`).
    backendAvailableProvider.overrideWithValue(available),
    authNotifierProvider.overrideWith(() => notifier),
  ],
  child: MaterialApp(
    localizationsDelegates: const [
      ZipBroadcastLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: ZipBroadcastLocalizations.supportedLocales,
    // `AccountSection`'s sign-out button reaches `ZbSignOutScope.of`
    // (Functional Design Q6) — this test only needs to confirm the
    // button calls through to whatever scope is in context; the
    // actual Rule 9 guard logic is `zb_app_shell_test.dart`'s job.
    home: ZbSignOutScope(
      requestSignOut: requestSignOut ?? notifier.signOut,
      child: Scaffold(body: child),
    ),
  ),
);

void main() {
  group('AccountSection', () {
    testWidgets('SignedOutState renders the sign-in card', (tester) async {
      final notifier = _FakeAuthNotifier(const AuthState.signedOut());
      await tester.pumpWidget(
        _wrap(const AccountSection(), notifier: notifier),
      );

      expect(find.byKey(const Key('sign-in-signed-out-card')), findsOneWidget);
      expect(
        find.byKey(const Key('sign-in-provider-google-button')),
        findsOneWidget,
      );
      expect(find.text('Sign in to broadcast'), findsOneWidget);
    });

    testWidgets('SigningInState shows a spinner on the active button', (
      tester,
    ) async {
      final notifier = _FakeAuthNotifier(
        const AuthState.signingIn(providerId: 'google'),
      );
      await tester.pumpWidget(
        _wrap(const AccountSection(), notifier: notifier),
      );

      final button = tester.widget<OutlinedButton>(
        find.byKey(const Key('sign-in-provider-google-button')),
      );
      expect(button.onPressed, isNull);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('SignedInState renders the account card', (tester) async {
      final notifier = _FakeAuthNotifier(
        const AuthState.signedIn(userId: 'user-1'),
      );
      await tester.pumpWidget(
        _wrap(const AccountSection(), notifier: notifier),
      );

      expect(find.byKey(const Key('sign-in-signed-in-card')), findsOneWidget);
      expect(
        find.byKey(const Key('sign-in-signed-in-status')),
        findsOneWidget,
      );
      expect(find.text('user-1'), findsOneWidget);
    });

    testWidgets('a stored session shows as signed out with no backend', (
      tester,
    ) async {
      // Unit 16 (NET-01): the alpha has no backend, so a session left in the
      // keychain must not show a sign-out control that would call one.
      final notifier = _FakeAuthNotifier(
        const AuthState.signedIn(userId: 'user-1'),
      );
      await tester.pumpWidget(
        _wrap(const AccountSection(), notifier: notifier, available: false),
      );

      expect(find.byKey(const Key('sign-in-signed-in-card')), findsNothing);
      expect(find.text('user-1'), findsNothing);
      expect(find.byType(AlphaNotAvailableNotice), findsOneWidget);
      expect(notifier.signOutCalls, 0);
    });

    testWidgets('AuthFailedState renders the failure alert', (tester) async {
      final notifier = _FakeAuthNotifier(
        const AuthState.authFailed(
          providerId: 'google',
          reason: AuthFailure.cancelled,
        ),
      );
      await tester.pumpWidget(
        _wrap(const AccountSection(), notifier: notifier),
      );

      expect(
        find.byKey(const Key('sign-in-auth-failure-card')),
        findsOneWidget,
      );
      expect(
        find.byKey(const Key('sign-in-auth-failure-alert')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('sign-in-retry-button')), findsOneWidget);
    });

    testWidgets('tapping the Google button calls signIn(google)', (
      tester,
    ) async {
      final notifier = _FakeAuthNotifier(const AuthState.signedOut());
      await tester.pumpWidget(
        _wrap(const AccountSection(), notifier: notifier),
      );

      await tester.tap(find.byKey(const Key('sign-in-provider-google-button')));
      await tester.pump();

      expect(notifier.signInCalls, ['google']);
    });

    testWidgets('tapping sign-out calls signOut()', (tester) async {
      final notifier = _FakeAuthNotifier(
        const AuthState.signedIn(userId: 'user-1'),
      );
      await tester.pumpWidget(
        _wrap(const AccountSection(), notifier: notifier),
      );

      await tester.tap(find.byKey(const Key('sign-in-sign-out-button')));
      await tester.pump();

      expect(notifier.signOutCalls, 1);
    });

    testWidgets(
      'tapping sign-out calls through ZbSignOutScope, not '
      'authNotifierProvider directly (Functional Design Q6)',
      (tester) async {
        final notifier = _FakeAuthNotifier(
          const AuthState.signedIn(userId: 'user-1'),
        );
        var scopeCalls = 0;
        await tester.pumpWidget(
          _wrap(
            const AccountSection(),
            notifier: notifier,
            requestSignOut: () async {
              scopeCalls++;
            },
          ),
        );

        await tester.tap(find.byKey(const Key('sign-in-sign-out-button')));
        await tester.pump();

        expect(scopeCalls, 1);
        // The scope's callback was a no-op stub — confirms the button
        // reaches the scope, not `authNotifierProvider.notifier.signOut()`
        // directly (which would have incremented this instead).
        expect(notifier.signOutCalls, 0);
      },
    );

    testWidgets(
      "tapping retry calls signIn with the failed state's providerId",
      (tester) async {
        final notifier = _FakeAuthNotifier(
          const AuthState.authFailed(
            providerId: 'google',
            reason: AuthFailure.network,
          ),
        );
        await tester.pumpWidget(
          _wrap(const AccountSection(), notifier: notifier),
        );

        await tester.tap(find.byKey(const Key('sign-in-retry-button')));
        await tester.pump();

        expect(notifier.signInCalls, ['google']);
      },
    );
  });
}
