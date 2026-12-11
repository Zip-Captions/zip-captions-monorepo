import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:zip_core/zip_core.dart';

part 'stt_engine_factory_provider.g.dart';

/// Factory for the scripted-caption engine of [sourceId] (device ID).
///
/// Real captioning does not come through here: the app installs the
/// local-model source over `broadcastEngineSourceProvider`. A debug build run
/// with `--dart-define=ZIP_FAKE_STT=true` leaves that source out and gets
/// [FakeSttEngine]. Tests override this provider.
///
/// The returned engine is NOT managed by Riverpod's lifecycle.
/// `BroadcastRecordingNotifier` owns and disposes engines directly.
@riverpod
SttEngine sttEngineFactory(Ref ref, String sourceId) {
  if (kDebugMode && const bool.fromEnvironment('ZIP_FAKE_STT')) {
    return FakeSttEngine();
  }
  throw StateError('No engine factory is installed');
}
