// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_recording_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Multi-engine recording state machine for Zip Broadcast (Q1=A, FD B2).
///
/// Starts one [SttEngine] per configured [AudioInputConfig]. Tags each
/// [SttResult] with the config's [AudioInputConfig.deviceId] before
/// publishing to [CaptionBus] (sourceId tagging).
///
/// Partial failure: if some engines fail to initialise, recording continues
/// with the engines that succeeded (REL-U6.1, P1–P3). If all fail, transitions
/// to [BroadcastIdleState] with a non-null [BroadcastIdleState.lastError].

@ProviderFor(BroadcastRecordingNotifier)
final broadcastRecordingNotifierProvider =
    BroadcastRecordingNotifierProvider._();

/// Multi-engine recording state machine for Zip Broadcast (Q1=A, FD B2).
///
/// Starts one [SttEngine] per configured [AudioInputConfig]. Tags each
/// [SttResult] with the config's [AudioInputConfig.deviceId] before
/// publishing to [CaptionBus] (sourceId tagging).
///
/// Partial failure: if some engines fail to initialise, recording continues
/// with the engines that succeeded (REL-U6.1, P1–P3). If all fail, transitions
/// to [BroadcastIdleState] with a non-null [BroadcastIdleState.lastError].
final class BroadcastRecordingNotifierProvider
    extends
        $NotifierProvider<BroadcastRecordingNotifier, BroadcastSessionState> {
  /// Multi-engine recording state machine for Zip Broadcast (Q1=A, FD B2).
  ///
  /// Starts one [SttEngine] per configured [AudioInputConfig]. Tags each
  /// [SttResult] with the config's [AudioInputConfig.deviceId] before
  /// publishing to [CaptionBus] (sourceId tagging).
  ///
  /// Partial failure: if some engines fail to initialise, recording continues
  /// with the engines that succeeded (REL-U6.1, P1–P3). If all fail, transitions
  /// to [BroadcastIdleState] with a non-null [BroadcastIdleState.lastError].
  BroadcastRecordingNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'broadcastRecordingNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$broadcastRecordingNotifierHash();

  @$internal
  @override
  BroadcastRecordingNotifier create() => BroadcastRecordingNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BroadcastSessionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BroadcastSessionState>(value),
    );
  }
}

String _$broadcastRecordingNotifierHash() =>
    r'd3dff45a269556fb9585f663f66fc4673089b58a';

/// Multi-engine recording state machine for Zip Broadcast (Q1=A, FD B2).
///
/// Starts one [SttEngine] per configured [AudioInputConfig]. Tags each
/// [SttResult] with the config's [AudioInputConfig.deviceId] before
/// publishing to [CaptionBus] (sourceId tagging).
///
/// Partial failure: if some engines fail to initialise, recording continues
/// with the engines that succeeded (REL-U6.1, P1–P3). If all fail, transitions
/// to [BroadcastIdleState] with a non-null [BroadcastIdleState.lastError].

abstract class _$BroadcastRecordingNotifier
    extends $Notifier<BroadcastSessionState> {
  BroadcastSessionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BroadcastSessionState, BroadcastSessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BroadcastSessionState, BroadcastSessionState>,
              BroadcastSessionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
