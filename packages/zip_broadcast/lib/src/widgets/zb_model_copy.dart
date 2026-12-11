import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle;

/// The copy of the download views, from [l10n].
ModelDownloadCopy zbModelDownloadCopy(ZipBroadcastLocalizations l10n) =>
    ModelDownloadCopy(
      offerTitle: l10n.modelOfferTitle,
      offerBody: l10n.modelOfferBody,
      requirements: l10n.modelOfferRequirements,
      wifiAdvice: l10n.modelOfferWifiAdvice,
      connectionWarning: l10n.modelOfferConnectionWarning,
      licenceLine: l10n.modelLicenceLine,
      download: l10n.modelDownload,
      notNow: l10n.modelNotNow,
      cancel: l10n.modelCancel,
      downloading: l10n.modelPhaseDownloading,
      verifying: l10n.modelPhaseVerifying,
      extracting: l10n.modelPhaseExtracting,
      percent: l10n.modelPercent,
      done: l10n.modelDownloadDone,
      failedNetwork: l10n.modelDownloadFailedNetwork,
      failedIntegrity: l10n.modelDownloadFailedIntegrity,
      failedStorage: l10n.modelDownloadFailedStorage,
      failedGeneric: l10n.modelDownloadFailedGeneric,
      tryAgain: l10n.modelDownloadTryAgain,
    );

/// The reason line for [kind].
String zbReason(
  ZipBroadcastLocalizations l10n,
  ReasonKind kind,
  String language,
) => switch (kind) {
  ReasonKind.fitsAndCoversLanguage => l10n.reasonFitsAndCoversLanguage(
    language,
  ),
  ReasonKind.onlyModelFits => l10n.reasonOnlyModelFits,
  ReasonKind.noModelInstalledUsingDevice =>
    l10n.reasonNoModelInstalledUsingDevice,
  ReasonKind.localFailedUsingDevice => l10n.reasonLocalFailedUsingDevice,
  ReasonKind.deviceBelowRequirementsUsingDevice =>
    l10n.reasonDeviceBelowRequirementsUsingDevice,
  ReasonKind.languageNotCoveredUsingDevice =>
    l10n.reasonLanguageNotCoveredUsingDevice(language),
  ReasonKind.explicitChoiceNotInstalled =>
    l10n.reasonExplicitChoiceNotInstalled,
  ReasonKind.explicitChoiceNeedsDownloadAgain =>
    l10n.reasonExplicitChoiceNeedsDownloadAgain,
  ReasonKind.explicitChoiceNotSupportedHere =>
    l10n.reasonExplicitChoiceNotSupportedHere,
  ReasonKind.explicitChoiceLanguageNotCovered =>
    l10n.reasonExplicitChoiceLanguageNotCovered(language),
  ReasonKind.explicitChoiceFailedToStart =>
    l10n.reasonExplicitChoiceFailedToStart,
  ReasonKind.waitingForModel => l10n.reasonWaitingForModel,
  ReasonKind.noModelFitsThisComputer => l10n.reasonNoModelFitsThisComputer,
  ReasonKind.noModelCoversLanguage => l10n.reasonNoModelCoversLanguage(
    language,
  ),
};

/// The copy of the engine and silence settings, from [l10n].
SpeechEngineCopy zbSpeechEngineCopy(ZipBroadcastLocalizations l10n) =>
    SpeechEngineCopy(
      automatic: l10n.engineAutomatic,
      deviceRecogniser: l10n.engineDeviceRecogniser,
      reason: (kind, language) => zbReason(l10n, kind, language),
      accuracy: (tier, language) => switch (tier) {
        AccuracyTier.high => l10n.labelAccuracyHigh(language),
        AccuracyTier.good => l10n.labelAccuracyGood(language),
        AccuracyTier.fair => l10n.labelAccuracyFair(language),
        AccuracyTier.lower => l10n.labelAccuracyLower(language),
      },
      delay: (tier) => switch (tier) {
        DelayTier.halfSecond => l10n.labelDelayHalfSecond,
        DelayTier.underSecond => l10n.labelDelayUnderSecond,
        DelayTier.secondOrTwo => l10n.labelDelaySecondOrTwo,
        DelayTier.several => l10n.labelDelaySeveral,
      },
      notYetTested: l10n.labelNotYetTested,
      languageNotCovered: l10n.labelLanguageNotCovered,
      downloadSize: l10n.labelDownloadSize,
      memory: l10n.labelMemory,
      notInstalled: l10n.modelStateNotInstalled,
      installed: l10n.modelStateInstalled,
      corrupt: l10n.modelStateCorrupt,
      downloading: l10n.modelPhaseDownloading,
      verifying: l10n.modelPhaseVerifying,
      extracting: l10n.modelPhaseExtracting,
      percent: l10n.modelPercent,
      download: l10n.modelDownload,
      cancel: l10n.modelCancel,
      removeDownload: l10n.modelRemoveDownload,
      remove: l10n.modelRemove,
      inUse: l10n.modelRemoveInUse,
      check: l10n.modelCheck,
      checkOk: l10n.modelCheckOk,
      checkCorrupt: l10n.modelCheckCorrupt,
      silenceTitle: l10n.silenceSettingTitle,
      silenceMinutes: l10n.silenceSettingMinutes,
    );

/// Opens the offer, confirmation and download of [model] over [context].
///
/// Zip Broadcast has no link opener, so the licence link is copied.
Future<bool> zbOfferSpeechModel(
  BuildContext context,
  ModelEntry model, {
  bool sessionActive = false,
}) {
  final l10n = ZipBroadcastLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.maybeOf(context);
  return showModelDownload(
    context,
    model: model,
    copy: zbModelDownloadCopy(l10n),
    openLink: (uri) async {
      await Clipboard.setData(ClipboardData(text: '$uri'));
      messenger?.showSnackBar(
        SnackBar(content: Text(l10n.broadcastUrlCopied)),
      );
      return true;
    },
    sessionActive: sessionActive,
  );
}

/// Makes the first-run offer of the speech model over [child], once ever
/// (BR4.1).
class ZbModelOffer extends ConsumerStatefulWidget {
  /// Creates a [ZbModelOffer]. Pass [enabled] where a local engine is used.
  const ZbModelOffer({required this.enabled, required this.child, super.key});

  /// Whether to offer at all.
  final bool enabled;

  /// The screen the offer appears over.
  final Widget child;

  @override
  ConsumerState<ZbModelOffer> createState() => _ZbModelOfferState();
}

class _ZbModelOfferState extends ConsumerState<ZbModelOffer> {
  @override
  void initState() {
    super.initState();
    if (!widget.enabled) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_offer()));
  }

  Future<void> _offer() async {
    if (!mounted) return;
    final model = await ref
        .read(modelDownloadControllerProvider.notifier)
        .takeFirstRunOffer(ref.read(resolvedLocaleIdProvider));
    if (model == null || !mounted) return;
    await zbOfferSpeechModel(context, model);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
