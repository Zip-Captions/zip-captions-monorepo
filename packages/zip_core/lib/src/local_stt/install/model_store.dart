import 'dart:io';

import 'package:zip_core/src/local_stt/install/install_manifest.dart';

/// The layout of the model directory (BR4.8). One directory per model.
class ModelStore {
  /// Creates a [ModelStore] under [root], an app-private directory.
  const ModelStore(this.root);

  /// The directory holding every model.
  final Directory root;

  /// Where [modelId] is installed.
  Directory modelDirectory(String modelId) =>
      Directory('${root.path}/$modelId');

  /// Where [modelId] is unpacked before it is renamed into place.
  Directory temporaryDirectory(String modelId) =>
      Directory('${root.path}/$modelId.tmp');

  /// The decompressed archive, present only during an unpack.
  File tarFile(String modelId) => File('${root.path}/$modelId.tar');

  /// The archive of [modelId], partial or complete.
  File downloadFile(String modelId) => File('${root.path}/$modelId.download');

  File _versionFile(String modelId) =>
      File('${root.path}/$modelId.download.version');

  /// The model version the partial archive belongs to.
  String? readDownloadVersion(String modelId) {
    try {
      return _versionFile(modelId).readAsStringSync();
    } on FileSystemException {
      return null;
    }
  }

  /// Records the version of the partial archive.
  void writeDownloadVersion(String modelId, String version) {
    root.createSync(recursive: true);
    _versionFile(modelId).writeAsStringSync(version, flush: true);
  }

  /// Removes the partial or complete archive (BR4.3).
  void removeDownload(String modelId) {
    for (final file in [downloadFile(modelId), _versionFile(modelId)]) {
      if (file.existsSync()) file.deleteSync();
    }
  }

  /// Present when [modelId]'s files failed verification.
  File corruptMarker(String modelId) =>
      File('${modelDirectory(modelId).path}/corrupt');

  /// Remembers that [modelId] failed verification (BR5.3), until it is
  /// downloaded again.
  void markCorrupt(String modelId) {
    if (modelDirectory(modelId).existsSync()) {
      corruptMarker(modelId).writeAsStringSync('');
    }
  }

  /// The manifest in [directory], or `null` when absent or unreadable.
  InstallManifest? readManifest(Directory directory) {
    try {
      return InstallManifest.tryParse(
        File('${directory.path}/$manifestFileName').readAsStringSync(),
      );
    } on FileSystemException {
      return null;
    }
  }

  /// Writes [manifest] into [directory].
  void writeManifest(Directory directory, InstallManifest manifest) {
    File(
      '${directory.path}/$manifestFileName',
    ).writeAsStringSync(manifest.encode(), flush: true);
  }
}
