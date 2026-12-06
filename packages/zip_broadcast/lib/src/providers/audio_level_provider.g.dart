// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_level_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Per-source RMS audio level map (deviceId → 0.0–1.0).
///
/// Production: wired to [AudioDeviceService] level stream when that API is
/// available. Currently returns an empty map (placeholder).
/// Tests override with a fixed map via
/// `audioLevelProvider.overrideWithValue`.

@ProviderFor(audioLevel)
final audioLevelProvider = AudioLevelProvider._();

/// Per-source RMS audio level map (deviceId → 0.0–1.0).
///
/// Production: wired to [AudioDeviceService] level stream when that API is
/// available. Currently returns an empty map (placeholder).
/// Tests override with a fixed map via
/// `audioLevelProvider.overrideWithValue`.

final class AudioLevelProvider
    extends
        $FunctionalProvider<
          Map<String, double>,
          Map<String, double>,
          Map<String, double>
        >
    with $Provider<Map<String, double>> {
  /// Per-source RMS audio level map (deviceId → 0.0–1.0).
  ///
  /// Production: wired to [AudioDeviceService] level stream when that API is
  /// available. Currently returns an empty map (placeholder).
  /// Tests override with a fixed map via
  /// `audioLevelProvider.overrideWithValue`.
  AudioLevelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioLevelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioLevelHash();

  @$internal
  @override
  $ProviderElement<Map<String, double>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<String, double> create(Ref ref) {
    return audioLevel(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, double> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, double>>(value),
    );
  }
}

String _$audioLevelHash() => r'c990bcd3b6de25ea6807cde573564e4adc7be422';
