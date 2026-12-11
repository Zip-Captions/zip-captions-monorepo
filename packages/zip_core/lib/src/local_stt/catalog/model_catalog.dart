import 'package:freezed_annotation/freezed_annotation.dart';

part 'model_catalog.freezed.dart';

/// The catalog schema version this app reads (BR2.8).
const int catalogSchemaVersion = 1;

/// A platform a model can run on.
enum DevicePlatform {
  /// Apple iOS.
  ios,

  /// Android.
  android,

  /// Apple macOS.
  macos,

  /// Microsoft Windows.
  windows,

  /// Linux.
  linux,
}

/// A processor architecture.
enum CpuArchitecture {
  /// 64-bit ARM.
  arm64('arm64'),

  /// 64-bit x86.
  x64('x86_64'),

  /// Anything else, for example 32-bit processors.
  other('other');

  const CpuArchitecture(this.wireName);

  /// The name used in the catalog file.
  final String wireName;
}

/// The runtime that loads a model.
enum ModelRuntime {
  /// sherpa-onnx.
  sherpaOnnx('sherpa-onnx');

  const ModelRuntime(this.wireName);

  /// The name used in the catalog file.
  final String wireName;
}

/// How a model reaches the device.
enum ModelDelivery {
  /// Downloaded after installation.
  downloaded,

  /// Shipped inside the app.
  bundled,
}

/// The one versioned list of local speech models (BR2.1).
@freezed
abstract class CatalogDocument with _$CatalogDocument {
  /// Creates a [CatalogDocument].
  const factory CatalogDocument({
    required int schemaVersion,
    required String catalogVersion,
    required List<ModelEntry> models,
  }) = _CatalogDocument;
}

/// One local speech model.
@freezed
abstract class ModelEntry with _$ModelEntry {
  /// Creates a [ModelEntry].
  const factory ModelEntry({
    required String modelId,
    required String displayName,
    required ModelRuntime runtime,
    required String modelVersion,
    required String licenceName,
    required String licenceUrl,
    required ModelDelivery delivery,
    required List<String> downloadUrls,
    required List<String> downloadRedirectHosts,
    required int downloadSizeBytes,
    required int unpackedSizeBytes,
    required ModelFiles files,
    required HardLimits hardLimits,
    required List<LanguageCoverage> languages,
    required List<Measurement> measurements,
    String? archiveSha256,
  }) = _ModelEntry;

  const ModelEntry._();

  /// The only hosts a download of this model may contact.
  Set<String> get allowedDownloadHosts => {
    for (final url in downloadUrls) Uri.parse(url).host,
    ...downloadRedirectHosts,
  };
}

/// The files the engine loads, as paths inside the model directory.
@freezed
abstract class ModelFiles with _$ModelFiles {
  /// Creates a [ModelFiles].
  const factory ModelFiles({
    required String encoder,
    required String decoder,
    required String joiner,
    required String tokens,
  }) = _ModelFiles;
}

/// What a device must have for a model to be offered (BR2.4).
@freezed
abstract class HardLimits with _$HardLimits {
  /// Creates a [HardLimits].
  const factory HardLimits({
    required Set<DevicePlatform> platforms,
    required Set<CpuArchitecture> architectures,
    required Map<DevicePlatform, String> minOsByPlatform,
    required int minPhysicalMemoryBytes,
    required int storageNeededBytes,
  }) = _HardLimits;
}

/// One language a model recognises, with the app locales that map to it.
@freezed
abstract class LanguageCoverage with _$LanguageCoverage {
  /// Creates a [LanguageCoverage].
  const factory LanguageCoverage({
    required String languageCode,
    required String defaultModelTag,
    required List<LocaleMapping> locales,
  }) = _LanguageCoverage;
}

/// An app locale and the model tag used for it.
@freezed
abstract class LocaleMapping with _$LocaleMapping {
  /// Creates a [LocaleMapping].
  const factory LocaleMapping({
    required String appLocaleId,
    required String modelTag,
  }) = _LocaleMapping;
}

/// A measured result for one language on one device class (BR2.6).
@freezed
abstract class Measurement with _$Measurement {
  /// Creates a [Measurement].
  const factory Measurement({
    required String languageCode,
    required String deviceClass,
    required double wordErrorRate,
    required int captionDelayP90Ms,
    required double realTimeFactor,
    required int peakMemoryBytes,
    required String measuredOn,
    required String testSet,
    String? deviceNote,
  }) = _Measurement;
}
