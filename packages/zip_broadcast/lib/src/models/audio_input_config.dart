import 'package:freezed_annotation/freezed_annotation.dart';

part 'audio_input_config.freezed.dart';
part 'audio_input_config.g.dart';

/// Composite configuration for a single audio input source in a broadcast
/// session.
///
/// Persisted to SharedPreferences as JSON under
/// `zip_broadcast.audioInputConfigs`.
@freezed
abstract class AudioInputConfig with _$AudioInputConfig {
  /// Creates an [AudioInputConfig] instance.
  const factory AudioInputConfig({
    /// Identifies this input; used as the STT sourceId.
    required String deviceId,

    /// Human-readable device name from the OS.
    required String name,

    /// Display label assigned by the user (e.g. "Presenter").
    @Default('') String label,

    /// Colour index (0–3) selecting from AudioInputVisualStyle.
    @Default(0) int colorIndex,

    /// The microphone to open; `null` is the system default (BR6.3).
    String? captureDeviceId,
  }) = _AudioInputConfig;

  /// Deserialises from a JSON map.
  factory AudioInputConfig.fromJson(Map<String, dynamic> json) =>
      _$AudioInputConfigFromJson(json);
}

/// Whether [config] may open a microphone that another input of [all] uses
/// (BR12.6). Such an input does not capture.
///
/// The system default can be any device, so it counts as shared with every
/// other input: it captures only when it is alone, or first among inputs that
/// are all on the default.
bool sharesMicrophone(AudioInputConfig config, List<AudioInputConfig> all) {
  final earlier = all.takeWhile((other) => other.deviceId != config.deviceId);
  final device = config.captureDeviceId;
  if (device != null) {
    return earlier.any((other) => other.captureDeviceId == device);
  }
  return earlier.isNotEmpty ||
      all.any((other) => other.captureDeviceId != null);
}
