import 'package:zip_broadcast/src/models/broadcast_session_state.dart';

/// What can happen to one audio input.
enum InputEvent {
  /// Its capture opened and its stream was created.
  opened,

  /// Its capture or recogniser failed, at start or later.
  failed,

  /// The session was paused, by hand or automatically.
  sessionPaused,

  /// The session was resumed.
  sessionResumed,

  /// The broadcaster tapped Retry on this input.
  retry,
}

/// What the inputs together mean for the session (BR12.2, BR12.3).
enum InputsSummary {
  /// At least one input is captioning.
  active,

  /// Nothing is captioning yet, but an input is still starting.
  starting,

  /// Nothing is captioning because the session is paused.
  paused,

  /// Every input is in error.
  allInError,
}

/// The per-input state machine. An event that does not apply changes nothing.
///
/// [message] describes a failure; it must carry no path or recognised text.
EngineSessionState nextInputState(
  EngineSessionState state,
  InputEvent event, {
  String message = '',
}) => switch ((state, event)) {
  (EngineStartingState(), InputEvent.opened) => const EngineActiveState(),
  (EngineStartingState(), InputEvent.failed) => EngineErrorState(message),
  (EngineActiveState(), InputEvent.failed) => EngineErrorState(message),
  (EngineActiveState(), InputEvent.sessionPaused) => const EnginePausedState(),
  (EnginePausedState(), InputEvent.sessionResumed) => const EngineActiveState(),
  (EngineErrorState(), InputEvent.retry) => const EngineStartingState(),
  (EngineErrorState(), InputEvent.sessionResumed) =>
    const EngineStartingState(),
  _ => state,
};

/// Derives the session's condition from its inputs.
InputsSummary summariseInputs(Iterable<EngineSessionState> inputs) {
  if (inputs.any((s) => s is EngineActiveState)) return InputsSummary.active;
  if (inputs.any((s) => s is EngineStartingState)) {
    return InputsSummary.starting;
  }
  if (inputs.any((s) => s is EnginePausedState)) return InputsSummary.paused;
  return InputsSummary.allInError;
}
