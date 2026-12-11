import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';

const int _mebibyte = 1024 * 1024;

/// Reads the device's physical memory (NFR-U15-REL-02, REL-03).
///
/// The only place `device_info_plus` is imported, and one number is the only
/// thing read (SECURITY-10 record). Any failure is "unreadable".
class PhysicalMemoryProbe {
  /// Creates a [PhysicalMemoryProbe]. The readers are test seams.
  PhysicalMemoryProbe({
    Future<int> Function()? androidMebibytes,
    Future<int> Function()? iosMebibytes,
    Future<int> Function()? macosBytes,
    Future<int> Function()? windowsMebibytes,
    Future<String> Function()? linuxMeminfo,
  }) : _androidMebibytes = androidMebibytes ?? _readAndroidMebibytes,
       _iosMebibytes = iosMebibytes ?? _readIosMebibytes,
       _macosBytes =
           macosBytes ??
           (() async => (await DeviceInfoPlugin().macOsInfo).memorySize),
       _windowsMebibytes =
           windowsMebibytes ??
           (() async =>
               (await DeviceInfoPlugin().windowsInfo).systemMemoryInMegabytes),
       _linuxMeminfo =
           linuxMeminfo ?? (() => File('/proc/meminfo').readAsString());

  final Future<int> Function() _androidMebibytes;
  final Future<int> Function() _iosMebibytes;
  final Future<int> Function() _macosBytes;
  final Future<int> Function() _windowsMebibytes;
  final Future<String> Function() _linuxMeminfo;

  /// Bytes of physical memory, or `null` when it cannot be read.
  Future<int?> read(DevicePlatform platform) async {
    try {
      final bytes = switch (platform) {
        DevicePlatform.android => await _androidMebibytes() * _mebibyte,
        DevicePlatform.ios => await _iosMebibytes() * _mebibyte,
        DevicePlatform.macos => await _macosBytes(),
        DevicePlatform.windows => await _windowsMebibytes() * _mebibyte,
        DevicePlatform.linux => _fromMeminfo(await _linuxMeminfo()),
      };
      return bytes > 0 ? bytes : null;
    } on Object {
      return null;
    }
  }

  static Future<int> _readAndroidMebibytes() async =>
      (await DeviceInfoPlugin().androidInfo).physicalRamSize;

  static Future<int> _readIosMebibytes() async =>
      (await DeviceInfoPlugin().iosInfo).physicalRamSize;

  static int _fromMeminfo(String meminfo) {
    final match = RegExp(
      r'^MemTotal:\s+(\d+) kB',
      multiLine: true,
    ).firstMatch(meminfo);
    return match == null ? 0 : int.parse(match.group(1)!) * 1024;
  }
}
