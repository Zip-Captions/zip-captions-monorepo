import 'dart:convert';

import 'package:meta/meta.dart';

/// The manifest's file name inside a model directory.
const String manifestFileName = 'manifest.json';

/// One installed file, as recorded at install.
@immutable
class ExtractedFile {
  /// Creates an [ExtractedFile].
  const ExtractedFile({
    required this.relativePath,
    required this.sizeBytes,
    required this.sha256,
  });

  /// Path inside the model directory, with `/` separators.
  final String relativePath;

  /// Size on disk.
  final int sizeBytes;

  /// Lower-case hex digest.
  final String sha256;
}

/// What was installed for one model; written last (BR4.7).
@immutable
class InstallManifest {
  /// Creates an [InstallManifest].
  const InstallManifest({
    required this.modelId,
    required this.modelVersion,
    required this.files,
  });

  /// The model.
  final String modelId;

  /// The installed version.
  final String modelVersion;

  /// Every file of the archive.
  final List<ExtractedFile> files;

  /// The stored form.
  String encode() => jsonEncode({
    'modelId': modelId,
    'modelVersion': modelVersion,
    'files': [
      for (final file in files)
        {
          'path': file.relativePath,
          'sizeBytes': file.sizeBytes,
          'sha256': file.sha256,
        },
    ],
  });

  /// Reads a stored manifest, or `null` if it is not one.
  static InstallManifest? tryParse(String source) {
    try {
      final json = jsonDecode(source);
      if (json case {
        'modelId': final String modelId,
        'modelVersion': final String modelVersion,
        'files': final List<Object?> files,
      }) {
        return InstallManifest(
          modelId: modelId,
          modelVersion: modelVersion,
          files: [
            for (final file in files)
              if (file case {
                'path': final String path,
                'sizeBytes': final int size,
                'sha256': final String digest,
              })
                ExtractedFile(
                  relativePath: path,
                  sizeBytes: size,
                  sha256: digest,
                )
              else
                throw const FormatException('bad file'),
          ],
        );
      }
      return null;
    } on FormatException {
      return null;
    }
  }
}
