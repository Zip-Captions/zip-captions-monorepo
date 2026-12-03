// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transcript_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages the transcript capture toggle.
///
/// Persists a boolean in SharedPreferences under `transcript.captureEnabled`.
/// Default: `true` (capture enabled).

@ProviderFor(TranscriptSettingsNotifier)
final transcriptSettingsNotifierProvider =
    TranscriptSettingsNotifierProvider._();

/// Manages the transcript capture toggle.
///
/// Persists a boolean in SharedPreferences under `transcript.captureEnabled`.
/// Default: `true` (capture enabled).
final class TranscriptSettingsNotifierProvider
    extends $NotifierProvider<TranscriptSettingsNotifier, bool> {
  /// Manages the transcript capture toggle.
  ///
  /// Persists a boolean in SharedPreferences under `transcript.captureEnabled`.
  /// Default: `true` (capture enabled).
  TranscriptSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transcriptSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transcriptSettingsNotifierHash();

  @$internal
  @override
  TranscriptSettingsNotifier create() => TranscriptSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$transcriptSettingsNotifierHash() =>
    r'aaa57ad6159fc3984bd8d31706e3f8317f7cfa0a';

/// Manages the transcript capture toggle.
///
/// Persists a boolean in SharedPreferences under `transcript.captureEnabled`.
/// Default: `true` (capture enabled).

abstract class _$TranscriptSettingsNotifier extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
