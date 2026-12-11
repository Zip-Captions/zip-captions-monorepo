import 'dart:async';


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/install/readiness_checker.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice_provider.dart';
import 'package:zip_core/src/local_stt/selection/language_names.dart';
import 'package:zip_core/src/local_stt/selection/locale_resolution.dart';
import 'package:zip_core/src/local_stt/selection/model_labels.dart';
import 'package:zip_core/src/local_stt/selection/selection_resolver.dart';
import 'package:zip_core/src/local_stt/selection/selection_result.dart';
import 'package:zip_core/src/local_stt/session/local_stt_providers.dart';
import 'package:zip_core/src/local_stt/session/model_check.dart';
import 'package:zip_core/src/local_stt/session/model_download_controller.dart';
import 'package:zip_core/src/local_stt/session/speech_engine_view.dart';
import 'package:zip_core/src/local_stt/silence/silence_policy_provider.dart';
import 'package:zip_core/src/widgets/model_download_dialog.dart';

/// The text of the engine and silence settings. Each app fills it from its own
/// strings.
class SpeechEngineCopy {
  /// Creates a [SpeechEngineCopy].
  const SpeechEngineCopy({
    required this.automatic,
    required this.deviceRecogniser,
    required this.reason,
    required this.accuracy,
    required this.delay,
    required this.notYetTested,
    required this.languageNotCovered,
    required this.downloadSize,
    required this.memory,
    required this.notInstalled,
    required this.installed,
    required this.corrupt,
    required this.downloading,
    required this.verifying,
    required this.extracting,
    required this.percent,
    required this.download,
    required this.cancel,
    required this.removeDownload,
    required this.remove,
    required this.inUse,
    required this.check,
    required this.checkOk,
    required this.checkCorrupt,
    required this.silenceTitle,
    required this.silenceMinutes,
  });

  /// The Automatic choice.
  final String automatic;

  /// The device recogniser choice.
  final String deviceRecogniser;

  /// The reason line of Automatic, given the language name.
  final String Function(ReasonKind kind, String language) reason;

  /// The accuracy label, given the language name.
  final String Function(AccuracyTier tier, String language) accuracy;

  /// The caption delay label.
  final String Function(DelayTier tier) delay;

  /// The label of an unmeasured language.
  final String Function(String language) notYetTested;

  /// The line for a language the model lacks.
  final String Function(String language) languageNotCovered;

  /// The download size label.
  final String Function(String size) downloadSize;

  /// The memory label.
  final String Function(String memory) memory;

  /// State: not installed.
  final String notInstalled;

  /// State: installed.
  final String installed;

  /// State: damaged.
  final String corrupt;

  /// State: downloading.
  final String downloading;

  /// State: checking the download.
  final String verifying;

  /// State: installing.
  final String extracting;

  /// A percentage.
  final String Function(int percent) percent;

  /// Downloads a model.
  final String download;

  /// Cancels a download or a check.
  final String cancel;

  /// Discards a partial download.
  final String removeDownload;

  /// Removes an installed model.
  final String remove;

  /// Why remove is refused.
  final String inUse;

  /// Starts the Check model action.
  final String check;

  /// The check passed.
  final String checkOk;

  /// The check failed.
  final String checkCorrupt;

  /// The silence switch.
  final String silenceTitle;

  /// The silence minutes field.
  final String silenceMinutes;
}

/// The engine picker with each model's labels and management actions
/// (BR1.2, BR2.7, BR3.3, BR4.10, BR5.4).
class SpeechEngineSettings extends ConsumerWidget {
  /// Creates a [SpeechEngineSettings].
  const SpeechEngineSettings({
    required this.localeId,
    required this.copy,
    required this.onDownload,
    super.key,
  });

  /// The caption language the labels and reason are for.
  final String localeId;

  /// The app's text.
  final SpeechEngineCopy copy;

  /// Opens the offer and download of a model.
  final Future<void> Function(ModelEntry model) onDownload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(speechEngineViewProvider(localeId)).value;
    if (view == null) return const SizedBox.shrink();
    final choice = ref.watch(engineChoiceNotifierProvider);
    final language = languageDisplayName(localeId);

    return RadioGroup<EngineChoice>(
      groupValue: choice,
      onChanged: (value) {
        if (value == null) return;
        unawaited(ref.read(engineChoiceNotifierProvider.notifier).set(value));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RadioListTile<EngineChoice>(
            key: const Key('engine-automatic'),
            value: const EngineChoice.automatic(),
            title: Text(copy.automatic),
            subtitle: Text(copy.reason(view.automatic.reason, language)),
          ),
          for (final model in view.models) ...[
            RadioListTile<EngineChoice>(
              key: Key('engine-model-${model.modelId}'),
              value: EngineChoice.local(model.modelId),
              title: Text(model.displayName),
              subtitle: Text(_labels(view, model, language).join('\n')),
            ),
            _ModelActions(
              key: ValueKey(model.modelId),
              model: model,
              state: view.states[model.modelId] ?? InstallState.absent,
              inUse: view.modelInUse == model.modelId,
              localeId: localeId,
              copy: copy,
              onDownload: onDownload,
            ),
          ],
          if (view.device.hasDeviceRecogniser)
            RadioListTile<EngineChoice>(
              key: const Key('engine-device'),
              value: const EngineChoice.device(),
              title: Text(copy.deviceRecogniser),
            ),
        ],
      ),
    );
  }

  List<String> _labels(
    SpeechEngineView view,
    ModelEntry model,
    String language,
  ) {
    final measured = measurementFor(model, view.device, localeId);
    return [
      switch (view.states[model.modelId]) {
        InstallState.installed => copy.installed,
        InstallState.corrupt => copy.corrupt,
        InstallState.downloading => copy.downloading,
        InstallState.verifying => copy.verifying,
        InstallState.extracting => copy.extracting,
        InstallState.paused || InstallState.absent || null => copy.notInstalled,
      },
      if (resolveModelTag(model, localeId) == null)
        copy.languageNotCovered(language)
      else if (measured == null)
        copy.notYetTested(language)
      else ...[
        copy.accuracy(accuracyTier(measured.wordErrorRate), language),
        copy.delay(delayTier(measured.captionDelayP90Ms)),
        copy.memory(_gigabytes(measured.peakMemoryBytes)),
      ],
      copy.downloadSize(formatModelSize(model.downloadSizeBytes)),
    ];
  }

  String _gigabytes(int bytes) {
    final value = memoryGigabytes(bytes);
    final whole = value == value.roundToDouble();
    return '${value.toStringAsFixed(whole ? 0 : 1)} GB';
  }
}

class _ModelActions extends ConsumerStatefulWidget {
  const _ModelActions({
    required this.model,
    required this.state,
    required this.inUse,
    required this.localeId,
    required this.copy,
    required this.onDownload,
    super.key,
  });

  final ModelEntry model;
  final InstallState state;
  final bool inUse;
  final String localeId;
  final SpeechEngineCopy copy;
  final Future<void> Function(ModelEntry model) onDownload;

  @override
  ConsumerState<_ModelActions> createState() => _ModelActionsState();
}

class _ModelActionsState extends ConsumerState<_ModelActions> {
  HashCheck? _check;
  StreamSubscription<double>? _progress;
  double _fraction = 0;
  ReadinessStatus? _checked;

  String get _id => widget.model.modelId;

  Future<void> _startCheck() async {
    setState(() {
      _checked = null;
      _fraction = 0;
    });
    final check = await ref.read(modelCheckerProvider)(widget.model);
    if (!mounted) {
      check.cancel();
      return;
    }
    setState(() => _check = check);
    _progress = check.progress.listen((fraction) {
      if (mounted) setState(() => _fraction = fraction);
    });
    final result = await check.result;
    unawaited(_progress?.cancel());
    if (!mounted) return;
    setState(() {
      _check = null;
      _checked = result?.status;
    });
    if (result != null) _refresh();
  }

  void _refresh() => ref.invalidate(speechEngineViewProvider(widget.localeId));

  Future<void> _remove() async {
    final installer = await ref.read(modelInstallerProvider.future);
    if (!mounted) return;
    installer.remove(_id);
    ref.read(modelDownloadControllerProvider.notifier).clear(_id);
    setState(() => _checked = null);
    _refresh();
  }

  @override
  void dispose() {
    _check?.cancel();
    unawaited(_progress?.cancel());
    super.dispose();
  }

  Widget _button(String name, String label, VoidCallback? onPressed) =>
      TextButton(
        key: Key('model-row-$name-$_id'),
        onPressed: onPressed,
        child: Text(label),
      );

  @override
  Widget build(BuildContext context) {
    final copy = widget.copy;
    final download = ref.watch(
      modelDownloadControllerProvider.select((all) => all[_id]),
    );
    final state = widget.state;
    final busy = switch (state) {
      InstallState.downloading ||
      InstallState.verifying ||
      InstallState.extracting => true,
      _ => false,
    };
    final installed = state == InstallState.installed;
    final checking = _check != null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (busy) ...[
            if (download != null && download.totalBytes > 0)
              Text(
                copy.percent(
                  (download.receivedBytes * 100 / download.totalBytes).floor(),
                ),
              ),
            _button(
              'cancel',
              copy.cancel,
              () => unawaited(
                ref.read(modelDownloadControllerProvider.notifier).cancel(_id),
              ),
            ),
          ],
          if (!busy && !installed)
            _button(
              'download',
              copy.download,
              () => unawaited(
                widget.onDownload(widget.model).then((_) {
                  if (mounted) _refresh();
                }),
              ),
            ),
          if (state == InstallState.paused)
            _button('remove', copy.removeDownload, () => unawaited(_remove())),
          if (installed || state == InstallState.corrupt) ...[
            _button(
              'remove',
              copy.remove,
              widget.inUse || checking ? null : () => unawaited(_remove()),
            ),
            if (widget.inUse) Text(copy.inUse),
          ],
          if (installed && !checking)
            _button('check', copy.check, () => unawaited(_startCheck())),
          if (checking) ...[
            Text(copy.percent((_fraction * 100).floor())),
            _button('check-cancel', copy.cancel, _check!.cancel),
          ],
          if (_checked == ReadinessStatus.ready) Text(copy.checkOk),
          if (_checked == ReadinessStatus.corrupt) Text(copy.checkCorrupt),
        ],
      ),
    );
  }
}

/// The silence setting (BR8.1): a switch and, while on, the whole minutes.
class SilenceSetting extends ConsumerStatefulWidget {
  /// Creates a [SilenceSetting].
  const SilenceSetting({required this.copy, super.key});

  /// The app's text.
  final SpeechEngineCopy copy;

  @override
  ConsumerState<SilenceSetting> createState() => _SilenceSettingState();
}

class _SilenceSettingState extends ConsumerState<SilenceSetting> {
  final TextEditingController _minutes = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Read here: the field may never be built, and `dispose` cannot read.
    _minutes.text = '${ref.read(silencePolicyNotifierProvider).minutes}';
  }

  @override
  void dispose() {
    _minutes.dispose();
    super.dispose();
  }

  /// Applies what is typed and shows the value kept (BR8.5).
  void _commit() {
    final notifier = ref.read(silencePolicyNotifierProvider.notifier);
    final typed = int.tryParse(_minutes.text);
    if (typed != null) unawaited(notifier.setMinutes(typed));
    _minutes.text = '${ref.read(silencePolicyNotifierProvider).minutes}';
  }

  @override
  Widget build(BuildContext context) {
    final policy = ref.watch(silencePolicyNotifierProvider);
    return Column(
      children: [
        SwitchListTile(
          key: const Key('silence-switch'),
          title: Text(widget.copy.silenceTitle),
          value: policy.enabled,
          onChanged: (value) => unawaited(
            ref
                .read(silencePolicyNotifierProvider.notifier)
                .setEnabled(enabled: value),
          ),
        ),
        if (policy.enabled)
          ListTile(
            title: Text(widget.copy.silenceMinutes),
            trailing: SizedBox(
              width: 64,
              child: Focus(
                onFocusChange: (focused) {
                  if (!focused) _commit();
                },
                child: TextField(
                  key: const Key('silence-minutes'),
                  controller: _minutes,
                  textAlign: TextAlign.end,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onSubmitted: (_) => _commit(),
                  onTapOutside: (_) => FocusScope.of(context).unfocus(),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
