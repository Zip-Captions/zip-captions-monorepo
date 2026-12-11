import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/device/device_profile.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice.dart';
import 'package:zip_core/src/local_stt/selection/selection_resolver.dart';
import 'package:zip_core/src/local_stt/selection/selection_result.dart';
import 'package:zip_core/src/local_stt/session/input_engine_source.dart';
import 'package:zip_core/src/services/stt/stt_engine_registry.dart';
import 'package:zip_core/src/stt/stt_engine.dart';

/// The engine of one start, or why there is none.
class EnginePick {
  /// Creates an [EnginePick].
  const EnginePick(this.selection, this.engine);

  /// The decision, for the engine badge and messages.
  final SelectionResult selection;

  /// The registered engine to start, if any.
  final SttEngine? engine;
}

/// Chooses and owns the engine of a session.
abstract interface class SessionEnginePicker {
  /// Resolves the engine for a start in [localeId] (BR1.2 to BR1.10).
  Future<EnginePick> pick(String localeId);

  /// The local model [modelId] failed to start: picks again without it.
  Future<EnginePick> pickAfterFailure(String localeId, String modelId);

  /// Treats the next [pick] as Automatic (BR1.5).
  void useAutomaticOnce();

  /// Frees the local engine of the session that ended (BR11.5).
  Future<void> release();
}

/// [SessionEnginePicker] and [InputEngineSource] over the catalog and the
/// installed models.
class LocalSessionEnginePicker
    implements SessionEnginePicker, InputEngineSource {
  /// Creates a [LocalSessionEnginePicker].
  LocalSessionEnginePicker({
    required Future<List<ModelEntry>> Function() models,
    required Future<DeviceProfile> Function() device,
    required Future<Map<String, InstallState>> Function(List<ModelEntry>)
    installStates,
    required EngineChoice Function() choice,
    required SttEngine? Function() deviceEngine,
    required Future<LocalEngineMaker> Function(ModelEntry) createLocal,
    required Future<void> Function(ModelEntry) verifyAfterFailure,
    required SttEngineRegistry registry,
  }) : _models = models,
       _device = device,
       _installStates = installStates,
       _choice = choice,
       _deviceEngine = deviceEngine,
       _createLocal = createLocal,
       _verifyAfterFailure = verifyAfterFailure,
       _registry = registry;

  final Future<List<ModelEntry>> Function() _models;
  final Future<DeviceProfile> Function() _device;
  final Future<Map<String, InstallState>> Function(List<ModelEntry>)
  _installStates;
  final EngineChoice Function() _choice;
  final SttEngine? Function() _deviceEngine;
  final Future<LocalEngineMaker> Function(ModelEntry) _createLocal;
  final Future<void> Function(ModelEntry) _verifyAfterFailure;
  final SttEngineRegistry _registry;

  /// Models that failed during the current start only.
  final Set<String> _failed = {};
  bool _automaticOnce = false;
  bool _useAutomatic = false;
  SttEngine? _local;

  @override
  void useAutomaticOnce() => _automaticOnce = true;

  @override
  Future<EnginePick> pick(String localeId) {
    _failed.clear();
    _useAutomatic = _automaticOnce;
    _automaticOnce = false;
    return _pick(localeId);
  }

  @override
  Future<EnginePick> pickAfterFailure(String localeId, String modelId) async {
    await release();
    await _fail(modelId);
    return _pick(localeId);
  }

  @override
  Future<InputEnginePlan> planInputs(String localeId) {
    _failed.clear();
    _useAutomatic = _automaticOnce;
    _automaticOnce = false;
    return _plan(localeId);
  }

  @override
  Future<InputEnginePlan> planInputsAfterFailure(
    String localeId,
    String modelId,
  ) async {
    await _fail(modelId);
    return _plan(localeId);
  }

  @override
  Future<void> release() async {
    final local = _local;
    if (local == null) return;
    _local = null;
    _registry.unregister(local.engineId);
    local.dispose();
  }

  Future<void> _fail(String modelId) async {
    final matches = (await _models()).where(
      (model) => model.modelId == modelId,
    );
    // Marks the model corrupt if its files differ (BR5.3).
    if (matches.isNotEmpty) await _verifyAfterFailure(matches.first);
    _failed.add(modelId);
  }

  Future<SelectionResult> _resolve(
    List<ModelEntry> models,
    String localeId,
  ) async => resolveSelection(
    choice: _useAutomatic ? const EngineChoice.automatic() : _choice(),
    models: models,
    device: await _device(),
    installed: await _installStates(models),
    localeId: localeId,
    failedModelIds: _failed,
  );

  Future<InputEnginePlan> _plan(String localeId) async {
    final models = await _models();
    final selection = await _resolve(models, localeId);
    switch (selection.outcome) {
      case SelectionOutcome.useLocal:
        final model = models.firstWhere(
          (candidate) => candidate.modelId == selection.modelId,
        );
        final make = await _createLocal(model);
        return InputEnginePlan(
          selection,
          ({required inputId, captureDeviceId}) => make(captureDeviceId),
          displayName: model.displayName,
        );
      case SelectionOutcome.useDeviceFallback:
      case SelectionOutcome.useDeviceChosen:
        final device = _deviceEngine();
        return InputEnginePlan(
          selection,
          device == null
              ? null
              : ({required inputId, captureDeviceId}) => device,
          displayName: device?.displayName,
        );
      case SelectionOutcome.blocked:
      case SelectionOutcome.needsDownload:
      case SelectionOutcome.noEngine:
        return InputEnginePlan(selection, null);
    }
  }

  Future<EnginePick> _pick(String localeId) async {
    await release();
    final models = await _models();
    final selection = await _resolve(models, localeId);
    switch (selection.outcome) {
      case SelectionOutcome.useLocal:
        final model = models.firstWhere(
          (candidate) => candidate.modelId == selection.modelId,
        );
        final engine = _local = (await _createLocal(model))(null);
        _registry.register(engine);
        return EnginePick(selection, engine);
      case SelectionOutcome.useDeviceFallback:
      case SelectionOutcome.useDeviceChosen:
        return EnginePick(selection, _deviceEngine());
      case SelectionOutcome.blocked:
      case SelectionOutcome.needsDownload:
      case SelectionOutcome.noEngine:
        return EnginePick(selection, null);
    }
  }
}
