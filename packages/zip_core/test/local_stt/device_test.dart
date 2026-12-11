import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/device/device_profile.dart';
import 'package:zip_core/src/local_stt/device/physical_memory_probe.dart';

const _limits = HardLimits(
  platforms: {DevicePlatform.ios, DevicePlatform.macos},
  architectures: {CpuArchitecture.arm64},
  minOsByPlatform: {DevicePlatform.ios: '15.0'},
  minPhysicalMemoryBytes: 3500000000,
  storageNeededBytes: 1,
);

DeviceProfile _phone({
  DevicePlatform platform = DevicePlatform.ios,
  CpuArchitecture architecture = CpuArchitecture.arm64,
  String? osVersion = '16.3.1',
  int? memory = 4000000000,
}) => DeviceProfile(
  platform: platform,
  architecture: architecture,
  osVersion: osVersion,
  physicalMemoryBytes: memory,
);

void main() {
  test('BR2.4: every limit must pass', () {
    expect(_phone().passes(_limits), isTrue);
    expect(_phone(platform: DevicePlatform.linux).passes(_limits), isFalse);
    expect(
      _phone(architecture: CpuArchitecture.other).passes(_limits),
      isFalse,
    );
    expect(_phone(osVersion: '14.8').passes(_limits), isFalse);
    expect(_phone(memory: 3000000000).passes(_limits), isFalse);
  });

  test('BR2.4: a value that cannot be read counts as met', () {
    expect(_phone(osVersion: null, memory: null).passes(_limits), isTrue);
  });

  test('a platform without a minimum OS accepts any version', () {
    expect(
      _phone(platform: DevicePlatform.macos, osVersion: '1.0').passes(_limits),
      isTrue,
    );
  });

  test('versions compare by number, not by text', () {
    expect(compareVersions('9.0', '15.0'), isNegative);
    expect(compareVersions('15', '15.0.0'), 0);
    expect(compareVersions('15.10', '15.9'), isPositive);
  });

  test('the device class names platform and architecture', () {
    expect(_phone().deviceClass, 'ios-arm64');
    expect(
      _phone(architecture: CpuArchitecture.x64).deviceClass,
      'ios-x86_64',
    );
  });

  test('only phones have a device recogniser', () {
    for (final platform in DevicePlatform.values) {
      expect(
        _phone(platform: platform).hasDeviceRecogniser,
        platform == DevicePlatform.ios || platform == DevicePlatform.android,
      );
    }
  });

  group('PhysicalMemoryProbe', () {
    PhysicalMemoryProbe probe({
      int mebibytes = 0,
      int macBytes = 0,
      String meminfo = '',
    }) => PhysicalMemoryProbe(
      androidMebibytes: () async => mebibytes,
      iosMebibytes: () async => mebibytes,
      macosBytes: () async => macBytes,
      windowsMebibytes: () async => mebibytes,
      linuxMeminfo: () async => meminfo,
    );

    test('REL-03: converts each platform to bytes', () async {
      final subject = probe(
        mebibytes: 4096,
        macBytes: 17179869184,
        meminfo: 'MemTotal:       16303936 kB\nMemFree: 1 kB\n',
      );

      expect(await subject.read(DevicePlatform.android), 4294967296);
      expect(await subject.read(DevicePlatform.ios), 4294967296);
      expect(await subject.read(DevicePlatform.windows), 4294967296);
      expect(await subject.read(DevicePlatform.macos), 17179869184);
      expect(await subject.read(DevicePlatform.linux), 16695230464);
    });

    test('REL-02: zero, junk and failures are unreadable', () async {
      expect(await probe().read(DevicePlatform.ios), isNull);
      expect(await probe(meminfo: 'x').read(DevicePlatform.linux), isNull);
      final failing = PhysicalMemoryProbe(
        iosMebibytes: () async => throw StateError('no plugin'),
      );
      expect(await failing.read(DevicePlatform.ios), isNull);
    });
  });
}
