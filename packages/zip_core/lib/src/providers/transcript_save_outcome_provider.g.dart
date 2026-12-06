// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transcript_save_outcome_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How the session that most recently stopped turned out (Amendment 03
/// section 7, Q-2; Amendment 06, BR-U10-60).
///
/// `null` means no outcome has been recorded yet, or the writer target was
/// not active for that session. Otherwise it is one of the three
/// [TranscriptSaveResult] values: `saved`, `nothingRecognised` (zero segments,
/// so no row was ever created) or `saveFailed`.
///
/// The transcript writer target provider's stop callback writes this just
/// before the stopped state is published, which lets `RecordingScreen` show
/// the matching one-time notice when the state becomes stopped, without any
/// `RecordingState` or `RecordingStateNotifier` API change. The notifier also
/// sets `saveFailed` when its bounded Stop gives up before the finalise
/// completes (BR-U10-58).
///
/// Kept alive for the app lifetime; it carries a single enum value, no
/// transcript content.

@ProviderFor(TranscriptSaveOutcome)
final transcriptSaveOutcomeProvider = TranscriptSaveOutcomeProvider._();

/// How the session that most recently stopped turned out (Amendment 03
/// section 7, Q-2; Amendment 06, BR-U10-60).
///
/// `null` means no outcome has been recorded yet, or the writer target was
/// not active for that session. Otherwise it is one of the three
/// [TranscriptSaveResult] values: `saved`, `nothingRecognised` (zero segments,
/// so no row was ever created) or `saveFailed`.
///
/// The transcript writer target provider's stop callback writes this just
/// before the stopped state is published, which lets `RecordingScreen` show
/// the matching one-time notice when the state becomes stopped, without any
/// `RecordingState` or `RecordingStateNotifier` API change. The notifier also
/// sets `saveFailed` when its bounded Stop gives up before the finalise
/// completes (BR-U10-58).
///
/// Kept alive for the app lifetime; it carries a single enum value, no
/// transcript content.
final class TranscriptSaveOutcomeProvider
    extends $NotifierProvider<TranscriptSaveOutcome, TranscriptSaveResult?> {
  /// How the session that most recently stopped turned out (Amendment 03
  /// section 7, Q-2; Amendment 06, BR-U10-60).
  ///
  /// `null` means no outcome has been recorded yet, or the writer target was
  /// not active for that session. Otherwise it is one of the three
  /// [TranscriptSaveResult] values: `saved`, `nothingRecognised` (zero segments,
  /// so no row was ever created) or `saveFailed`.
  ///
  /// The transcript writer target provider's stop callback writes this just
  /// before the stopped state is published, which lets `RecordingScreen` show
  /// the matching one-time notice when the state becomes stopped, without any
  /// `RecordingState` or `RecordingStateNotifier` API change. The notifier also
  /// sets `saveFailed` when its bounded Stop gives up before the finalise
  /// completes (BR-U10-58).
  ///
  /// Kept alive for the app lifetime; it carries a single enum value, no
  /// transcript content.
  TranscriptSaveOutcomeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transcriptSaveOutcomeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transcriptSaveOutcomeHash();

  @$internal
  @override
  TranscriptSaveOutcome create() => TranscriptSaveOutcome();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TranscriptSaveResult? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TranscriptSaveResult?>(value),
    );
  }
}

String _$transcriptSaveOutcomeHash() =>
    r'4f96605669d62520a2e1dd3ddfa74e172888c3d1';

/// How the session that most recently stopped turned out (Amendment 03
/// section 7, Q-2; Amendment 06, BR-U10-60).
///
/// `null` means no outcome has been recorded yet, or the writer target was
/// not active for that session. Otherwise it is one of the three
/// [TranscriptSaveResult] values: `saved`, `nothingRecognised` (zero segments,
/// so no row was ever created) or `saveFailed`.
///
/// The transcript writer target provider's stop callback writes this just
/// before the stopped state is published, which lets `RecordingScreen` show
/// the matching one-time notice when the state becomes stopped, without any
/// `RecordingState` or `RecordingStateNotifier` API change. The notifier also
/// sets `saveFailed` when its bounded Stop gives up before the finalise
/// completes (BR-U10-58).
///
/// Kept alive for the app lifetime; it carries a single enum value, no
/// transcript content.

abstract class _$TranscriptSaveOutcome
    extends $Notifier<TranscriptSaveResult?> {
  TranscriptSaveResult? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TranscriptSaveResult?, TranscriptSaveResult?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TranscriptSaveResult?, TranscriptSaveResult?>,
              TranscriptSaveResult?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
