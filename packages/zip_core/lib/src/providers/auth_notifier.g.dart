// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Broadcaster authentication orchestration (S-15).
///
/// Calls [AuthService] explicitly (this project's Riverpod convention is
/// explicit calls from notifiers, not reactive watchers) and republishes its
/// [AuthState] stream. Session restore (F-BA-2) reads [AuthService] state
/// synchronously in [build] — no network round trip blocks app start.

@ProviderFor(AuthNotifier)
final authNotifierProvider = AuthNotifierProvider._();

/// Broadcaster authentication orchestration (S-15).
///
/// Calls [AuthService] explicitly (this project's Riverpod convention is
/// explicit calls from notifiers, not reactive watchers) and republishes its
/// [AuthState] stream. Session restore (F-BA-2) reads [AuthService] state
/// synchronously in [build] — no network round trip blocks app start.
final class AuthNotifierProvider
    extends $NotifierProvider<AuthNotifier, AuthState> {
  /// Broadcaster authentication orchestration (S-15).
  ///
  /// Calls [AuthService] explicitly (this project's Riverpod convention is
  /// explicit calls from notifiers, not reactive watchers) and republishes its
  /// [AuthState] stream. Session restore (F-BA-2) reads [AuthService] state
  /// synchronously in [build] — no network round trip blocks app start.
  AuthNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authNotifierHash();

  @$internal
  @override
  AuthNotifier create() => AuthNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthState>(value),
    );
  }
}

String _$authNotifierHash() => r'd8991a9cdf7b2abe4f30fa4398b51a489cf6d424';

/// Broadcaster authentication orchestration (S-15).
///
/// Calls [AuthService] explicitly (this project's Riverpod convention is
/// explicit calls from notifiers, not reactive watchers) and republishes its
/// [AuthState] stream. Session restore (F-BA-2) reads [AuthService] state
/// synchronously in [build] — no network round trip blocks app start.

abstract class _$AuthNotifier extends $Notifier<AuthState> {
  AuthState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AuthState, AuthState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthState, AuthState>,
              AuthState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
