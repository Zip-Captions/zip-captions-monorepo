import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/install_manifest.dart';
import 'package:zip_core/src/local_stt/install/install_progress.dart';
import 'package:zip_core/src/local_stt/install/model_store.dart';
import 'package:zip_core/src/local_stt/install/safe_extractor.dart';
import 'package:zip_core/src/local_stt/local_stt_constants.dart';

/// Whether the file at [path] has the digest [expected], on another isolate.
Future<bool> matchesDigest(String path, String expected) => Isolate.run(
  () async =>
      '${await sha256.bind(File(path).openRead()).first}' ==
      expected.toLowerCase(),
);

/// Unpacks the downloaded archive of [model] into its directory, writing the
/// manifest last and renaming (BR4.6, BR4.7). Returns the failure, if any.
Future<InstallFailure?> unpackModel(String rootPath, ModelEntry model) {
  final modelId = model.modelId;
  final version = model.modelVersion;
  final maxBytes = (model.unpackedSizeBytes * unpackedSizeCapFactor).floor();
  final required = [
    model.files.encoder,
    model.files.decoder,
    model.files.joiner,
    model.files.tokens,
  ];
  return Isolate.run(
    () => _unpack(rootPath, modelId, version, maxBytes, required),
  );
}

InstallFailure? _unpack(
  String rootPath,
  String modelId,
  String version,
  int maxBytes,
  List<String> required,
) {
  final store = ModelStore(Directory(rootPath));
  final temporary = store.temporaryDirectory(modelId);
  try {
    if (temporary.existsSync()) temporary.deleteSync(recursive: true);
    final files = extractModelArchive(
      archivePath: store.downloadFile(modelId).path,
      tarPath: store.tarFile(modelId).path,
      outputPath: temporary.path,
      maxBytes: maxBytes,
    );
    final names = {for (final file in files) file.relativePath};
    if (!required.every(names.contains)) {
      return InstallFailure.unsafeArchive;
    }
    store.writeManifest(
      temporary,
      InstallManifest(
        modelId: modelId,
        modelVersion: version,
        files: files,
      ),
    );
    final target = store.modelDirectory(modelId);
    if (target.existsSync()) target.deleteSync(recursive: true);
    temporary.renameSync(target.path);
    return null;
  } on ExtractionException catch (error) {
    return error.failure == ExtractionFailure.notEnoughStorage
        ? InstallFailure.notEnoughStorage
        : InstallFailure.unsafeArchive;
  } on FileSystemException catch (error) {
    return isDiskFull(error)
        ? InstallFailure.notEnoughStorage
        : InstallFailure.unsafeArchive;
  } finally {
    if (temporary.existsSync()) temporary.deleteSync(recursive: true);
  }
}
