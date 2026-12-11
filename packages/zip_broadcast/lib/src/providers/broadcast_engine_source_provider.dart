import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zip_broadcast/src/providers/stt_engine_factory_provider.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle;

/// Where a session's engines come from.
///
/// The app installs the local-model source at startup. Without it, engines
/// come from `sttEngineFactoryProvider`, which tests and the scripted-caption
/// build use.
final broadcastEngineSourceProvider = Provider<InputEngineSource>(
  _FactoryEngineSource.new,
);

/// How many inputs can be open at once. The app narrows it where the platform
/// opens one microphone only.
final broadcastInputLimitProvider = Provider<int>((ref) => maxBroadcastInputs);

class _FactoryEngineSource implements InputEngineSource {
  _FactoryEngineSource(this._ref);

  final Ref _ref;

  @override
  Future<InputEnginePlan> planInputs(String localeId) async => InputEnginePlan(
    const SelectionResult(
      outcome: SelectionOutcome.useLocal,
      reason: ReasonKind.fitsAndCoversLanguage,
    ),
    ({required inputId, captureDeviceId}) =>
        _ref.read(sttEngineFactoryProvider(inputId)),
  );

  @override
  Future<InputEnginePlan> planInputsAfterFailure(
    String localeId,
    String modelId,
  ) => planInputs(localeId);
}

/// Whether this build captions with downloaded models, so the model offer,
/// settings and notices are shown. The app turns it on with the local source.
final localSpeechEngineProvider = Provider<bool>((ref) => false);
