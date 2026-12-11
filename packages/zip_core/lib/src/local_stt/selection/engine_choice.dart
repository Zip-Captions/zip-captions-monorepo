import 'package:freezed_annotation/freezed_annotation.dart';

part 'engine_choice.freezed.dart';

/// The user's engine setting (BR1.1).
@freezed
sealed class EngineChoice with _$EngineChoice {
  /// The app picks.
  const factory EngineChoice.automatic() = AutomaticEngine;

  /// The platform's recogniser; phones only.
  const factory EngineChoice.device() = DeviceEngine;

  /// One local model.
  const factory EngineChoice.local(String modelId) = LocalEngine;

  const EngineChoice._();

  /// The stored form.
  String get stored => switch (this) {
    AutomaticEngine() => 'automatic',
    DeviceEngine() => 'device',
    LocalEngine(:final modelId) => 'local:$modelId',
  };
}

/// Reads a stored choice; anything unknown is automatic.
EngineChoice engineChoiceFromStored(Object? value) {
  if (value == 'device') return const EngineChoice.device();
  if (value is String && value.startsWith('local:')) {
    final modelId = value.substring('local:'.length);
    if (modelId.isNotEmpty) return EngineChoice.local(modelId);
  }
  return const EngineChoice.automatic();
}
