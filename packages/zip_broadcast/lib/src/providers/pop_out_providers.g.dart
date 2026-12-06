// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pop_out_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The pop-out window controller, alive for the app container.
///
/// Built from the engine's one host (NFR Design §2), so the external display
/// and the pop-out share a router, a display observer and a close channel.

@ProviderFor(popOutWindowController)
final popOutWindowControllerProvider = PopOutWindowControllerProvider._();

/// The pop-out window controller, alive for the app container.
///
/// Built from the engine's one host (NFR Design §2), so the external display
/// and the pop-out share a router, a display observer and a close channel.

final class PopOutWindowControllerProvider
    extends
        $FunctionalProvider<
          OverlayWindowController,
          OverlayWindowController,
          OverlayWindowController
        >
    with $Provider<OverlayWindowController> {
  /// The pop-out window controller, alive for the app container.
  ///
  /// Built from the engine's one host (NFR Design §2), so the external display
  /// and the pop-out share a router, a display observer and a close channel.
  PopOutWindowControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'popOutWindowControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$popOutWindowControllerHash();

  @$internal
  @override
  $ProviderElement<OverlayWindowController> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OverlayWindowController create(Ref ref) {
    return popOutWindowController(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OverlayWindowController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OverlayWindowController>(value),
    );
  }
}

String _$popOutWindowControllerHash() =>
    r'0391e8779ab4fce6af8a8f16a2c2a1c92bdd74d2';

/// The pop-out's status, replaying the current one first (the stream is a
/// broadcast, and the controller starts `Off`).

@ProviderFor(popOutStatus)
final popOutStatusProvider = PopOutStatusProvider._();

/// The pop-out's status, replaying the current one first (the stream is a
/// broadcast, and the controller starts `Off`).

final class PopOutStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExternalDisplayStatus>,
          ExternalDisplayStatus,
          Stream<ExternalDisplayStatus>
        >
    with
        $FutureModifier<ExternalDisplayStatus>,
        $StreamProvider<ExternalDisplayStatus> {
  /// The pop-out's status, replaying the current one first (the stream is a
  /// broadcast, and the controller starts `Off`).
  PopOutStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'popOutStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$popOutStatusHash();

  @$internal
  @override
  $StreamProviderElement<ExternalDisplayStatus> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<ExternalDisplayStatus> create(Ref ref) {
    return popOutStatus(ref);
  }
}

String _$popOutStatusHash() => r'2423e201a14b9009f016481f0801f4076354df06';

/// The pop-out's lifecycle events. The shell is the only listener.

@ProviderFor(popOutEvents)
final popOutEventsProvider = PopOutEventsProvider._();

/// The pop-out's lifecycle events. The shell is the only listener.

final class PopOutEventsProvider
    extends
        $FunctionalProvider<
          AsyncValue<OverlayEvent>,
          OverlayEvent,
          Stream<OverlayEvent>
        >
    with $FutureModifier<OverlayEvent>, $StreamProvider<OverlayEvent> {
  /// The pop-out's lifecycle events. The shell is the only listener.
  PopOutEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'popOutEventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$popOutEventsHash();

  @$internal
  @override
  $StreamProviderElement<OverlayEvent> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<OverlayEvent> create(Ref ref) {
    return popOutEvents(ref);
  }
}

String _$popOutEventsHash() => r'80fdcde009861c9bd486a91052ba3217726f6321';
