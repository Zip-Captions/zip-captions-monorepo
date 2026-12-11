import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/local_stt/silence/silence_policy.dart';
import 'package:zip_core/src/providers/base_settings_notifier.dart';

part 'silence_policy_provider.g.dart';

/// The app's default policy. Zip Broadcast overrides it with off and pause.
@Riverpod(keepAlive: true)
SilencePolicy silenceDefaults(Ref ref) => const SilencePolicy();

/// The persisted silence setting (BR8.1, BR8.5).
@Riverpod(keepAlive: true)
class SilencePolicyNotifier extends _$SilencePolicyNotifier {
  static const _enabledKey = 'silence.enabled';
  static const _minutesKey = 'silence.minutes';

  @override
  SilencePolicy build() {
    final defaults = ref.read(silenceDefaultsProvider);
    final prefs = ref.read(sharedPreferencesProvider);
    final enabled = prefs.get(_enabledKey);
    final minutes = prefs.get(_minutesKey);
    return defaults.copyWith(
      enabled: enabled is bool ? enabled : defaults.enabled,
      minutes: clampSilenceMinutes(
        minutes is int ? minutes : defaults.minutes,
      ),
    );
  }

  /// Turns the rule on or off.
  Future<void> setEnabled({required bool enabled}) async {
    state = state.copyWith(enabled: enabled);
    await ref.read(sharedPreferencesProvider).setBool(_enabledKey, enabled);
  }

  /// Sets the minutes, clamped to the accepted range.
  Future<void> setMinutes(int minutes) async {
    state = state.copyWith(minutes: clampSilenceMinutes(minutes));
    await ref
        .read(sharedPreferencesProvider)
        .setInt(_minutesKey, state.minutes);
  }
}
