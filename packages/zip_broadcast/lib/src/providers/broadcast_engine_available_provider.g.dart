// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_engine_available_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether Zip Broadcast can start captioning right now — the app's own gate,
/// which the pop-out's availability rule reuses (FD domain-entities §3.1,
/// R-M1 resolved: RQ-2 A).
///
/// It derives from the configured audio inputs, not from
/// `SttEngineRegistry`. Nothing in this app registers into the registry: it
/// builds one engine per audio source through `broadcastEngineSourceProvider`,
/// so the registry is permanently empty here and would disable the pop-out with
/// "No speech recognition engine" on every machine. Watching the config list
/// also means the value rebuilds when the user adds or removes a source, which
/// watching the registry could not do.
///
/// Whether a model is ready is decided at start, which says why if it is not,
/// so the gate is the source list and nothing else.

@ProviderFor(broadcastEngineAvailable)
final broadcastEngineAvailableProvider = BroadcastEngineAvailableProvider._();

/// Whether Zip Broadcast can start captioning right now — the app's own gate,
/// which the pop-out's availability rule reuses (FD domain-entities §3.1,
/// R-M1 resolved: RQ-2 A).
///
/// It derives from the configured audio inputs, not from
/// `SttEngineRegistry`. Nothing in this app registers into the registry: it
/// builds one engine per audio source through `broadcastEngineSourceProvider`,
/// so the registry is permanently empty here and would disable the pop-out with
/// "No speech recognition engine" on every machine. Watching the config list
/// also means the value rebuilds when the user adds or removes a source, which
/// watching the registry could not do.
///
/// Whether a model is ready is decided at start, which says why if it is not,
/// so the gate is the source list and nothing else.

final class BroadcastEngineAvailableProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether Zip Broadcast can start captioning right now — the app's own gate,
  /// which the pop-out's availability rule reuses (FD domain-entities §3.1,
  /// R-M1 resolved: RQ-2 A).
  ///
  /// It derives from the configured audio inputs, not from
  /// `SttEngineRegistry`. Nothing in this app registers into the registry: it
  /// builds one engine per audio source through `broadcastEngineSourceProvider`,
  /// so the registry is permanently empty here and would disable the pop-out with
  /// "No speech recognition engine" on every machine. Watching the config list
  /// also means the value rebuilds when the user adds or removes a source, which
  /// watching the registry could not do.
  ///
  /// Whether a model is ready is decided at start, which says why if it is not,
  /// so the gate is the source list and nothing else.
  BroadcastEngineAvailableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'broadcastEngineAvailableProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$broadcastEngineAvailableHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return broadcastEngineAvailable(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$broadcastEngineAvailableHash() =>
    r'1356eb47bd089d68ca8950be66bee1a686025001';
