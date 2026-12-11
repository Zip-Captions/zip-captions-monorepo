import 'package:meta/meta.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/device/device_profile.dart';
import 'package:zip_core/src/local_stt/install/install_progress.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice.dart';
import 'package:zip_core/src/local_stt/selection/selection_resolver.dart';
import 'package:zip_core/src/local_stt/selection/selection_result.dart';
import 'package:zip_core/src/local_stt/session/local_stt_providers.dart';
import 'package:zip_core/src/local_stt/session/model_download_controller.dart';

part 'speech_engine_view.g.dart';

/// What the engine settings show for one language.
@immutable
class SpeechEngineView {
  /// Creates a [SpeechEngineView].
  const SpeechEngineView({
    required this.device,
    required this.models,
    required this.states,
    required this.automatic,
    this.modelInUse,
  });

  /// This device.
  final DeviceProfile device;

  /// The models the picker lists (BR1.2).
  final List<ModelEntry> models;

  /// The state of each listed model, by id.
  final Map<String, InstallState> states;

  /// What Automatic would do now, for its reason line (BR3.3).
  final SelectionResult automatic;

  /// The model a session holds, which cannot be removed (BR4.10).
  final String? modelInUse;
}

String _phases(Map<String, InstallProgress>? downloads) => [
  for (final progress in (downloads ?? const {}).values)
    '${progress.modelId}:${progress.phase.name}',
].join(',');

/// The settings view for [localeId]. It is read again when a download moves to
/// another phase; after another change the view invalidates it.
@riverpod
Future<SpeechEngineView> speechEngineView(Ref ref, String localeId) async {
  ref.listen<Map<String, InstallProgress>>(modelDownloadControllerProvider, (
    previous,
    next,
  ) {
    if (_phases(previous) != _phases(next)) ref.invalidateSelf();
  });
  final all = await ref.watch(localModelsProvider.future);
  final device = await ref.watch(deviceProfileProvider.future);
  final installer = await ref.watch(modelInstallerProvider.future);
  final models = eligibleModels(all, device);
  final states = {
    for (final model in models) model.modelId: installer.stateOf(model),
  };
  return SpeechEngineView(
    device: device,
    models: models,
    states: states,
    automatic: resolveSelection(
      choice: const EngineChoice.automatic(),
      models: all,
      device: device,
      installed: states,
      localeId: localeId,
    ),
    modelInUse: ref.watch(recogniserClientProvider).modelInUse,
  );
}
