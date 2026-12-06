// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_device_service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the platform [AudioDeviceService].
///
/// The concrete implementation is registered at app startup via
/// provider overrides. This provider throws by default if no
/// override is supplied.

@ProviderFor(audioDeviceService)
final audioDeviceServiceProvider = AudioDeviceServiceProvider._();

/// Provides the platform [AudioDeviceService].
///
/// The concrete implementation is registered at app startup via
/// provider overrides. This provider throws by default if no
/// override is supplied.

final class AudioDeviceServiceProvider
    extends
        $FunctionalProvider<
          AudioDeviceService,
          AudioDeviceService,
          AudioDeviceService
        >
    with $Provider<AudioDeviceService> {
  /// Provides the platform [AudioDeviceService].
  ///
  /// The concrete implementation is registered at app startup via
  /// provider overrides. This provider throws by default if no
  /// override is supplied.
  AudioDeviceServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioDeviceServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioDeviceServiceHash();

  @$internal
  @override
  $ProviderElement<AudioDeviceService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AudioDeviceService create(Ref ref) {
    return audioDeviceService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioDeviceService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudioDeviceService>(value),
    );
  }
}

String _$audioDeviceServiceHash() =>
    r'9367e3bd01524a7cbc049b1c1261e745e5d95bd4';
