// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_input_config_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages [List<AudioInputConfig>] with SharedPreferences persistence.
///
/// Replaces the Unit 5 shell [AudioInputSettingsNotifier] for Zip Broadcast.
/// Key: `zip_broadcast.audioInputConfigs`. JSON-serialised list (Q9=A).

@ProviderFor(AudioInputConfigNotifier)
final audioInputConfigNotifierProvider = AudioInputConfigNotifierProvider._();

/// Manages [List<AudioInputConfig>] with SharedPreferences persistence.
///
/// Replaces the Unit 5 shell [AudioInputSettingsNotifier] for Zip Broadcast.
/// Key: `zip_broadcast.audioInputConfigs`. JSON-serialised list (Q9=A).
final class AudioInputConfigNotifierProvider
    extends
        $NotifierProvider<AudioInputConfigNotifier, List<AudioInputConfig>> {
  /// Manages [List<AudioInputConfig>] with SharedPreferences persistence.
  ///
  /// Replaces the Unit 5 shell [AudioInputSettingsNotifier] for Zip Broadcast.
  /// Key: `zip_broadcast.audioInputConfigs`. JSON-serialised list (Q9=A).
  AudioInputConfigNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioInputConfigNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioInputConfigNotifierHash();

  @$internal
  @override
  AudioInputConfigNotifier create() => AudioInputConfigNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<AudioInputConfig> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<AudioInputConfig>>(value),
    );
  }
}

String _$audioInputConfigNotifierHash() =>
    r'88ad68df48c822b460f1aa670258a7616b38b955';

/// Manages [List<AudioInputConfig>] with SharedPreferences persistence.
///
/// Replaces the Unit 5 shell [AudioInputSettingsNotifier] for Zip Broadcast.
/// Key: `zip_broadcast.audioInputConfigs`. JSON-serialised list (Q9=A).

abstract class _$AudioInputConfigNotifier
    extends $Notifier<List<AudioInputConfig>> {
  List<AudioInputConfig> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<List<AudioInputConfig>, List<AudioInputConfig>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<AudioInputConfig>, List<AudioInputConfig>>,
              List<AudioInputConfig>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
