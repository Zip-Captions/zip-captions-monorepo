// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'turn_credential_service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the app's [TurnCredentialService].
///
/// No app-startup override needed — the real implementation needs only
/// [supabaseClientProvider].

@ProviderFor(turnCredentialService)
final turnCredentialServiceProvider = TurnCredentialServiceProvider._();

/// Provides the app's [TurnCredentialService].
///
/// No app-startup override needed — the real implementation needs only
/// [supabaseClientProvider].

final class TurnCredentialServiceProvider
    extends
        $FunctionalProvider<
          TurnCredentialService,
          TurnCredentialService,
          TurnCredentialService
        >
    with $Provider<TurnCredentialService> {
  /// Provides the app's [TurnCredentialService].
  ///
  /// No app-startup override needed — the real implementation needs only
  /// [supabaseClientProvider].
  TurnCredentialServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'turnCredentialServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$turnCredentialServiceHash();

  @$internal
  @override
  $ProviderElement<TurnCredentialService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TurnCredentialService create(Ref ref) {
    return turnCredentialService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TurnCredentialService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TurnCredentialService>(value),
    );
  }
}

String _$turnCredentialServiceHash() =>
    r'd13cd474731efd123e284713fff2753cda077b77';
