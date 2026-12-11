import 'dart:async';
import 'dart:io';

import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/install_progress.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/install/install_worker.dart';
import 'package:zip_core/src/local_stt/install/model_downloader.dart';
import 'package:zip_core/src/local_stt/install/model_store.dart';
import 'package:zip_core/src/local_stt/install/readiness_checker.dart';
import 'package:zip_core/src/local_stt/local_stt_log.dart';

/// Reports an install as it goes.
typedef InstallListener = void Function(InstallProgress progress);

/// Installs and removes models (functional specification section 3).
///
/// The state is kept by the files, so it survives a restart: a manifest means
/// installed and a partial archive means paused.
class ModelInstaller {
  /// Creates a [ModelInstaller]. [isInUse] says whether a session holds a
  /// model; [excludeFromBackup] is applied to the model directory (BR4.8).
  ModelInstaller({
    required ModelStore store,
    required ModelDownloader downloader,
    bool Function(String modelId)? isInUse,
    Future<void> Function(Directory root)? excludeFromBackup,
  }) : _store = store,
       _downloader = downloader,
       _isInUse = isInUse ?? ((_) => false),
       _excludeFromBackup = excludeFromBackup;

  final ModelStore _store;
  final ModelDownloader _downloader;
  final bool Function(String) _isInUse;
  final Future<void> Function(Directory)? _excludeFromBackup;

  final Map<String, Future<InstallProgress>> _running = {};
  final Map<String, InstallPhase> _phases = {};
  final Set<String> _cancelled = {};

  /// The state of [model] now.
  InstallState stateOf(ModelEntry model) {
    switch (_phases[model.modelId]) {
      case InstallPhase.waiting || InstallPhase.downloading:
        return InstallState.downloading;
      case InstallPhase.verifying:
        return InstallState.verifying;
      case InstallPhase.extracting:
        return InstallState.extracting;
      case InstallPhase.done || InstallPhase.failed || null:
        break;
    }
    return switch (ReadinessChecker(_store).checkAtStart(model).status) {
      ReadinessStatus.ready => InstallState.installed,
      ReadinessStatus.corrupt => InstallState.corrupt,
      _ =>
        _store.downloadFile(model.modelId).existsSync()
            ? InstallState.paused
            : InstallState.absent,
    };
  }

  /// Downloads and installs [model]. A second call while one is running
  /// returns the first.
  Future<InstallProgress> install(
    ModelEntry model, {
    InstallListener? onProgress,
  }) =>
      _running[model.modelId] ??= _install(model, onProgress).whenComplete(() {
        // The removed value is this future; awaiting it would deadlock.
        unawaited(_running.remove(model.modelId));
        _phases.remove(model.modelId);
        _cancelled.remove(model.modelId);
      });

  /// Stops a running download, keeping the partial file (BR4.3).
  void cancel(String modelId) {
    if (_running.containsKey(modelId)) _cancelled.add(modelId);
  }

  /// Removes an installed model and any partial download. Refused while a
  /// session uses it or an install is unpacking it (BR4.10).
  bool remove(String modelId) {
    if (_isInUse(modelId) || _running.containsKey(modelId)) return false;
    final directory = _store.modelDirectory(modelId);
    if (directory.existsSync()) directory.deleteSync(recursive: true);
    _store.removeDownload(modelId);
    return true;
  }

  /// Removes what an earlier run left behind (BR4.8): unpack directories,
  /// temporary tars and downloads that can no longer be resumed.
  void cleanUpAtLaunch(List<ModelEntry> models) {
    if (!_store.root.existsSync()) return;
    final versions = {
      for (final model in models) model.modelId: model.modelVersion,
    };
    for (final entry in _store.root.listSync(followLinks: false)) {
      final name = entry.uri.pathSegments.lastWhere((part) => part.isNotEmpty);
      if (name.endsWith('.tmp') || name.endsWith('.tar')) {
        if (!_running.containsKey(name.substring(0, name.length - 4))) {
          entry.deleteSync(recursive: true);
        }
      } else if (name.endsWith('.download')) {
        final modelId = name.substring(0, name.length - '.download'.length);
        final version = versions[modelId];
        if (version == null || _store.readDownloadVersion(modelId) != version) {
          _store.removeDownload(modelId);
        }
      }
    }
  }

  Future<InstallProgress> _install(
    ModelEntry model,
    InstallListener? onProgress,
  ) async {
    final modelId = model.modelId;
    var received = 0;

    InstallProgress report(InstallPhase phase, [InstallFailure? failure]) {
      _phases[modelId] = phase;
      final progress = InstallProgress(
        modelId: modelId,
        phase: phase,
        receivedBytes: received,
        totalBytes: model.downloadSizeBytes,
        failure: failure,
      );
      onProgress?.call(progress);
      return progress;
    }

    InstallProgress fail(InstallFailure failure) {
      localSttLog(
        LocalSttEvent.installFailed,
        fields: {LocalSttField.kind: LogValue.kind(failure)},
      );
      return report(InstallPhase.failed, failure);
    }

    report(InstallPhase.waiting);
    try {
      // A damaged or outdated install is removed before downloading again,
      // which also frees its space.
      final directory = _store.modelDirectory(modelId);
      if (directory.existsSync() &&
          ReadinessChecker(_store).checkAtStart(model).status !=
              ReadinessStatus.ready) {
        directory.deleteSync(recursive: true);
      }
      _store.root.createSync(recursive: true);
      await _excludeFromBackup?.call(_store.root);
      report(InstallPhase.downloading);
      await _downloader.download(
        model,
        isCancelled: () => _cancelled.contains(modelId),
        onProgress: (bytes) {
          received = bytes;
          report(InstallPhase.downloading);
        },
      );
    } on DownloadException catch (error) {
      return fail(switch (error.failure) {
        DownloadFailure.network => InstallFailure.network,
        DownloadFailure.integrity => InstallFailure.integrity,
        DownloadFailure.notEnoughStorage => InstallFailure.notEnoughStorage,
        DownloadFailure.cancelled => InstallFailure.cancelled,
      });
    } on Object {
      // Nothing about the error is carried (BR5.5); the install must end.
      return fail(InstallFailure.network);
    }

    // A cancel after the download keeps the archive, as one during it does.
    if (_cancelled.contains(modelId)) return fail(InstallFailure.cancelled);
    try {
      report(InstallPhase.verifying);
      final digest = model.archiveSha256;
      if (digest != null &&
          !await matchesDigest(_store.downloadFile(modelId).path, digest)) {
        _store.removeDownload(modelId);
        return fail(InstallFailure.integrity);
      }
      if (_cancelled.contains(modelId)) return fail(InstallFailure.cancelled);

      report(InstallPhase.extracting);
      final failure = await unpackModel(_store.root.path, model);
      // A full disk keeps what is left, so that a retry may not fetch again.
      if (failure != InstallFailure.notEnoughStorage) {
        _store.removeDownload(modelId);
      }
      if (failure != null) return fail(failure);
    } on Object {
      return fail(InstallFailure.unsafeArchive);
    }
    localSttLog(LocalSttEvent.installStep);
    return report(InstallPhase.done);
  }
}
