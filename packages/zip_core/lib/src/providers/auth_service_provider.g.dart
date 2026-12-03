// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the app's [AuthService].
///
/// The concrete implementation (a `SupabaseAuthService` configured with the
/// app's own `AuthProviderConfig`) is registered at app startup via provider
/// overrides, matching `supabaseClientProvider`'s pattern. This provider
/// throws by default if no override is supplied.

@ProviderFor(authService)
final authServiceProvider = AuthServiceProvider._();

/// Provides the app's [AuthService].
///
/// The concrete implementation (a `SupabaseAuthService` configured with the
/// app's own `AuthProviderConfig`) is registered at app startup via provider
/// overrides, matching `supabaseClientProvider`'s pattern. This provider
/// throws by default if no override is supplied.

final class AuthServiceProvider
    extends $FunctionalProvider<AuthService, AuthService, AuthService>
    with $Provider<AuthService> {
  /// Provides the app's [AuthService].
  ///
  /// The concrete implementation (a `SupabaseAuthService` configured with the
  /// app's own `AuthProviderConfig`) is registered at app startup via provider
  /// overrides, matching `supabaseClientProvider`'s pattern. This provider
  /// throws by default if no override is supplied.
  AuthServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authServiceHash();

  @$internal
  @override
  $ProviderElement<AuthService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthService create(Ref ref) {
    return authService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthService>(value),
    );
  }
}

String _$authServiceHash() => r'5b73b037f81c931a3db19beaef7cb38cdc64995f';
