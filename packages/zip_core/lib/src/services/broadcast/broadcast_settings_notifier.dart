import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/models/broadcast_settings.dart';
import 'package:zip_core/src/providers/base_settings_notifier.dart';

part 'broadcast_settings_notifier.g.dart';

const _sessionNameKey = 'broadcast.sessionName';
const _autoStartCaptioningKey = 'broadcast.autoStartCaptioning';

/// Loads and persists [BroadcastSettings] (Phase 1 settings pattern — load
/// on build, persist on update). Read by `BroadcastSetupScreen`
/// (two-way bound form) and `BroadcastSessionNotifier` (`goLive()` reads
/// the current settings; it never writes them).
@Riverpod(keepAlive: true)
class BroadcastSettingsNotifier extends _$BroadcastSettingsNotifier {
  @override
  BroadcastSettings build() {
    // Preferences are already loaded, so the stored values are returned
    // directly. Assigning `state` from inside `build` would be overwritten
    // by its return value.
    final prefs = ref.read(sharedPreferencesProvider);
    const defaults = BroadcastSettings();
    return BroadcastSettings(
      sessionName: prefs.getString(_sessionNameKey) ?? defaults.sessionName,
      autoStartCaptioning:
          prefs.getBool(_autoStartCaptioningKey) ??
          defaults.autoStartCaptioning,
    );
  }

  /// Updates and persists [sessionName].
  Future<void> updateSessionName(String sessionName) async {
    state = state.copyWith(sessionName: sessionName);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_sessionNameKey, sessionName);
  }

  /// Updates and persists [autoStartCaptioning].
  Future<void> setAutoStartCaptioning({
    required bool autoStartCaptioning,
  }) async {
    state = state.copyWith(autoStartCaptioning: autoStartCaptioning);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(_autoStartCaptioningKey, autoStartCaptioning);
  }
}
