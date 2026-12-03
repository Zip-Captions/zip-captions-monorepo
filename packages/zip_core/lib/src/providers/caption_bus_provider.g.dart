// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'caption_bus_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Singleton [CaptionBus] instance for the app lifetime.
///
/// All caption events flow through this bus.

@ProviderFor(captionBus)
final captionBusProvider = CaptionBusProvider._();

/// Singleton [CaptionBus] instance for the app lifetime.
///
/// All caption events flow through this bus.

final class CaptionBusProvider
    extends $FunctionalProvider<CaptionBus, CaptionBus, CaptionBus>
    with $Provider<CaptionBus> {
  /// Singleton [CaptionBus] instance for the app lifetime.
  ///
  /// All caption events flow through this bus.
  CaptionBusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'captionBusProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$captionBusHash();

  @$internal
  @override
  $ProviderElement<CaptionBus> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CaptionBus create(Ref ref) {
    return captionBus(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CaptionBus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CaptionBus>(value),
    );
  }
}

String _$captionBusHash() => r'21bb31e518bb61027c8dd02159a87bdfc9e39eb8';
