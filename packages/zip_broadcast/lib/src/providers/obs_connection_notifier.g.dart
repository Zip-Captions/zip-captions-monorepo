// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'obs_connection_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Singleton [ObsWebSocketTarget] for this app session.
///
/// Re-created only when connection credentials (host, port, password) change.
/// [ObsSettings.connectionVerified] changes are intentionally ignored here to
/// avoid dropping an active connection when the user runs a test in Settings.

@ProviderFor(obsWebSocketTarget)
final obsWebSocketTargetProvider = ObsWebSocketTargetProvider._();

/// Singleton [ObsWebSocketTarget] for this app session.
///
/// Re-created only when connection credentials (host, port, password) change.
/// [ObsSettings.connectionVerified] changes are intentionally ignored here to
/// avoid dropping an active connection when the user runs a test in Settings.

final class ObsWebSocketTargetProvider
    extends
        $FunctionalProvider<
          ObsWebSocketTarget,
          ObsWebSocketTarget,
          ObsWebSocketTarget
        >
    with $Provider<ObsWebSocketTarget> {
  /// Singleton [ObsWebSocketTarget] for this app session.
  ///
  /// Re-created only when connection credentials (host, port, password) change.
  /// [ObsSettings.connectionVerified] changes are intentionally ignored here to
  /// avoid dropping an active connection when the user runs a test in Settings.
  ObsWebSocketTargetProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'obsWebSocketTargetProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$obsWebSocketTargetHash();

  @$internal
  @override
  $ProviderElement<ObsWebSocketTarget> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ObsWebSocketTarget create(Ref ref) {
    return obsWebSocketTarget(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ObsWebSocketTarget value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ObsWebSocketTarget>(value),
    );
  }
}

String _$obsWebSocketTargetHash() =>
    r'4bdaa1eb428b485d671845e9afac77e6a03e7ec8';

/// Manages the live OBS WebSocket connection and exposes [ObsConnectionStatus].
///
/// Self-manages connection based on `OutputTargetSettingsNotifier.obsEnabled`
/// (FD H2). Forwards final captions from [CaptionBus] to OBS when connected.

@ProviderFor(ObsConnectionNotifier)
final obsConnectionNotifierProvider = ObsConnectionNotifierProvider._();

/// Manages the live OBS WebSocket connection and exposes [ObsConnectionStatus].
///
/// Self-manages connection based on `OutputTargetSettingsNotifier.obsEnabled`
/// (FD H2). Forwards final captions from [CaptionBus] to OBS when connected.
final class ObsConnectionNotifierProvider
    extends $NotifierProvider<ObsConnectionNotifier, ObsConnectionStatus> {
  /// Manages the live OBS WebSocket connection and exposes [ObsConnectionStatus].
  ///
  /// Self-manages connection based on `OutputTargetSettingsNotifier.obsEnabled`
  /// (FD H2). Forwards final captions from [CaptionBus] to OBS when connected.
  ObsConnectionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'obsConnectionNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$obsConnectionNotifierHash();

  @$internal
  @override
  ObsConnectionNotifier create() => ObsConnectionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ObsConnectionStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ObsConnectionStatus>(value),
    );
  }
}

String _$obsConnectionNotifierHash() =>
    r'd6ea4b95e21a68258a0fe72322da0fd2fd86354b';

/// Manages the live OBS WebSocket connection and exposes [ObsConnectionStatus].
///
/// Self-manages connection based on `OutputTargetSettingsNotifier.obsEnabled`
/// (FD H2). Forwards final captions from [CaptionBus] to OBS when connected.

abstract class _$ObsConnectionNotifier extends $Notifier<ObsConnectionStatus> {
  ObsConnectionStatus build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ObsConnectionStatus, ObsConnectionStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ObsConnectionStatus, ObsConnectionStatus>,
              ObsConnectionStatus,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
