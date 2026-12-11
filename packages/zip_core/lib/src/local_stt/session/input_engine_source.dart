import 'package:zip_core/src/local_stt/selection/selection_result.dart';
import 'package:zip_core/src/stt/stt_engine.dart';

/// Makes the local engine of one input; `null` opens the system default.
typedef LocalEngineMaker = SttEngine Function(String? captureDeviceId);

/// Makes the engine of the input [inputId].
typedef InputEngineMaker =
    SttEngine Function({required String inputId, String? captureDeviceId});

/// The engines of a start with several inputs, or why there are none.
class InputEnginePlan {
  /// Creates an [InputEnginePlan].
  const InputEnginePlan(this.selection, this.create, {this.displayName});

  /// The decision, for the engine badge and messages.
  final SelectionResult selection;

  /// Makes one engine per input, all on the same recogniser (BR12.1), or
  /// `null` when this start cannot caption.
  final InputEngineMaker? create;

  /// The name of the engine in use.
  final String? displayName;
}

/// Chooses the engine of a session with several inputs.
abstract interface class InputEngineSource {
  /// Resolves the engine for a start in [localeId].
  Future<InputEnginePlan> planInputs(String localeId);

  /// The local model [modelId] failed to start: plans again without it.
  Future<InputEnginePlan> planInputsAfterFailure(
    String localeId,
    String modelId,
  );
}
