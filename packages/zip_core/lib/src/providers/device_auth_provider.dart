import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zip_core/src/providers/transcript_providers.dart';
import 'package:zip_core/src/services/device_auth/device_auth_status.dart';

/// True when the device has any authentication configured (PIN, pattern,
/// password or biometrics). On Windows this means Windows Hello.
///
/// False on web, on Linux and when the check fails: transcripts must not be
/// stored on a device that cannot be shown to protect them.
final deviceSecuredProvider = FutureProvider<bool>(
  (_) => hasConfiguredDeviceAuthentication(),
);

/// Whether transcripts are saved: Save Transcripts is on and the device is
/// secured. False while the device check is still running.
final transcriptSavingActiveProvider = Provider<bool>((ref) {
  final captureEnabled = ref.watch(
    transcriptSettingsNotifierProvider.select((s) => s.captureEnabled),
  );
  final secured = ref.watch(deviceSecuredProvider);
  return captureEnabled && !secured.isLoading && (secured.value ?? false);
});
