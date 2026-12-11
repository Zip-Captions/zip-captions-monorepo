import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';

part 'device_profile.freezed.dart';

/// What the app knows about the device it runs on. Never sent anywhere.
@freezed
abstract class DeviceProfile with _$DeviceProfile {
  /// Creates a [DeviceProfile]. A `null` value could not be read.
  const factory DeviceProfile({
    required DevicePlatform platform,
    required CpuArchitecture architecture,
    String? osVersion,
    int? physicalMemoryBytes,
  }) = _DeviceProfile;

  const DeviceProfile._();

  /// Phones have the platform's recogniser to fall back to (C2).
  bool get hasDeviceRecogniser =>
      platform == DevicePlatform.ios || platform == DevicePlatform.android;

  /// Platform plus architecture, as measurements name it (BR2.6).
  String get deviceClass => '${platform.name}-${architecture.wireName}';

  /// Whether a model with [limits] may be offered here (BR2.4). A value that
  /// cannot be read counts as met.
  bool passes(HardLimits limits) {
    if (!limits.platforms.contains(platform)) return false;
    if (!limits.architectures.contains(architecture)) return false;
    final minOs = limits.minOsByPlatform[platform];
    final os = osVersion;
    if (minOs != null && os != null && compareVersions(os, minOs) < 0) {
      return false;
    }
    final memory = physicalMemoryBytes;
    return memory == null || memory >= limits.minPhysicalMemoryBytes;
  }
}

/// Compares dotted version numbers part by part; a missing part is zero.
int compareVersions(String a, String b) {
  List<int> parts(String version) => [
    for (final part in version.split('.')) int.tryParse(part) ?? 0,
  ];
  final left = parts(a);
  final right = parts(b);
  for (var i = 0; i < left.length || i < right.length; i++) {
    final x = i < left.length ? left[i] : 0;
    final y = i < right.length ? right[i] : 0;
    if (x != y) return x.compareTo(y);
  }
  return 0;
}
