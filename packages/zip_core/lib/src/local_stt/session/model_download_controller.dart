import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/constants/catalog_constants.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/install_progress.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/selection/selection_resolver.dart';
import 'package:zip_core/src/local_stt/session/local_stt_providers.dart';
import 'package:zip_core/src/providers/base_settings_notifier.dart';
import 'package:zip_core/src/providers/wake_lock_service_provider.dart';

part 'model_download_controller.g.dart';

/// Offers and runs model downloads. The state is the progress of each model
/// being downloaded or just failed, by model id, so that it outlives the view
/// that started it (BR4.3).
@Riverpod(keepAlive: true)
class ModelDownloadController extends _$ModelDownloadController {
  static const _firstRunKey = 'speechModel.firstRunSeen';

  bool _offeredAtStart = false;

  /// Bumped whenever a waiting start is replaced or cancelled.
  int _pending = 0;

  /// Downloads the user cancelled and has not started again.
  final Set<String> _cancelled = {};

  @override
  Map<String, InstallProgress> build() => const {};

  /// The model to offer for [localeId], or `null` when one is installed or
  /// none can caption that language here.
  Future<ModelEntry?> modelToOffer(String localeId) async {
    final models = await ref.read(localModelsProvider.future);
    final device = await ref.read(deviceProfileProvider.future);
    final installer = await ref.read(modelInstallerProvider.future);
    final installed = {
      for (final model in models) model.modelId: installer.stateOf(model),
    };
    final ranked = rankModels(
      models: models,
      device: device,
      installed: installed,
      localeId: localeId,
    );
    if (ranked.isEmpty ||
        installed[ranked.first.modelId] == InstallState.installed) {
      return null;
    }
    return ranked.first;
  }

  /// Whether [model] is installed and complete.
  Future<bool> isInstalled(ModelEntry model) async {
    final installer = await ref.read(modelInstallerProvider.future);
    return installer.stateOf(model) == InstallState.installed;
  }

  /// The first-run offer, which is made once (BR4.1).
  Future<ModelEntry?> takeFirstRunOffer(String localeId) async {
    final preferences = ref.read(sharedPreferencesProvider);
    if (preferences.get(_firstRunKey) == true) return null;
    final model = await modelToOffer(localeId);
    if (model == null) return null;
    await preferences.setBool(_firstRunKey, true);
    return model;
  }

  /// The offer made at Start, once per launch (BR4.1).
  Future<ModelEntry?> takeStartOffer(String localeId) async {
    if (_offeredAtStart) return null;
    final model = await modelToOffer(localeId);
    if (model != null) _offeredAtStart = true;
    return model;
  }

  /// Whether [model] is large enough to need the confirmation (BR4.2).
  bool needsConfirmation(ModelEntry model) =>
      model.downloadSizeBytes >
      CatalogConstants.downloadConfirmationThresholdBytes;

  /// Downloads and installs [model]; `true` once it is installed.
  Future<bool> download(ModelEntry model) async {
    final modelId = model.modelId;
    _cancelled.remove(modelId);
    final installer = await ref.read(modelInstallerProvider.future);
    final result = await installer.install(
      model,
      onProgress: (progress) {
        if (!_cancelled.contains(modelId)) _show(progress);
      },
    );
    // Unpacking cannot be interrupted, so a cancelled install may still
    // finish; the caller must not act on it (BR4.11).
    if (_cancelled.contains(modelId) ||
        result.failure == InstallFailure.cancelled) {
      clear(modelId);
      return false;
    }
    _show(result);
    return result.phase == InstallPhase.done;
  }

  void _show(InstallProgress progress) =>
      state = {...state, progress.modelId: progress};

  /// Stops a download, keeping the partial file (BR4.3).
  Future<void> cancel(String modelId) async {
    _cancelled.add(modelId);
    clear(modelId);
    final installer = await ref.read(modelInstallerProvider.future);
    installer.cancel(modelId);
  }

  /// Forgets the finished or failed download of [modelId].
  void clear(String modelId) => state = {...state}..remove(modelId);

  /// Downloads [model], then runs [start] unless the wait was cancelled or
  /// the download did not finish (BR4.11).
  Future<void> startAfterDownload(
    ModelEntry model,
    Future<void> Function() start,
  ) async {
    final mine = ++_pending;
    final installed = await download(model);
    if (installed && mine == _pending) await start();
  }

  /// The user no longer wants the waiting start.
  void cancelPendingStart() => _pending++;

  /// Keeps the screen awake while the download view is visible (BR4.3). A
  /// running session holds the lock itself, so it is left alone.
  Future<void> viewVisible({
    required bool visible,
    required bool sessionActive,
  }) async {
    final wakeLock = ref.read(wakeLockServiceProvider);
    if (visible) {
      await wakeLock.acquire();
    } else if (!sessionActive) {
      await wakeLock.release();
    }
  }
}
