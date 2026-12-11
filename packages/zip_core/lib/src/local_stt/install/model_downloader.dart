import 'dart:io';

import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/download_transport.dart';
import 'package:zip_core/src/local_stt/install/model_store.dart';
import 'package:zip_core/src/local_stt/install/safe_extractor.dart';
import 'package:zip_core/src/local_stt/local_stt_log.dart';

/// Why a download stopped.
enum DownloadFailure {
  /// The server could not be reached or answered wrongly.
  network,

  /// The bytes do not match the catalog.
  integrity,

  /// The disk filled up.
  notEnoughStorage,

  /// The user stopped it.
  cancelled,
}

/// A download stopped. It carries no address (BR5.5).
class DownloadException implements Exception {
  /// Creates a [DownloadException].
  const DownloadException(this.failure);

  /// Why.
  final DownloadFailure failure;

  @override
  String toString() => 'DownloadException(${failure.name})';
}

const int _maxRedirects = 5;

/// Fetches a model archive into the store (BR4.3, BR4.4).
class ModelDownloader {
  /// Creates a [ModelDownloader].
  const ModelDownloader(this._transport, this._store);

  final DownloadTransport _transport;
  final ModelStore _store;

  /// Downloads [model], resuming a partial file of the same version.
  ///
  /// [onProgress] gets the bytes held so far. A cancelled or broken download
  /// keeps what it has.
  Future<File> download(
    ModelEntry model, {
    void Function(int receivedBytes)? onProgress,
    bool Function()? isCancelled,
  }) async {
    final file = _store.downloadFile(model.modelId);
    try {
      if (file.existsSync() &&
          (_store.readDownloadVersion(model.modelId) != model.modelVersion ||
              file.lengthSync() > model.downloadSizeBytes)) {
        _store.removeDownload(model.modelId);
      }
      file.parent.createSync(recursive: true);
      _store.writeDownloadVersion(model.modelId, model.modelVersion);

      if (_length(file) == model.downloadSizeBytes) {
        onProgress?.call(model.downloadSizeBytes);
        return file;
      }
      var failure = DownloadFailure.network;
      for (final url in model.downloadUrls) {
        try {
          await _fetch(
            Uri.parse(url),
            model,
            file,
            onProgress,
            isCancelled,
          );
          return file;
        } on DownloadException catch (error) {
          if (error.failure != DownloadFailure.network) rethrow;
          failure = error.failure;
        } on DownloadTransportException {
          failure = DownloadFailure.network;
        }
      }
      throw DownloadException(failure);
    } on FileSystemException catch (error) {
      if (!isDiskFull(error)) rethrow;
      _store.removeDownload(model.modelId);
      throw const DownloadException(DownloadFailure.notEnoughStorage);
    }
  }

  static int _length(File file) => file.existsSync() ? file.lengthSync() : 0;

  Future<void> _fetch(
    Uri url,
    ModelEntry model,
    File file,
    void Function(int)? onProgress,
    bool Function()? isCancelled,
  ) async {
    var target = url;
    var rangeRetried = false;
    var redirects = 0;
    while (true) {
      if (target.scheme != 'https' ||
          !model.allowedDownloadHosts.contains(target.host)) {
        localSttLog(LocalSttEvent.downloadRejected);
        throw const DownloadException(DownloadFailure.network);
      }
      final start = _length(file);
      final response = await _transport(target, startByte: start);
      final status = response.status;

      if (const {301, 302, 303, 307, 308}.contains(status)) {
        await _discard(response);
        final location = response.location;
        if (location == null || ++redirects > _maxRedirects) break;
        try {
          target = target.resolve(location);
        } on FormatException {
          // It would carry the address (BR5.5).
          break;
        }
        continue;
      }
      if (status == 416 && !rangeRetried) {
        await _discard(response);
        rangeRetried = true;
        file.deleteSync();
        continue;
      }
      final resumed = status == 206 && start > 0;
      final body = response.body;
      if (body == null || (status != 200 && !resumed)) {
        await _discard(response);
        break;
      }

      var received = resumed ? start : 0;
      final out = file.openSync(
        mode: resumed ? FileMode.append : FileMode.write,
      );
      try {
        await for (final chunk in body) {
          if (isCancelled?.call() ?? false) {
            throw const DownloadException(DownloadFailure.cancelled);
          }
          received += chunk.length;
          if (received > model.downloadSizeBytes) {
            out.closeSync();
            _store.removeDownload(model.modelId);
            throw const DownloadException(DownloadFailure.integrity);
          }
          out.writeFromSync(chunk);
          onProgress?.call(received);
        }
      } on FileSystemException {
        rethrow;
      } on DownloadException {
        rethrow;
      } on Object {
        throw const DownloadTransportException();
      } finally {
        try {
          out.closeSync();
        } on FileSystemException {
          // Already closed, or the disk is full and reported above.
        }
      }
      if (received < model.downloadSizeBytes) break;
      return;
    }
    throw const DownloadException(DownloadFailure.network);
  }

  static Future<void> _discard(DownloadResponse response) async {
    await response.body?.listen((_) {}).cancel();
  }
}
