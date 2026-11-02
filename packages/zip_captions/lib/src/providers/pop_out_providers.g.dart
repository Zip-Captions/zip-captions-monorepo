// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pop_out_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether Zip Captions can caption at all — the app's own gate, which the
/// pop-out's availability rule reuses (FD domain-entities §3.1, RQ-2 A).
///
/// This app builds its engine at startup and publishes it through
/// [sttEngineProvider]; nothing registers into the registry here either, so
/// the gate is that one value and nothing else (BR-PIP-13).

@ProviderFor(captionsEngineAvailable)
final captionsEngineAvailableProvider = CaptionsEngineAvailableProvider._();

/// Whether Zip Captions can caption at all — the app's own gate, which the
/// pop-out's availability rule reuses (FD domain-entities §3.1, RQ-2 A).
///
/// This app builds its engine at startup and publishes it through
/// [sttEngineProvider]; nothing registers into the registry here either, so
/// the gate is that one value and nothing else (BR-PIP-13).

final class CaptionsEngineAvailableProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether Zip Captions can caption at all — the app's own gate, which the
  /// pop-out's availability rule reuses (FD domain-entities §3.1, RQ-2 A).
  ///
  /// This app builds its engine at startup and publishes it through
  /// [sttEngineProvider]; nothing registers into the registry here either, so
  /// the gate is that one value and nothing else (BR-PIP-13).
  CaptionsEngineAvailableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'captionsEngineAvailableProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$captionsEngineAvailableHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return captionsEngineAvailable(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$captionsEngineAvailableHash() =>
    r'5765c73006708f7601a8cdb62da280bf82662d09';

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
    r'fd6a1ff9e1a77095e6d067c1a7bbaa779f94ad84';

/// The connected displays, per the enumerator's event contract.

@ProviderFor(displayList)
final displayListProvider = DisplayListProvider._();

/// The connected displays, per the enumerator's event contract.

final class DisplayListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DisplayInfo>>,
          List<DisplayInfo>,
          Stream<List<DisplayInfo>>
        >
    with
        $FutureModifier<List<DisplayInfo>>,
        $StreamProvider<List<DisplayInfo>> {
  /// The connected displays, per the enumerator's event contract.
  DisplayListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'displayListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$displayListHash();

  @$internal
  @override
  $StreamProviderElement<List<DisplayInfo>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<DisplayInfo>> create(Ref ref) {
    return displayList(ref);
  }
}

String _$displayListHash() => r'db4c6626dc9087cc9f851dd7d5393a8dc93811a6';

/// The pop-out's status, replaying the current one first (the stream is a
/// broadcast, and the controller starts `Off`).
///
/// The shell watches this rather than reading `controller.status` once at
/// build, so a status change — a failed display probe leaves the controller
/// `Unsupported` — reaches the chrome and its toggle (review round 3,
/// finding 3). It mirrors `zip_broadcast`'s provider of the same name.

@ProviderFor(popOutStatus)
final popOutStatusProvider = PopOutStatusProvider._();

/// The pop-out's status, replaying the current one first (the stream is a
/// broadcast, and the controller starts `Off`).
///
/// The shell watches this rather than reading `controller.status` once at
/// build, so a status change — a failed display probe leaves the controller
/// `Unsupported` — reaches the chrome and its toggle (review round 3,
/// finding 3). It mirrors `zip_broadcast`'s provider of the same name.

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
  ///
  /// The shell watches this rather than reading `controller.status` once at
  /// build, so a status change — a failed display probe leaves the controller
  /// `Unsupported` — reaches the chrome and its toggle (review round 3,
  /// finding 3). It mirrors `zip_broadcast`'s provider of the same name.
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
