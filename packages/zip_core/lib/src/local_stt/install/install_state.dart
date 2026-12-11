/// A model's state on this device (functional specification section 3).
enum InstallState {
  /// Nothing is installed.
  absent,

  /// The archive is downloading.
  downloading,

  /// A partial download is kept for resuming.
  paused,

  /// The archive's digest is being checked.
  verifying,

  /// The archive is being unpacked.
  extracting,

  /// Installed, with a manifest.
  installed,

  /// A file is missing or differs from the manifest.
  corrupt,
}
