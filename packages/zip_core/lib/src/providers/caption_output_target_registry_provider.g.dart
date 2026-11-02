// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'caption_output_target_registry_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Singleton [CaptionOutputTargetRegistry] for the app lifetime.
///
/// Depends on [captionBusProvider] for the bus reference.

@ProviderFor(captionOutputTargetRegistry)
final captionOutputTargetRegistryProvider =
    CaptionOutputTargetRegistryProvider._();

/// Singleton [CaptionOutputTargetRegistry] for the app lifetime.
///
/// Depends on [captionBusProvider] for the bus reference.

final class CaptionOutputTargetRegistryProvider
    extends
        $FunctionalProvider<
          CaptionOutputTargetRegistry,
          CaptionOutputTargetRegistry,
          CaptionOutputTargetRegistry
        >
    with $Provider<CaptionOutputTargetRegistry> {
  /// Singleton [CaptionOutputTargetRegistry] for the app lifetime.
  ///
  /// Depends on [captionBusProvider] for the bus reference.
  CaptionOutputTargetRegistryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'captionOutputTargetRegistryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$captionOutputTargetRegistryHash();

  @$internal
  @override
  $ProviderElement<CaptionOutputTargetRegistry> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CaptionOutputTargetRegistry create(Ref ref) {
    return captionOutputTargetRegistry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CaptionOutputTargetRegistry value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CaptionOutputTargetRegistry>(value),
    );
  }
}

String _$captionOutputTargetRegistryHash() =>
    r'd15d3d9a8394ac264ed2065956490b85a4df3297';
