import 'package:freezed_annotation/freezed_annotation.dart';

part 'selection_result.freezed.dart';

/// What a start does.
enum SelectionOutcome {
  /// Caption with a local model.
  useLocal,

  /// Caption with the device recogniser because no local model can be used.
  useDeviceFallback,

  /// Caption with the device recogniser because the user chose it.
  useDeviceChosen,

  /// Wait for a model download (desktop).
  needsDownload,

  /// Do not start; the user must act.
  blocked,

  /// This computer has no usable engine.
  noEngine,
}

/// The fixed set of one-line reasons (BR3.3).
enum ReasonKind {
  /// Fits the device and covers the language.
  fitsAndCoversLanguage,

  /// The only model that fits.
  onlyModelFits,

  /// Nothing installed yet.
  noModelInstalledUsingDevice,

  /// The local engine failed to start.
  localFailedUsingDevice,

  /// The device is below every model's limits.
  deviceBelowRequirementsUsingDevice,

  /// No model covers the language.
  languageNotCoveredUsingDevice,

  /// The chosen model is not installed.
  explicitChoiceNotInstalled,

  /// The chosen model is corrupt.
  explicitChoiceNeedsDownloadAgain,

  /// The chosen model cannot run here.
  explicitChoiceNotSupportedHere,

  /// The chosen model lacks the language.
  explicitChoiceLanguageNotCovered,

  /// The model failed to start.
  explicitChoiceFailedToStart,

  /// Captioning waits for the model.
  waitingForModel,

  /// No model fits this computer.
  noModelFitsThisComputer,

  /// No model covers the language.
  noModelCoversLanguage,
}

/// What the user can do about an outcome.
enum RecoveryAction {
  /// Download the model.
  downloadModel,

  /// Download it again.
  downloadAgain,

  /// Verify its files.
  checkModel,

  /// Pick another language.
  changeLanguage,

  /// Use Automatic for this start only.
  useAutomaticThisSession,

  /// Try the start again.
  retry,

  /// Open the engine settings.
  openEngineSettings,
}

/// The outcome of resolving the engine for one start.
@freezed
abstract class SelectionResult with _$SelectionResult {
  /// Creates a [SelectionResult].
  const factory SelectionResult({
    required SelectionOutcome outcome,
    required ReasonKind reason,

    /// The model used, offered or blocked, when there is one.
    String? modelId,

    /// The model's tag for the session language (BR7.2).
    String? languageTag,
    @Default(<RecoveryAction>[]) List<RecoveryAction> actions,
  }) = _SelectionResult;

  const SelectionResult._();

  /// Whether the device recogniser stands in for a local model.
  bool get isFallback => outcome == SelectionOutcome.useDeviceFallback;
}
