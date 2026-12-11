// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recording_state_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Recording state machine (BR-01, BR-02, BR-03).
///
/// Integrates [SttSessionManager] for engine lifecycle and [WakeLockService]
/// to keep the screen on during captioning. Handles the one-attempt
/// auto-restart recovery flow (REL-U2.1) via the `reconnecting` state.
///
/// Invalid transitions are silently ignored (no exception, no error).
/// This prevents UI race conditions (e.g., user double-taps a button).
///
/// **Security (SR-01)**: No method may log, emit, or surface any text
/// content from speech recognition results. State transitions may be
/// logged at debug level; segment text may not appear in any log output.

@ProviderFor(RecordingStateNotifier)
final recordingStateNotifierProvider = RecordingStateNotifierProvider._();

/// Recording state machine (BR-01, BR-02, BR-03).
///
/// Integrates [SttSessionManager] for engine lifecycle and [WakeLockService]
/// to keep the screen on during captioning. Handles the one-attempt
/// auto-restart recovery flow (REL-U2.1) via the `reconnecting` state.
///
/// Invalid transitions are silently ignored (no exception, no error).
/// This prevents UI race conditions (e.g., user double-taps a button).
///
/// **Security (SR-01)**: No method may log, emit, or surface any text
/// content from speech recognition results. State transitions may be
/// logged at debug level; segment text may not appear in any log output.
final class RecordingStateNotifierProvider
    extends $NotifierProvider<RecordingStateNotifier, RecordingState> {
  /// Recording state machine (BR-01, BR-02, BR-03).
  ///
  /// Integrates [SttSessionManager] for engine lifecycle and [WakeLockService]
  /// to keep the screen on during captioning. Handles the one-attempt
  /// auto-restart recovery flow (REL-U2.1) via the `reconnecting` state.
  ///
  /// Invalid transitions are silently ignored (no exception, no error).
  /// This prevents UI race conditions (e.g., user double-taps a button).
  ///
  /// **Security (SR-01)**: No method may log, emit, or surface any text
  /// content from speech recognition results. State transitions may be
  /// logged at debug level; segment text may not appear in any log output.
  RecordingStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordingStateNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordingStateNotifierHash();

  @$internal
  @override
  RecordingStateNotifier create() => RecordingStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecordingState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecordingState>(value),
    );
  }
}

String _$recordingStateNotifierHash() =>
    r'a8bc7c81de19cceb544bfe54d5669054d9fd5925';

/// Recording state machine (BR-01, BR-02, BR-03).
///
/// Integrates [SttSessionManager] for engine lifecycle and [WakeLockService]
/// to keep the screen on during captioning. Handles the one-attempt
/// auto-restart recovery flow (REL-U2.1) via the `reconnecting` state.
///
/// Invalid transitions are silently ignored (no exception, no error).
/// This prevents UI race conditions (e.g., user double-taps a button).
///
/// **Security (SR-01)**: No method may log, emit, or surface any text
/// content from speech recognition results. State transitions may be
/// logged at debug level; segment text may not appear in any log output.

abstract class _$RecordingStateNotifier extends $Notifier<RecordingState> {
  RecordingState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RecordingState, RecordingState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RecordingState, RecordingState>,
              RecordingState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
