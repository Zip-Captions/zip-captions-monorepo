// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overlay_window_host_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The engine's one [OverlayWindowHost] (NFR Design §2).
///
/// Keep-alive so both window controllers share one router, one display
/// observer and one close channel for the container's lifetime; the host is
/// disposed with the container.
///
/// The host is built on a named logger so its router, enumerator and
/// controllers log beneath it, and a debug build prints that subtree to the
/// console (R6-5). A release build adds no route.

@ProviderFor(overlayWindowHost)
final overlayWindowHostProvider = OverlayWindowHostProvider._();

/// The engine's one [OverlayWindowHost] (NFR Design §2).
///
/// Keep-alive so both window controllers share one router, one display
/// observer and one close channel for the container's lifetime; the host is
/// disposed with the container.
///
/// The host is built on a named logger so its router, enumerator and
/// controllers log beneath it, and a debug build prints that subtree to the
/// console (R6-5). A release build adds no route.

final class OverlayWindowHostProvider
    extends
        $FunctionalProvider<
          OverlayWindowHost,
          OverlayWindowHost,
          OverlayWindowHost
        >
    with $Provider<OverlayWindowHost> {
  /// The engine's one [OverlayWindowHost] (NFR Design §2).
  ///
  /// Keep-alive so both window controllers share one router, one display
  /// observer and one close channel for the container's lifetime; the host is
  /// disposed with the container.
  ///
  /// The host is built on a named logger so its router, enumerator and
  /// controllers log beneath it, and a debug build prints that subtree to the
  /// console (R6-5). A release build adds no route.
  OverlayWindowHostProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'overlayWindowHostProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$overlayWindowHostHash();

  @$internal
  @override
  $ProviderElement<OverlayWindowHost> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OverlayWindowHost create(Ref ref) {
    return overlayWindowHost(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OverlayWindowHost value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OverlayWindowHost>(value),
    );
  }
}

String _$overlayWindowHostHash() => r'8e40b5802dc141a640de8a4289f52f6d9c191c5f';
