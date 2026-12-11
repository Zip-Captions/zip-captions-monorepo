import 'dart:io';

import 'package:flutter/services.dart';
import 'package:zip_core/src/local_stt/local_stt_log.dart';

const _channel = MethodChannel('app.zipcaptions/backup');

/// Leaves [directory] out of the device's backups (BR4.8).
///
/// iOS and macOS mark it through the app's runner. Android names it in the
/// app's backup rules, and the other platforms have no device backup to ask.
/// A refusal is logged and the install goes on: the model still works, and can
/// be downloaded again.
Future<void> excludeFromBackup(Directory directory, {bool? isApple}) async {
  if (!(isApple ?? (Platform.isIOS || Platform.isMacOS))) return;
  try {
    await _channel.invokeMethod<void>('excludeFromBackup', directory.path);
  } on Object {
    localSttLog(LocalSttEvent.backupExclusionFailed);
  }
}
