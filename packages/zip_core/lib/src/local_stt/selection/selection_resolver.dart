import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/device/device_profile.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice.dart';
import 'package:zip_core/src/local_stt/selection/locale_resolution.dart';
import 'package:zip_core/src/local_stt/selection/selection_result.dart';

/// The models the picker may list: those passing the hard limits (BR1.2).
List<ModelEntry> eligibleModels(
  List<ModelEntry> models,
  DeviceProfile device,
) => [
  for (final model in models)
    if (device.passes(model.hardLimits)) model,
];

/// [model]'s measurement for [localeId] on [device], if any (BR2.6).
Measurement? measurementFor(
  ModelEntry model,
  DeviceProfile device,
  String localeId,
) {
  final tag = resolveModelTag(model, localeId);
  if (tag == null) return null;
  for (final measurement in model.measurements) {
    if (measurement.deviceClass == device.deviceClass &&
        measurement.languageCode == languageOf(tag)) {
      return measurement;
    }
  }
  return null;
}

/// The candidates of BR3.1 in the order of BR3.2, best first. The result does
/// not depend on the order of [models] (BR3.4).
List<ModelEntry> rankModels({
  required List<ModelEntry> models,
  required DeviceProfile device,
  required Map<String, InstallState> installed,
  required String localeId,
}) {
  final candidates = [
    for (final model in eligibleModels(models, device))
      if (resolveModelTag(model, localeId) != null) model,
  ];
  // Unmeasured values rank after measured ones.
  int compareOptional(num? a, num? b) {
    if (a == null || b == null) {
      return a == b ? 0 : (a == null ? 1 : -1);
    }
    return a.compareTo(b);
  }

  int installedRank(ModelEntry model) =>
      installed[model.modelId] == InstallState.installed ? 0 : 1;

  return candidates..sort((a, b) {
    final x = measurementFor(a, device, localeId);
    final y = measurementFor(b, device, localeId);
    final orders = [
      installedRank(a).compareTo(installedRank(b)),
      compareOptional(x?.wordErrorRate, y?.wordErrorRate),
      compareOptional(x?.captionDelayP90Ms, y?.captionDelayP90Ms),
      compareOptional(x?.peakMemoryBytes, y?.peakMemoryBytes),
      a.downloadSizeBytes.compareTo(b.downloadSizeBytes),
      a.modelId.compareTo(b.modelId),
    ];
    return orders.firstWhere((order) => order != 0, orElse: () => 0);
  });
}

/// Resolves the engine for one start (functional specification section 1).
///
/// [failedModelIds] are the models that failed to start during this start.
SelectionResult resolveSelection({
  required EngineChoice choice,
  required List<ModelEntry> models,
  required DeviceProfile device,
  required Map<String, InstallState> installed,
  required String localeId,
  Set<String> failedModelIds = const {},
}) {
  switch (choice) {
    case LocalEngine(:final modelId):
      return _explicit(
        modelId,
        models,
        device,
        installed,
        localeId,
        failedModelIds,
      );
    case DeviceEngine() when device.hasDeviceRecogniser:
      return const SelectionResult(
        outcome: SelectionOutcome.useDeviceChosen,
        reason: ReasonKind.fitsAndCoversLanguage,
      );
    case DeviceEngine():
    case AutomaticEngine():
      return _automatic(models, device, installed, localeId, failedModelIds);
  }
}

SelectionResult _explicit(
  String modelId,
  List<ModelEntry> models,
  DeviceProfile device,
  Map<String, InstallState> installed,
  String localeId,
  Set<String> failedModelIds,
) {
  SelectionResult blocked(
    ReasonKind reason,
    List<RecoveryAction> actions,
  ) => SelectionResult(
    outcome: SelectionOutcome.blocked,
    reason: reason,
    modelId: modelId,
    actions: [...actions, RecoveryAction.useAutomaticThisSession],
  );

  final matches = eligibleModels(
    models,
    device,
  ).where((model) => model.modelId == modelId);
  if (matches.isEmpty) {
    return blocked(ReasonKind.explicitChoiceNotSupportedHere, const [
      RecoveryAction.openEngineSettings,
    ]);
  }
  final tag = resolveModelTag(matches.first, localeId);
  if (tag == null) {
    return blocked(ReasonKind.explicitChoiceLanguageNotCovered, const [
      RecoveryAction.changeLanguage,
    ]);
  }
  if (failedModelIds.contains(modelId)) {
    return blocked(ReasonKind.explicitChoiceFailedToStart, const [
      RecoveryAction.retry,
      RecoveryAction.checkModel,
    ]);
  }
  return switch (installed[modelId]) {
    InstallState.installed => SelectionResult(
      outcome: SelectionOutcome.useLocal,
      reason: ReasonKind.fitsAndCoversLanguage,
      modelId: modelId,
      languageTag: tag,
    ),
    InstallState.corrupt => blocked(
      ReasonKind.explicitChoiceNeedsDownloadAgain,
      const [RecoveryAction.downloadAgain],
    ),
    _ => blocked(ReasonKind.explicitChoiceNotInstalled, const [
      RecoveryAction.downloadModel,
    ]),
  };
}

SelectionResult _automatic(
  List<ModelEntry> models,
  DeviceProfile device,
  Map<String, InstallState> installed,
  String localeId,
  Set<String> failedModelIds,
) {
  final phone = device.hasDeviceRecogniser;
  final ranked = rankModels(
    models: models,
    device: device,
    installed: installed,
    localeId: localeId,
  );
  if (ranked.isEmpty) {
    final fitsNone = eligibleModels(models, device).isEmpty;
    if (phone) {
      return SelectionResult(
        outcome: SelectionOutcome.useDeviceFallback,
        reason: fitsNone
            ? ReasonKind.deviceBelowRequirementsUsingDevice
            : ReasonKind.languageNotCoveredUsingDevice,
      );
    }
    return SelectionResult(
      outcome: SelectionOutcome.noEngine,
      reason: fitsNone
          ? ReasonKind.noModelFitsThisComputer
          : ReasonKind.noModelCoversLanguage,
      actions: fitsNone ? const [] : const [RecoveryAction.changeLanguage],
    );
  }

  SelectionResult of(
    ModelEntry model,
    SelectionOutcome outcome,
    ReasonKind reason, [
    List<RecoveryAction> actions = const [],
  ]) => SelectionResult(
    outcome: outcome,
    reason: reason,
    modelId: model.modelId,
    languageTag: resolveModelTag(model, localeId),
    actions: actions,
  );

  final ready = [
    for (final model in ranked)
      if (installed[model.modelId] == InstallState.installed) model,
  ];
  final usable = [
    for (final model in ready)
      if (!failedModelIds.contains(model.modelId)) model,
  ];
  if (usable.isNotEmpty) {
    return of(
      usable.first,
      SelectionOutcome.useLocal,
      ranked.length == 1
          ? ReasonKind.onlyModelFits
          : ReasonKind.fitsAndCoversLanguage,
    );
  }
  if (ready.isNotEmpty) {
    // BR1.6: installed but failing to start.
    return phone
        ? of(
            ready.first,
            SelectionOutcome.useDeviceFallback,
            ReasonKind.localFailedUsingDevice,
          )
        : of(
            ready.first,
            SelectionOutcome.blocked,
            ReasonKind.explicitChoiceFailedToStart,
            const [RecoveryAction.retry, RecoveryAction.checkModel],
          );
  }
  final offer = ranked.first;
  final action = installed[offer.modelId] == InstallState.corrupt
      ? RecoveryAction.downloadAgain
      : RecoveryAction.downloadModel;
  return phone
      ? of(
          offer,
          SelectionOutcome.useDeviceFallback,
          ReasonKind.noModelInstalledUsingDevice,
          [action],
        )
      : of(
          offer,
          SelectionOutcome.needsDownload,
          ReasonKind.waitingForModel,
          [action],
        );
}

/// A banner about this computer (BR9.1 to BR9.3).
enum HardwareBanner {
  /// No speech engine is available.
  noEngineAvailable,

  /// The model has not been measured on this kind of computer.
  untestedHardware,
}

/// The banner for [device], if any. Phones never show one (BR9.1).
HardwareBanner? hardwareBanner({
  required List<ModelEntry> models,
  required DeviceProfile device,
  required String localeId,
}) {
  if (device.hasDeviceRecogniser) return null;
  final fits = eligibleModels(models, device);
  if (fits.isEmpty) return HardwareBanner.noEngineAvailable;
  final ranked = rankModels(
    models: fits,
    device: device,
    installed: const {},
    localeId: localeId,
  );
  final applying = ranked.isEmpty ? fits.first : ranked.first;
  final measured = applying.measurements.any(
    (measurement) => measurement.deviceClass == device.deviceClass,
  );
  return measured ? null : HardwareBanner.untestedHardware;
}
