// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signaling_service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the app's [SignalingService].
///
/// No app-startup override needed — the real implementation needs only
/// [supabaseClientProvider].

@ProviderFor(signalingService)
final signalingServiceProvider = SignalingServiceProvider._();

/// Provides the app's [SignalingService].
///
/// No app-startup override needed — the real implementation needs only
/// [supabaseClientProvider].

final class SignalingServiceProvider
    extends
        $FunctionalProvider<
          SignalingService,
          SignalingService,
          SignalingService
        >
    with $Provider<SignalingService> {
  /// Provides the app's [SignalingService].
  ///
  /// No app-startup override needed — the real implementation needs only
  /// [supabaseClientProvider].
  SignalingServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signalingServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signalingServiceHash();

  @$internal
  @override
  $ProviderElement<SignalingService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SignalingService create(Ref ref) {
    return signalingService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignalingService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignalingService>(value),
    );
  }
}

String _$signalingServiceHash() => r'11762a4f7a8676b80117725c0f73aae128e9ccc7';
