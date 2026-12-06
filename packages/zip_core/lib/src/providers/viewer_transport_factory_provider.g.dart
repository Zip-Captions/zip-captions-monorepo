// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'viewer_transport_factory_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides a factory for the app's [ViewerTransport] (mirrors
/// `broadcast_transport_factory_provider.dart`).
///
/// Not `TransportSelector` directly: `TransportSelector.viewerTransport()`'s
/// declared return type is the concrete `WebRtcViewerTransport` (fixed
/// shape, Application Design), which a test fake could never substitute.
/// This provider's declared return type is the interface; the real factory
/// closure still just calls `TransportSelector().viewerTransport()` — the
/// concrete class is a [ViewerTransport], so no cast is needed, only a wider
/// declared type. Overridden in tests with a fake (NFR Requirements Q1).

@ProviderFor(viewerTransportFactory)
final viewerTransportFactoryProvider = ViewerTransportFactoryProvider._();

/// Provides a factory for the app's [ViewerTransport] (mirrors
/// `broadcast_transport_factory_provider.dart`).
///
/// Not `TransportSelector` directly: `TransportSelector.viewerTransport()`'s
/// declared return type is the concrete `WebRtcViewerTransport` (fixed
/// shape, Application Design), which a test fake could never substitute.
/// This provider's declared return type is the interface; the real factory
/// closure still just calls `TransportSelector().viewerTransport()` — the
/// concrete class is a [ViewerTransport], so no cast is needed, only a wider
/// declared type. Overridden in tests with a fake (NFR Requirements Q1).

final class ViewerTransportFactoryProvider
    extends
        $FunctionalProvider<
          ViewerTransport Function(),
          ViewerTransport Function(),
          ViewerTransport Function()
        >
    with $Provider<ViewerTransport Function()> {
  /// Provides a factory for the app's [ViewerTransport] (mirrors
  /// `broadcast_transport_factory_provider.dart`).
  ///
  /// Not `TransportSelector` directly: `TransportSelector.viewerTransport()`'s
  /// declared return type is the concrete `WebRtcViewerTransport` (fixed
  /// shape, Application Design), which a test fake could never substitute.
  /// This provider's declared return type is the interface; the real factory
  /// closure still just calls `TransportSelector().viewerTransport()` — the
  /// concrete class is a [ViewerTransport], so no cast is needed, only a wider
  /// declared type. Overridden in tests with a fake (NFR Requirements Q1).
  ViewerTransportFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'viewerTransportFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$viewerTransportFactoryHash();

  @$internal
  @override
  $ProviderElement<ViewerTransport Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ViewerTransport Function() create(Ref ref) {
    return viewerTransportFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ViewerTransport Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ViewerTransport Function()>(value),
    );
  }
}

String _$viewerTransportFactoryHash() =>
    r'513b10e324f843d7ac949233328d147150bbc18d';
