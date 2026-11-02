// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_input_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages the list of audio input configurations for Zip Broadcast.
///
/// Persists a list of preferred [AudioDevice] entries in SharedPreferences.
/// Default: a single system-default microphone entry.
///
/// Shell implementation — multi-engine wiring is deferred to Unit 6.

@ProviderFor(AudioInputSettingsNotifier)
final audioInputSettingsNotifierProvider =
    AudioInputSettingsNotifierProvider._();

/// Manages the list of audio input configurations for Zip Broadcast.
///
/// Persists a list of preferred [AudioDevice] entries in SharedPreferences.
/// Default: a single system-default microphone entry.
///
/// Shell implementation — multi-engine wiring is deferred to Unit 6.
final class AudioInputSettingsNotifierProvider
    extends $NotifierProvider<AudioInputSettingsNotifier, List<AudioDevice>> {
  /// Manages the list of audio input configurations for Zip Broadcast.
  ///
  /// Persists a list of preferred [AudioDevice] entries in SharedPreferences.
  /// Default: a single system-default microphone entry.
  ///
  /// Shell implementation — multi-engine wiring is deferred to Unit 6.
  AudioInputSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioInputSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioInputSettingsNotifierHash();

  @$internal
  @override
  AudioInputSettingsNotifier create() => AudioInputSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<AudioDevice> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<AudioDevice>>(value),
    );
  }
}

String _$audioInputSettingsNotifierHash() =>
    r'0f1e49153636f9ba2112f85bb57c5a107b7d65f6';

/// Manages the list of audio input configurations for Zip Broadcast.
///
/// Persists a list of preferred [AudioDevice] entries in SharedPreferences.
/// Default: a single system-default microphone entry.
///
/// Shell implementation — multi-engine wiring is deferred to Unit 6.

abstract class _$AudioInputSettingsNotifier
    extends $Notifier<List<AudioDevice>> {
  List<AudioDevice> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<AudioDevice>, List<AudioDevice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<AudioDevice>, List<AudioDevice>>,
              List<AudioDevice>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
