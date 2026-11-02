// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Returns true if the device has any authentication configured
/// (PIN, pattern, password, or biometrics).
///
/// Transcript saving is blocked when this returns false — a device with no
/// lock screen cannot protect locally stored transcript data.
///
/// Always returns false on web and Linux (unsupported platforms).

@ProviderFor(deviceSecured)
final deviceSecuredProvider = DeviceSecuredProvider._();

/// Returns true if the device has any authentication configured
/// (PIN, pattern, password, or biometrics).
///
/// Transcript saving is blocked when this returns false — a device with no
/// lock screen cannot protect locally stored transcript data.
///
/// Always returns false on web and Linux (unsupported platforms).

final class DeviceSecuredProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Returns true if the device has any authentication configured
  /// (PIN, pattern, password, or biometrics).
  ///
  /// Transcript saving is blocked when this returns false — a device with no
  /// lock screen cannot protect locally stored transcript data.
  ///
  /// Always returns false on web and Linux (unsupported platforms).
  DeviceSecuredProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceSecuredProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceSecuredHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return deviceSecured(ref);
  }
}

String _$deviceSecuredHash() => r'786dc6293ef696f50dba3896940a6ac147124469';
