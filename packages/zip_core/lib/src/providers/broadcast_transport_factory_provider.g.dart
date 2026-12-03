// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_transport_factory_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides a factory for the app's [BroadcastTransport].
///
/// Not `transportSelectorProvider` returning [TransportSelector] directly:
/// `TransportSelector.broadcastTransport()`'s declared return type is the
/// concrete `WebRtcBroadcastTransport` (fixed shape, Application Design,
/// Unit 5), not the [BroadcastTransport] interface — overriding a provider
/// typed to that concrete class could never substitute a fake in
/// `BroadcastSessionNotifier`'s own tests (NFR Requirements Q1). This
/// provider's declared return type is the interface; the real factory
/// closure still just calls `TransportSelector().broadcastTransport()` —
/// a `WebRtcBroadcastTransport` is a `BroadcastTransport`, so no cast is
/// needed, only a wider declared type.

@ProviderFor(broadcastTransportFactory)
final broadcastTransportFactoryProvider = BroadcastTransportFactoryProvider._();

/// Provides a factory for the app's [BroadcastTransport].
///
/// Not `transportSelectorProvider` returning [TransportSelector] directly:
/// `TransportSelector.broadcastTransport()`'s declared return type is the
/// concrete `WebRtcBroadcastTransport` (fixed shape, Application Design,
/// Unit 5), not the [BroadcastTransport] interface — overriding a provider
/// typed to that concrete class could never substitute a fake in
/// `BroadcastSessionNotifier`'s own tests (NFR Requirements Q1). This
/// provider's declared return type is the interface; the real factory
/// closure still just calls `TransportSelector().broadcastTransport()` —
/// a `WebRtcBroadcastTransport` is a `BroadcastTransport`, so no cast is
/// needed, only a wider declared type.

final class BroadcastTransportFactoryProvider
    extends
        $FunctionalProvider<
          BroadcastTransport Function(),
          BroadcastTransport Function(),
          BroadcastTransport Function()
        >
    with $Provider<BroadcastTransport Function()> {
  /// Provides a factory for the app's [BroadcastTransport].
  ///
  /// Not `transportSelectorProvider` returning [TransportSelector] directly:
  /// `TransportSelector.broadcastTransport()`'s declared return type is the
  /// concrete `WebRtcBroadcastTransport` (fixed shape, Application Design,
  /// Unit 5), not the [BroadcastTransport] interface — overriding a provider
  /// typed to that concrete class could never substitute a fake in
  /// `BroadcastSessionNotifier`'s own tests (NFR Requirements Q1). This
  /// provider's declared return type is the interface; the real factory
  /// closure still just calls `TransportSelector().broadcastTransport()` —
  /// a `WebRtcBroadcastTransport` is a `BroadcastTransport`, so no cast is
  /// needed, only a wider declared type.
  BroadcastTransportFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'broadcastTransportFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$broadcastTransportFactoryHash();

  @$internal
  @override
  $ProviderElement<BroadcastTransport Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BroadcastTransport Function() create(Ref ref) {
    return broadcastTransportFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BroadcastTransport Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BroadcastTransport Function()>(
        value,
      ),
    );
  }
}

String _$broadcastTransportFactoryHash() =>
    r'1b40c7d04420e171e8c4ae3f5a360f701be3495d';
