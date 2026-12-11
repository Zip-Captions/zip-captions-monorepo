/// Constants for model downloads.
abstract final class CatalogConstants {
  /// Download size threshold in bytes above which user confirmation
  /// is required before starting a download (USA-U2.1).
  static const int downloadConfirmationThresholdBytes = 100 * 1024 * 1024;
}
