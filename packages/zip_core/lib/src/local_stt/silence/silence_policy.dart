import 'package:freezed_annotation/freezed_annotation.dart';

part 'silence_policy.freezed.dart';

/// What an app does after silence. Fixed by the app, not a user setting.
enum SilenceAction {
  /// End the session.
  stop,

  /// Pause until resumed by hand.
  pause,
}

/// Fewest minutes of silence the setting accepts.
const int minSilenceMinutes = 1;

/// Most minutes of silence the setting accepts.
const int maxSilenceMinutes = 60;

/// Brings [minutes] into the accepted range (BR8.1).
int clampSilenceMinutes(int minutes) =>
    minutes.clamp(minSilenceMinutes, maxSilenceMinutes);

/// The one silence setting of both apps (BR8.1).
@freezed
abstract class SilencePolicy with _$SilencePolicy {
  /// Creates a [SilencePolicy]. The defaults are Zip Captions'.
  const factory SilencePolicy({
    @Default(true) bool enabled,
    @Default(5) int minutes,
    @Default(SilenceAction.stop) SilenceAction action,
  }) = _SilencePolicy;

  const SilencePolicy._();

  /// The silence after which [action] applies, or `null` when off.
  Duration? get timeout => enabled ? Duration(minutes: minutes) : null;
}
