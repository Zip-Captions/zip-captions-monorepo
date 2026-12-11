import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zip_captions/src/l10n/zc_model_strings.dart';
import 'package:zip_captions/src/l10n/zc_strings.dart';
import 'package:zip_captions/src/providers/external_link_provider.dart';
import 'package:zip_core/zip_core.dart';

/// The copy of the download views, from [strings].
ModelDownloadCopy modelDownloadCopy(ZcStrings strings) => ModelDownloadCopy(
  offerTitle: strings.modelOfferTitle,
  offerBody: strings.modelOfferBody,
  requirements: strings.modelOfferRequirements,
  wifiAdvice: strings.modelOfferWifiAdvice,
  connectionWarning: strings.modelOfferConnectionWarning,
  licenceLine: strings.modelLicenceLine,
  download: strings.modelDownload,
  notNow: strings.modelNotNow,
  cancel: strings.modelCancel,
  downloading: strings.modelPhaseDownloading,
  verifying: strings.modelPhaseVerifying,
  extracting: strings.modelPhaseExtracting,
  percent: strings.modelPercent,
  done: strings.modelDownloadDone,
  failedNetwork: strings.modelDownloadFailedNetwork,
  failedIntegrity: strings.modelDownloadFailedIntegrity,
  failedStorage: strings.modelDownloadFailedStorage,
  failedGeneric: strings.modelDownloadFailedGeneric,
  tryAgain: strings.modelDownloadTryAgain,
);

/// The copy of the engine and silence settings, from [strings].
SpeechEngineCopy speechEngineCopy(ZcStrings strings) => SpeechEngineCopy(
  automatic: strings.engineAutomatic,
  deviceRecogniser: strings.engineDeviceRecogniser,
  reason: (kind, language) => strings.reason(_key('reason', kind), language),
  accuracy: (tier, language) =>
      strings.modelLabel(_key('labelAccuracy', tier), language: language),
  delay: (tier) => strings.modelLabel(_key('labelDelay', tier)),
  notYetTested: (language) =>
      strings.modelLabel('labelNotYetTested', language: language),
  languageNotCovered: (language) =>
      strings.modelLabel('labelLanguageNotCovered', language: language),
  downloadSize: (size) => strings.modelLabel('labelDownloadSize', size: size),
  memory: (memory) => strings.modelLabel('labelMemory', memory: memory),
  notInstalled: strings.modelStateNotInstalled,
  installed: strings.modelStateInstalled,
  corrupt: strings.modelStateCorrupt,
  downloading: strings.modelPhaseDownloading,
  verifying: strings.modelPhaseVerifying,
  extracting: strings.modelPhaseExtracting,
  percent: strings.modelPercent,
  download: strings.modelDownload,
  cancel: strings.modelCancel,
  removeDownload: strings.modelRemoveDownload,
  remove: strings.modelRemove,
  inUse: strings.modelRemoveInUse,
  check: strings.modelCheck,
  checkOk: strings.modelCheckOk,
  checkCorrupt: strings.modelCheckCorrupt,
  silenceTitle: strings.silenceSettingTitle,
  silenceMinutes: strings.silenceSettingMinutes,
);

/// The ARB key of an enum [value] under [prefix].
String _key(String prefix, Enum value) =>
    '$prefix${value.name[0].toUpperCase()}${value.name.substring(1)}';

/// Opens the offer, confirmation and download of [model] over [context].
Future<bool> offerSpeechModel(
  BuildContext context,
  WidgetRef ref,
  ModelEntry model, {
  bool sessionActive = false,
}) async {
  final openLink = ref.read(externalLinkOpenerProvider);
  final strings = await ref.read(zcStringsProvider.future);
  if (!context.mounted) return false;
  return showModelDownload(
    context,
    model: model,
    copy: modelDownloadCopy(strings),
    openLink: openLink,
    sessionActive: sessionActive,
  );
}

/// Makes the first-run offer of the speech model over [child], once ever
/// (BR4.1).
class SpeechModelOffer extends ConsumerStatefulWidget {
  /// Creates a [SpeechModelOffer].
  const SpeechModelOffer({required this.child, super.key});

  /// The screen the offer appears over.
  final Widget child;

  @override
  ConsumerState<SpeechModelOffer> createState() => _SpeechModelOfferState();
}

class _SpeechModelOfferState extends ConsumerState<SpeechModelOffer> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => unawaited(_offer()),
    );
  }

  Future<void> _offer() async {
    // Only where a start chooses a local model.
    if (!mounted || ref.read(sessionEnginePickerProvider) == null) return;
    final model = await ref
        .read(modelDownloadControllerProvider.notifier)
        .takeFirstRunOffer(ref.read(resolvedLocaleIdProvider));
    if (model == null || !mounted) return;
    await offerSpeechModel(context, ref, model);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
