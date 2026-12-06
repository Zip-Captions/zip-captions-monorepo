// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overlay_window_controller_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The one external display window controller, alive for the app container.
///
/// Built from the engine's one host (NFR Design §2), exactly like the pop-out,
/// so the router is the only writer of `desktop_multi_window`'s single
/// method-handler slot and both controllers share one display observer and one
/// close channel (review round 5, finding 1).
///
/// Keeping the controller alive is what keeps its window, timer and display
/// observer alive: it is a resource, not a per-watch value.

@ProviderFor(overlayWindowController)
final overlayWindowControllerProvider = OverlayWindowControllerProvider._();

/// The one external display window controller, alive for the app container.
///
/// Built from the engine's one host (NFR Design §2), exactly like the pop-out,
/// so the router is the only writer of `desktop_multi_window`'s single
/// method-handler slot and both controllers share one display observer and one
/// close channel (review round 5, finding 1).
///
/// Keeping the controller alive is what keeps its window, timer and display
/// observer alive: it is a resource, not a per-watch value.

final class OverlayWindowControllerProvider
    extends
        $FunctionalProvider<
          OverlayWindowController,
          OverlayWindowController,
          OverlayWindowController
        >
    with $Provider<OverlayWindowController> {
  /// The one external display window controller, alive for the app container.
  ///
  /// Built from the engine's one host (NFR Design §2), exactly like the pop-out,
  /// so the router is the only writer of `desktop_multi_window`'s single
  /// method-handler slot and both controllers share one display observer and one
  /// close channel (review round 5, finding 1).
  ///
  /// Keeping the controller alive is what keeps its window, timer and display
  /// observer alive: it is a resource, not a per-watch value.
  OverlayWindowControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'overlayWindowControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$overlayWindowControllerHash();

  @$internal
  @override
  $ProviderElement<OverlayWindowController> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OverlayWindowController create(Ref ref) {
    return overlayWindowController(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OverlayWindowController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OverlayWindowController>(value),
    );
  }
}

String _$overlayWindowControllerHash() =>
    r'47b6af6efa155fe8987790e9f7e82702d6520e08';

/// The state the external display controls render.
///
/// Replays the current status first: [OverlayWindowController.statusChanges]
/// is a broadcast stream, so a plain subscription would stay in
/// `AsyncLoading` on a capable machine (the controller starts `Off` and emits
/// nothing until a transition), and the controls would never render.

@ProviderFor(externalDisplayStatus)
final externalDisplayStatusProvider = ExternalDisplayStatusProvider._();

/// The state the external display controls render.
///
/// Replays the current status first: [OverlayWindowController.statusChanges]
/// is a broadcast stream, so a plain subscription would stay in
/// `AsyncLoading` on a capable machine (the controller starts `Off` and emits
/// nothing until a transition), and the controls would never render.

final class ExternalDisplayStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExternalDisplayStatus>,
          ExternalDisplayStatus,
          Stream<ExternalDisplayStatus>
        >
    with
        $FutureModifier<ExternalDisplayStatus>,
        $StreamProvider<ExternalDisplayStatus> {
  /// The state the external display controls render.
  ///
  /// Replays the current status first: [OverlayWindowController.statusChanges]
  /// is a broadcast stream, so a plain subscription would stay in
  /// `AsyncLoading` on a capable machine (the controller starts `Off` and emits
  /// nothing until a transition), and the controls would never render.
  ExternalDisplayStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'externalDisplayStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$externalDisplayStatusHash();

  @$internal
  @override
  $StreamProviderElement<ExternalDisplayStatus> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<ExternalDisplayStatus> create(Ref ref) {
    return externalDisplayStatus(ref);
  }
}

String _$externalDisplayStatusHash() =>
    r'586d0ce072209f2b6b6aedc78d09f3928e53098c';

/// The connected displays, per the enumerator's event contract.
///
/// Reads the host's shared list rather than the controller's lease: the host
/// owns the one observer now, and the controls want the engine's list.

@ProviderFor(displayList)
final displayListProvider = DisplayListProvider._();

/// The connected displays, per the enumerator's event contract.
///
/// Reads the host's shared list rather than the controller's lease: the host
/// owns the one observer now, and the controls want the engine's list.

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
  ///
  /// Reads the host's shared list rather than the controller's lease: the host
  /// owns the one observer now, and the controls want the engine's list.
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

String _$displayListHash() => r'0c10ad315c3322914ddd0b3b32411d5424c31813';
