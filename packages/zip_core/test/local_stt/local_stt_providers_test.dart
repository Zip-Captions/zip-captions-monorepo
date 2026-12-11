import 'dart:ffi';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/session/local_stt_providers.dart';

void main() {
  test('BR2.4: the OS version is read where it is a version number', () {
    expect(
      parseOsVersion(DevicePlatform.ios, 'Version 17.2 (Build 21C52)'),
      '17.2',
    );
    expect(
      parseOsVersion(
        DevicePlatform.macos,
        'Version 15.6.1 (Build 24G90)',
      ),
      '15.6.1',
    );
    expect(
      parseOsVersion(
        DevicePlatform.windows,
        '"Windows 10 Pro" 10.0 (Build 19045)',
      ),
      '10.0',
    );
  });

  test('NFR-U15-REL-05: an Android build id or Linux kernel is unknown', () {
    // The Android app cannot be installed below the catalog's minimum.
    expect(
      parseOsVersion(DevicePlatform.android, 'TQ3A.230805.001'),
      isNull,
    );
    expect(
      parseOsVersion(DevicePlatform.linux, 'Linux 6.8.0 #1 SMP'),
      isNull,
    );
  });

  test('the processor architecture is mapped from the ABI', () {
    expect(architectureOf(Abi.androidArm64), CpuArchitecture.arm64);
    expect(architectureOf(Abi.macosArm64), CpuArchitecture.arm64);
    expect(architectureOf(Abi.macosX64), CpuArchitecture.x64);
    expect(architectureOf(Abi.androidArm), CpuArchitecture.other);
    expect(architectureOf(Abi.androidIA32), CpuArchitecture.other);
  });
}
