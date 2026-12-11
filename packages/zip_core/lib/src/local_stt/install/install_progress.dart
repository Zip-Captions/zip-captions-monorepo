import 'package:meta/meta.dart';

/// Where an install has got to.
enum InstallPhase {
  /// Not yet started.
  waiting,

  /// The archive is downloading.
  downloading,

  /// The archive's digest is being checked.
  verifying,

  /// The archive is being unpacked.
  extracting,

  /// Installed.
  done,

  /// Stopped; see the failure.
  failed,
}

/// Why an install stopped.
enum InstallFailure {
  /// The server could not be reached or answered wrongly.
  network,

  /// The bytes do not match the catalog.
  integrity,

  /// The archive is damaged or holds something that is not allowed.
  unsafeArchive,

  /// The disk filled up.
  notEnoughStorage,

  /// The user stopped it.
  cancelled,
}

/// A snapshot of one install.
@immutable
class InstallProgress {
  /// Creates an [InstallProgress].
  const InstallProgress({
    required this.modelId,
    required this.phase,
    required this.totalBytes,
    this.receivedBytes = 0,
    this.failure,
  });

  /// The model.
  final String modelId;

  /// The phase.
  final InstallPhase phase;

  /// Bytes of the archive held.
  final int receivedBytes;

  /// Size of the archive.
  final int totalBytes;

  /// Set when [phase] is failed.
  final InstallFailure? failure;

  @override
  bool operator ==(Object other) =>
      other is InstallProgress &&
      other.modelId == modelId &&
      other.phase == phase &&
      other.receivedBytes == receivedBytes &&
      other.totalBytes == totalBytes &&
      other.failure == failure;

  @override
  int get hashCode =>
      Object.hash(modelId, phase, receivedBytes, totalBytes, failure);
}
