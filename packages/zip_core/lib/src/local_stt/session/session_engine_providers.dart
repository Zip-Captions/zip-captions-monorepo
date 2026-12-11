import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/local_stt/selection/selection_result.dart';
import 'package:zip_core/src/local_stt/session/session_engine_picker.dart';

part 'session_engine_providers.freezed.dart';
part 'session_engine_providers.g.dart';

/// The picker of this build, or `null` where the registered engine is used as
/// it is (tests, the web and development fakes). Apps override it.
@Riverpod(keepAlive: true)
SessionEnginePicker? sessionEnginePicker(Ref ref) => null;

/// What the screen shows about the session's engine.
@freezed
abstract class SessionEngineStatus with _$SessionEngineStatus {
  /// Creates a [SessionEngineStatus].
  const factory SessionEngineStatus({
    /// The decision of the last start (BR1.7 to BR1.9).
    SelectionResult? selection,

    /// The name of the engine in use.
    String? engineName,

    /// Whether the model is loading (NFR-U15-PERF-03).
    @Default(false) bool preparing,

    /// Whether captions are behind (BR11.5).
    @Default(false) bool behind,

    /// Whether the system took the microphone (BR6.4).
    @Default(false) bool interrupted,
  }) = _SessionEngineStatus;
}

/// Holds the [SessionEngineStatus].
@Riverpod(keepAlive: true)
class SessionEngineStatusNotifier extends _$SessionEngineStatusNotifier {
  @override
  SessionEngineStatus build() => const SessionEngineStatus();

  /// A new start: nothing is known yet.
  void clear() => state = const SessionEngineStatus();

  /// The engine of this start was decided.
  void picked(EnginePick pick, {String? engineName}) => state = state.copyWith(
    selection: pick.selection,
    engineName: engineName ?? pick.engine?.displayName,
  );

  /// The model is, or is no longer, loading.
  void preparing({required bool value}) =>
      state = state.copyWith(preparing: value);

  /// Captions are, or are no longer, behind.
  void behind({required bool value}) => state = state.copyWith(behind: value);

  /// The system took, or gave back, the microphone.
  void interrupted({required bool value}) =>
      state = state.copyWith(interrupted: value);
}
