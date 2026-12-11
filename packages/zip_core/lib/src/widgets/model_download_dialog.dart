import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/install_progress.dart';
import 'package:zip_core/src/local_stt/session/local_stt_providers.dart';
import 'package:zip_core/src/local_stt/session/model_download_controller.dart';

/// The text of the download views. Each app fills it from its own strings.
class ModelDownloadCopy {
  /// Creates a [ModelDownloadCopy].
  const ModelDownloadCopy({
    required this.offerTitle,
    required this.offerBody,
    required this.requirements,
    required this.wifiAdvice,
    required this.connectionWarning,
    required this.licenceLine,
    required this.download,
    required this.notNow,
    required this.cancel,
    required this.downloading,
    required this.verifying,
    required this.extracting,
    required this.percent,
    required this.done,
    required this.failedNetwork,
    required this.failedIntegrity,
    required this.failedStorage,
    required this.failedGeneric,
    required this.tryAgain,
  });

  /// Title of every stage.
  final String offerTitle;

  /// What the model is, given its size.
  final String Function(String size) offerBody;

  /// Free space and memory, in that order.
  final String Function(String storage, String memory) requirements;

  /// Wi-Fi advice.
  final String wifiAdvice;

  /// The mobile-data warning.
  final String connectionWarning;

  /// The licence line, given its name.
  final String Function(String name) licenceLine;

  /// Starts the download.
  final String download;

  /// Declines.
  final String notNow;

  /// Cancels.
  final String cancel;

  /// Phase: downloading.
  final String downloading;

  /// Phase: checking.
  final String verifying;

  /// Phase: installing.
  final String extracting;

  /// A percentage.
  final String Function(int percent) percent;

  /// Installed.
  final String done;

  /// Failure: network.
  final String failedNetwork;

  /// Failure: integrity.
  final String failedIntegrity;

  /// Failure: any other cause.
  final String failedGeneric;

  /// Failure for want of space, given the space needed.
  final String Function(String size) failedStorage;

  /// Retries.
  final String tryAgain;
}

/// A size for people: whole megabytes below a gigabyte, else gigabytes.
///
/// Decimal units, as phones report their own storage.
String formatModelSize(int bytes) {
  const megabyte = 1000 * 1000;
  const gigabyte = 1000 * megabyte;
  if (bytes < gigabyte) return '${(bytes / megabyte).round()} MB';
  return '${(bytes / gigabyte).toStringAsFixed(1)} GB';
}

/// The most memory [model] was measured to use on [deviceClass], or on any
/// device where that class was not measured.
///
/// Not [HardLimits.minPhysicalMemoryBytes], which is how much memory a device
/// must have to be offered the model at all.
int _memoryInUse(ModelEntry model, String? deviceClass) {
  final here = model.measurements.where((m) => m.deviceClass == deviceClass);
  final peaks = [
    for (final m in here.isEmpty ? model.measurements : here) m.peakMemoryBytes,
  ];
  // An unmeasured model holds at least its files.
  return peaks.fold(
    peaks.isEmpty ? model.unpackedSizeBytes : 0,
    (most, peak) => peak > most ? peak : most,
  );
}

/// Offers, confirms and shows the download of [model] (BR4.1 to BR4.3).
///
/// Completes `true` once the model is installed. Closing it while a download
/// runs leaves the download running. [sessionActive] says that a captioning
/// session holds the screen awake by itself.
Future<bool> showModelDownload(
  BuildContext context, {
  required ModelEntry model,
  required ModelDownloadCopy copy,
  required Future<bool> Function(Uri uri) openLink,
  bool sessionActive = false,
}) async =>
    await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => _ModelDownloadDialog(
        model: model,
        copy: copy,
        openLink: openLink,
        sessionActive: sessionActive,
      ),
    ) ??
    false;

enum _Stage { offer, confirm, progress }

class _ModelDownloadDialog extends ConsumerStatefulWidget {
  const _ModelDownloadDialog({
    required this.model,
    required this.copy,
    required this.openLink,
    required this.sessionActive,
  });

  final ModelEntry model;
  final ModelDownloadCopy copy;
  final Future<bool> Function(Uri uri) openLink;
  final bool sessionActive;

  @override
  ConsumerState<_ModelDownloadDialog> createState() =>
      _ModelDownloadDialogState();
}

class _ModelDownloadDialogState extends ConsumerState<_ModelDownloadDialog> {
  late final ModelDownloadController _controller;
  _Stage _stage = _Stage.offer;
  bool _awake = false;

  @override
  void initState() {
    super.initState();
    _controller = ref.read(modelDownloadControllerProvider.notifier);
    final running = ref.read(
      modelDownloadControllerProvider,
    )[widget.model.modelId];
    // A download started earlier is shown, not offered again.
    if (running != null && running.phase != InstallPhase.failed) {
      _stage = _Stage.progress;
      _setAwake(true);
    }
  }

  @override
  void dispose() {
    if (_awake) _setAwake(false);
    super.dispose();
  }

  void _setAwake(bool awake) {
    _awake = awake;
    unawaited(
      _controller.viewVisible(
        visible: awake,
        sessionActive: widget.sessionActive,
      ),
    );
  }

  Future<void> _download() async {
    setState(() => _stage = _Stage.progress);
    if (!_awake) _setAwake(true);
    final installed = await _controller.download(widget.model);
    if (installed && mounted) Navigator.of(context).pop(true);
  }

  Future<void> _cancel() async {
    await _controller.cancel(widget.model.modelId);
    if (mounted) Navigator.of(context).pop(false);
  }

  void _close() {
    _controller.clear(widget.model.modelId);
    Navigator.of(context).pop(false);
  }

  @override
  Widget build(BuildContext context) {
    final copy = widget.copy;
    final progress = ref.watch(
      modelDownloadControllerProvider,
    )[widget.model.modelId];
    final failure = _stage == _Stage.progress ? progress?.failure : null;
    return AlertDialog(
      title: Text(copy.offerTitle),
      scrollable: true,
      content: switch (_stage) {
        _Stage.offer => _offer(copy),
        _Stage.confirm => _confirm(context, copy),
        _Stage.progress => _progress(copy, progress),
      },
      actions: switch (_stage) {
        _Stage.offer => [
          TextButton(
            key: const ValueKey('model-offer-not-now'),
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(copy.notNow),
          ),
          FilledButton(
            key: const ValueKey('model-offer-download'),
            onPressed: () {
              if (_controller.needsConfirmation(widget.model)) {
                setState(() => _stage = _Stage.confirm);
              } else {
                unawaited(_download());
              }
            },
            child: Text(copy.download),
          ),
        ],
        _Stage.confirm => [
          TextButton(
            key: const ValueKey('model-confirm-cancel'),
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(copy.cancel),
          ),
          FilledButton(
            key: const ValueKey('model-confirm-download'),
            onPressed: () => unawaited(_download()),
            child: Text(copy.download),
          ),
        ],
        _Stage.progress when failure != null => [
          TextButton(
            key: const ValueKey('model-failed-close'),
            onPressed: _close,
            child: Text(copy.cancel),
          ),
          FilledButton(
            key: const ValueKey('model-retry'),
            onPressed: () => unawaited(_download()),
            child: Text(copy.tryAgain),
          ),
        ],
        _Stage.progress => [
          TextButton(
            key: const ValueKey('model-download-cancel'),
            onPressed: () => unawaited(_cancel()),
            child: Text(copy.cancel),
          ),
        ],
      },
    );
  }

  Widget _licence(ModelDownloadCopy copy) => TextButton(
    onPressed: () =>
        unawaited(widget.openLink(Uri.parse(widget.model.licenceUrl))),
    child: Text(copy.licenceLine(widget.model.licenceName)),
  );

  Widget _offer(ModelDownloadCopy copy) {
    final model = widget.model;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(model.displayName),
        Text(copy.offerBody(formatModelSize(model.downloadSizeBytes))),
        Text(
          copy.requirements(
            formatModelSize(model.hardLimits.storageNeededBytes),
            formatModelSize(
              _memoryInUse(
                model,
                ref.watch(deviceProfileProvider).value?.deviceClass,
              ),
            ),
          ),
        ),
        _licence(copy),
        Text(copy.wifiAdvice),
      ],
    );
  }

  Widget _confirm(BuildContext context, ModelDownloadCopy copy) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          copy.offerBody(formatModelSize(widget.model.downloadSizeBytes)),
        ),
        _licence(copy),
        Text(copy.wifiAdvice),
        const SizedBox(height: 8),
        // BR4.2: a warning that cannot be overlooked.
        Container(
          key: const ValueKey('model-connection-warning'),
          padding: const EdgeInsets.all(12),
          color: colors.errorContainer,
          child: Row(
            children: [
              Icon(Icons.warning_amber, color: colors.onErrorContainer),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  copy.connectionWarning,
                  style: TextStyle(color: colors.onErrorContainer),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _progress(ModelDownloadCopy copy, InstallProgress? progress) {
    final failure = progress?.failure;
    if (failure != null) {
      return Text(switch (failure) {
        InstallFailure.network => copy.failedNetwork,
        InstallFailure.integrity => copy.failedIntegrity,
        InstallFailure.notEnoughStorage => copy.failedStorage(
          formatModelSize(widget.model.hardLimits.storageNeededBytes),
        ),
        InstallFailure.unsafeArchive ||
        InstallFailure.cancelled => copy.failedGeneric,
      });
    }
    final phase = progress?.phase ?? InstallPhase.waiting;
    // Only the download has a measurable fraction.
    final fraction =
        phase == InstallPhase.downloading && progress!.totalBytes > 0
        ? (progress.receivedBytes / progress.totalBytes).clamp(0, 1).toDouble()
        : null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(switch (phase) {
          InstallPhase.waiting || InstallPhase.downloading => copy.downloading,
          InstallPhase.verifying => copy.verifying,
          InstallPhase.extracting => copy.extracting,
          InstallPhase.done => copy.done,
          InstallPhase.failed => copy.failedGeneric,
        }),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: fraction),
        if (fraction != null) Text(copy.percent((fraction * 100).floor())),
      ],
    );
  }
}
