// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_recording_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Multi-engine recording state machine for Zip Broadcast (Q1=A, FD B2).
///
/// Starts one [SttEngine] per configured [AudioInputConfig], all on one
/// loaded recogniser (BR12.1). Tags each [SttResult] with the config's
/// [AudioInputConfig.deviceId] before publishing to [CaptionBus].
///
/// Each input follows [nextInputState]. An input with an error stops and the
/// others keep captioning; with every input in error the session pauses
/// (BR12.2, BR12.3). If all fail at the start the session stays idle with a
/// non-null [BroadcastIdleState.lastError] (BR12.4).

@ProviderFor(BroadcastRecordingNotifier)
final broadcastRecordingNotifierProvider =
    BroadcastRecordingNotifierProvider._();

/// Multi-engine recording state machine for Zip Broadcast (Q1=A, FD B2).
///
/// Starts one [SttEngine] per configured [AudioInputConfig], all on one
/// loaded recogniser (BR12.1). Tags each [SttResult] with the config's
/// [AudioInputConfig.deviceId] before publishing to [CaptionBus].
///
/// Each input follows [nextInputState]. An input with an error stops and the
/// others keep captioning; with every input in error the session pauses
/// (BR12.2, BR12.3). If all fail at the start the session stays idle with a
/// non-null [BroadcastIdleState.lastError] (BR12.4).
final class BroadcastRecordingNotifierProvider
    extends
        $NotifierProvider<BroadcastRecordingNotifier, BroadcastSessionState> {
  /// Multi-engine recording state machine for Zip Broadcast (Q1=A, FD B2).
  ///
  /// Starts one [SttEngine] per configured [AudioInputConfig], all on one
  /// loaded recogniser (BR12.1). Tags each [SttResult] with the config's
  /// [AudioInputConfig.deviceId] before publishing to [CaptionBus].
  ///
  /// Each input follows [nextInputState]. An input with an error stops and the
  /// others keep captioning; with every input in error the session pauses
  /// (BR12.2, BR12.3). If all fail at the start the session stays idle with a
  /// non-null [BroadcastIdleState.lastError] (BR12.4).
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
    r'145d72d0427de43b89614ddad5f3f2d49a3e31c0';

/// Multi-engine recording state machine for Zip Broadcast (Q1=A, FD B2).
///
/// Starts one [SttEngine] per configured [AudioInputConfig], all on one
/// loaded recogniser (BR12.1). Tags each [SttResult] with the config's
/// [AudioInputConfig.deviceId] before publishing to [CaptionBus].
///
/// Each input follows [nextInputState]. An input with an error stops and the
/// others keep captioning; with every input in error the session pauses
/// (BR12.2, BR12.3). If all fail at the start the session stays idle with a
/// non-null [BroadcastIdleState.lastError] (BR12.4).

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
