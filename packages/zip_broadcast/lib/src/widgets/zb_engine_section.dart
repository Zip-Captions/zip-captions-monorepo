import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';
import 'package:zip_broadcast/src/models/audio_input_config.dart';
import 'package:zip_broadcast/src/models/broadcast_session_state.dart';
import 'package:zip_broadcast/src/providers/audio_input_config_notifier.dart';
import 'package:zip_broadcast/src/providers/broadcast_engine_source_provider.dart';
import 'package:zip_broadcast/src/providers/broadcast_recording_notifier.dart';
import 'package:zip_broadcast/src/widgets/zb_model_copy.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle;

/// The model whose installation a start is waiting for (BR4.11).
final pendingStartProvider = NotifierProvider<PendingStart, String?>(
  PendingStart.new,
);

/// Holds [pendingStartProvider].
class PendingStart extends Notifier<String?> {
  @override
  String? build() => null;

  /// The model now awaited, or `null` for none.
  String? get modelId => state;
  set modelId(String? value) => state = value;
}

/// Whether the untested-hardware banner was dismissed this launch (BR9.2).
final untestedBannerDismissedProvider =
    NotifierProvider<UntestedBannerDismissed, bool>(
      UntestedBannerDismissed.new,
    );

/// Holds [untestedBannerDismissedProvider].
class UntestedBannerDismissed extends Notifier<bool> {
  @override
  bool build() => false;

  /// Dismisses until the next launch.
  void dismiss() => state = true;
}

/// Whether [selection] left the start without an engine.
bool zbStartNeedsAction(SelectionResult? selection) =>
    switch (selection?.outcome) {
      SelectionOutcome.blocked ||
      SelectionOutcome.needsDownload ||
      SelectionOutcome.noEngine => true,
      SelectionOutcome.useLocal ||
      SelectionOutcome.useDeviceFallback ||
      SelectionOutcome.useDeviceChosen ||
      null => false,
    };

/// What captioning has to say about its engine: banners, the engine in use,
/// automatic pauses, and why a start needs the broadcaster.
class ZbEngineSection extends ConsumerStatefulWidget {
  /// Creates a [ZbEngineSection].
  const ZbEngineSection({super.key});

  @override
  ConsumerState<ZbEngineSection> createState() => _ZbEngineSectionState();
}

class _ZbEngineSectionState extends ConsumerState<ZbEngineSection> {
  /// A start that already needed the download when this view appeared is
  /// offered once; later starts are offered by the state change.
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeOffer());
  }

  void _maybeOffer() {
    if (!mounted || !ref.read(localSpeechEngineProvider)) return;
    final selection = ref.read(sessionEngineStatusNotifierProvider).selection;
    if (selection?.outcome != SelectionOutcome.needsDownload) return;
    if (ref.read(broadcastRecordingNotifierProvider) is! BroadcastIdleState) {
      return;
    }
    if (ref.read(pendingStartProvider) != null) return;
    unawaited(_download(selection!.modelId));
  }

  Future<ModelEntry?> _model(String? modelId) async {
    final offered = await ref
        .read(modelDownloadControllerProvider.notifier)
        .modelToOffer(ref.read(resolvedLocaleIdProvider));
    if (modelId == null || offered?.modelId == modelId) return offered;
    final models = await ref.read(localModelsProvider.future);
    for (final model in models) {
      if (model.modelId == modelId) return model;
    }
    return null;
  }

  /// Offers the download, then starts captioning once the model is installed,
  /// even if the dialog was closed while it ran (BR4.11).
  Future<void> _download(
    String? modelId, {
    bool startIfInstalled = false,
  }) async {
    final model = await _model(modelId);
    if (model == null || !mounted) return;
    final already = await ref
        .read(modelDownloadControllerProvider.notifier)
        .isInstalled(model);
    if (!mounted) return;
    // Installed since the start that asked for it, for example from Settings.
    if (already) {
      if (startIfInstalled) {
        await ref.read(broadcastRecordingNotifierProvider.notifier).start();
      }
      return;
    }
    final controller = ref.read(modelDownloadControllerProvider.notifier);
    final pending = ref.read(pendingStartProvider.notifier);
    final start = ref.read(broadcastRecordingNotifierProvider.notifier).start;

    final installed = await zbOfferSpeechModel(context, model);
    if (installed) {
      await start();
      return;
    }
    if (!mounted) return;
    final progress = ref.read(modelDownloadControllerProvider)[model.modelId];
    if (progress == null || progress.phase == InstallPhase.failed) return;
    pending.modelId = model.modelId;
    await controller.startAfterDownload(model, start);
    if (pending.modelId == model.modelId) pending.modelId = null;
  }

  void _cancelWaiting(String modelId) {
    final controller = ref.read(modelDownloadControllerProvider.notifier)
      ..cancelPendingStart();
    ref.read(pendingStartProvider.notifier).modelId = null;
    unawaited(controller.cancel(modelId));
  }

  Future<void> _recover(
    RecoveryAction action,
    SelectionResult selection,
  ) async {
    final notifier = ref.read(broadcastRecordingNotifierProvider.notifier);
    switch (action) {
      case RecoveryAction.retry:
        await notifier.start();
      case RecoveryAction.useAutomaticThisSession:
        final source = ref.read(broadcastEngineSourceProvider);
        if (source is SessionEnginePicker) {
          (source as SessionEnginePicker).useAutomaticOnce();
        }
        await notifier.start();
      case RecoveryAction.downloadModel:
      case RecoveryAction.downloadAgain:
        await _download(selection.modelId, startIfInstalled: true);
      case RecoveryAction.checkModel:
      case RecoveryAction.openEngineSettings:
      case RecoveryAction.changeLanguage:
        context.go('/settings');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(localSpeechEngineProvider)) return const SizedBox.shrink();
    ref.listen(sessionEngineStatusNotifierProvider.select((s) => s.selection), (
      previous,
      next,
    ) {
      if (next?.outcome != SelectionOutcome.needsDownload) return;
      WidgetsBinding.instance.addPostFrameCallback((_) => _maybeOffer());
    });

    final l10n = ZipBroadcastLocalizations.of(context)!;
    final state = ref.watch(broadcastRecordingNotifierProvider);
    final status = ref.watch(sessionEngineStatusNotifierProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ..._banners(l10n),
        ..._session(l10n, state, status),
        ..._failedInputs(l10n, state),
        ..._startOutcome(l10n, state, status.selection),
      ],
    );
  }

  List<Widget> _banners(ZipBroadcastLocalizations l10n) {
    final localeId = ref.watch(resolvedLocaleIdProvider);
    final view = ref.watch(speechEngineViewProvider(localeId)).value;
    if (view == null || view.device.hasDeviceRecogniser) return const [];
    if (view.models.isEmpty) {
      return [_Banner(key: const Key('no-engine-banner'), l10n.bannerNoEngine)];
    }
    if (ref.watch(untestedBannerDismissedProvider)) return const [];
    final choice = ref.watch(engineChoiceNotifierProvider);
    final modelId = choice is LocalEngine
        ? choice.modelId
        : view.automatic.modelId;
    for (final model in view.models) {
      if (model.modelId != modelId) continue;
      if (measurementFor(model, view.device, localeId) != null) break;
      return [
        _Banner(
          key: const Key('untested-banner'),
          l10n.bannerUntestedHardware,
          trailing: IconButton(
            key: const Key('untested-banner-dismiss'),
            tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
            icon: const Icon(Icons.close),
            onPressed: () =>
                ref.read(untestedBannerDismissedProvider.notifier).dismiss(),
          ),
        ),
      ];
    }
    return const [];
  }

  List<Widget> _session(
    ZipBroadcastLocalizations l10n,
    BroadcastSessionState state,
    SessionEngineStatus status,
  ) {
    final running =
        state is BroadcastActiveState || state is BroadcastPausedState;
    final selection = status.selection;
    final name = switch (selection?.outcome) {
      SelectionOutcome.useDeviceChosen => l10n.engineDeviceRecogniser,
      SelectionOutcome.useDeviceFallback =>
        '${l10n.engineDeviceRecogniser} (${l10n.engineFallbackSuffix})',
      _ => status.engineName,
    };
    final autoPause = switch (state) {
      BroadcastPausedState(reason: BroadcastPauseReason.silence) =>
        l10n.noticeAutoPausedSilence(
          ref.watch(silencePolicyNotifierProvider).minutes,
        ),
      BroadcastPausedState(reason: BroadcastPauseReason.inputLost) =>
        l10n.noticeInputsLost,
      _ => null,
    };
    return [
      if (running && name != null)
        Text(l10n.engineInUse(name), key: const Key('engine-in-use')),
      if (status.preparing) ...[
        Text(l10n.noticePreparing),
        const LinearProgressIndicator(),
      ],
      if (running && status.interrupted) Text(l10n.noticeAudioInterrupted),
      if (running && status.behind) Text(l10n.noticeBehind),
      if (autoPause != null)
        _Banner(
          key: const Key('auto-pause-notice'),
          autoPause,
          trailing: TextButton(
            key: const Key('auto-pause-resume'),
            onPressed: () => unawaited(
              ref.read(broadcastRecordingNotifierProvider.notifier).resume(),
            ),
            child: Text(l10n.sessionResume),
          ),
        ),
    ];
  }

  /// BR12.2: each input in error can be opened again on its own, while
  /// captioning or while paused because every input was lost.
  List<Widget> _failedInputs(
    ZipBroadcastLocalizations l10n,
    BroadcastSessionState state,
  ) {
    final inputs = switch (state) {
      BroadcastActiveState(:final perEngineStates) => perEngineStates,
      BroadcastPausedState(
        :final perEngineStates,
        reason: BroadcastPauseReason.inputLost,
      ) =>
        perEngineStates,
      _ => const <String, EngineSessionState>{},
    };
    final configs = ref.watch(audioInputConfigNotifierProvider);
    // An input that shares a microphone needs its settings changed before a
    // retry can help.
    bool stillShared(String id) =>
        configs.any((c) => c.deviceId == id && sharesMicrophone(c, configs));
    final failed = [
      for (final entry in inputs.entries)
        if (entry.value case EngineErrorState(:final message)
            when message != sharedMicrophoneError || !stillShared(entry.key))
          entry.key,
    ];
    if (failed.isEmpty) return const [];
    final names = {
      for (final config in configs)
        config.deviceId: config.label.isNotEmpty ? config.label : config.name,
    };
    return [
      for (final id in failed)
        _Banner(
          key: Key('input-error-$id'),
          '${names[id] ?? id}: ${l10n.broadcastAudioInputStatusError}',
          trailing: TextButton(
            key: Key('input-retry-$id'),
            onPressed: () => unawaited(
              ref
                  .read(broadcastRecordingNotifierProvider.notifier)
                  .retryInput(id),
            ),
            child: Text(l10n.inputRetry),
          ),
        ),
    ];
  }

  List<Widget> _startOutcome(
    ZipBroadcastLocalizations l10n,
    BroadcastSessionState state,
    SelectionResult? selection,
  ) {
    if (state is! BroadcastIdleState) return const [];
    final language = languageDisplayName(ref.watch(resolvedLocaleIdProvider));
    final pending = ref.watch(pendingStartProvider);
    if (pending != null) {
      final progress = ref.watch(
        modelDownloadControllerProvider.select((all) => all[pending]),
      );
      final total = progress?.totalBytes ?? 0;
      return [
        _Banner(
          key: const Key('waiting-for-model'),
          l10n.reasonWaitingForModel,
          trailing: TextButton(
            key: const Key('waiting-cancel'),
            onPressed: () => _cancelWaiting(pending),
            child: Text(l10n.modelCancel),
          ),
        ),
        LinearProgressIndicator(
          value: total > 0 ? progress!.receivedBytes / total : null,
        ),
      ];
    }
    if (selection == null || !zbStartNeedsAction(selection)) return const [];
    String label(RecoveryAction action) => switch (action) {
      RecoveryAction.downloadModel => l10n.actionDownloadModel,
      RecoveryAction.downloadAgain => l10n.actionDownloadAgain,
      RecoveryAction.checkModel => l10n.actionCheckModel,
      RecoveryAction.changeLanguage => l10n.actionChangeLanguage,
      RecoveryAction.useAutomaticThisSession =>
        l10n.actionUseAutomaticThisSession,
      RecoveryAction.retry => l10n.actionRetry,
      RecoveryAction.openEngineSettings => l10n.actionOpenEngineSettings,
    };
    return [
      _Banner(
        key: const Key('start-outcome'),
        zbReason(l10n, selection.reason, language),
      ),
      Wrap(
        spacing: 8,
        children: [
          for (final action in selection.actions)
            // This app has no language picker to send the user to.
            if (action != RecoveryAction.changeLanguage)
              TextButton(
                key: Key('start-action-${action.name}'),
                onPressed: () => unawaited(_recover(action, selection)),
                child: Text(label(action)),
              ),
        ],
      ),
    ];
  }
}

class _Banner extends StatelessWidget {
  const _Banner(this.text, {this.trailing, super.key});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.symmetric(vertical: 4),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.secondaryContainer,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      children: [
        Expanded(child: Text(text)),
        ?trailing,
      ],
    ),
  );
}
