// Generators for the local speech engine's property tests (PBT-07).
import 'dart:math';

import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';

import 'pbt.dart';

T pick<T>(Random r, List<T> values) => values[r.nextInt(values.length)];

Set<T> nonEmptySubset<T>(Random r, List<T> values) {
  final chosen = {
    for (final value in values)
      if (r.nextBool()) value,
  };
  return chosen.isEmpty ? {pick(r, values)} : chosen;
}

const languagePool = <String, List<String>>{
  'en': ['en-US', 'en-GB'],
  'fr': ['fr-FR', 'fr-CA'],
  'de': ['de-DE'],
  'es': ['es-ES'],
};

LanguageCoverage genCoverage(Random r, String code) {
  final tags = languagePool[code]!;
  return LanguageCoverage(
    languageCode: code,
    defaultModelTag: tags.first,
    locales: [
      for (final tag in tags) LocaleMapping(appLocaleId: tag, modelTag: tag),
    ],
  );
}

Measurement genMeasurement(Random r, String language, String deviceClass) =>
    Measurement(
      languageCode: language,
      deviceClass: deviceClass,
      wordErrorRate: r.nextInt(50) / 100,
      captionDelayP90Ms: 100 + r.nextInt(3000),
      realTimeFactor: (1 + r.nextInt(90)) / 100,
      peakMemoryBytes: (1 + r.nextInt(20)) * 100000000,
      measuredOn: '2026-12-09',
      testSet: 'generated',
      deviceNote: r.nextBool() ? 'generated device' : null,
    );

ModelEntry genModelEntry(Random r, {required String modelId}) {
  final languages = nonEmptySubset(r, languagePool.keys.toList()).toList();
  final platforms = nonEmptySubset(r, DevicePlatform.values);
  return ModelEntry(
    modelId: modelId,
    displayName: 'Model $modelId',
    runtime: ModelRuntime.sherpaOnnx,
    modelVersion: '${r.nextInt(5)}',
    licenceName: 'Licence',
    licenceUrl: 'https://example.com/licence/$modelId',
    delivery: ModelDelivery.downloaded,
    downloadUrls: ['https://models.example.com/$modelId.tar.bz2'],
    downloadRedirectHosts: r.nextBool() ? ['cdn.example.com'] : [],
    downloadSizeBytes: 1 + r.nextInt(1000000),
    unpackedSizeBytes: 1 + r.nextInt(2000000),
    archiveSha256: r.nextBool()
        ? List.generate(64, (_) => pick(r, '0123456789abcdef'.split(''))).join()
        : null,
    files: const ModelFiles(
      encoder: 'm/encoder.onnx',
      decoder: 'm/decoder.onnx',
      joiner: 'm/joiner.onnx',
      tokens: 'm/tokens.txt',
    ),
    hardLimits: HardLimits(
      platforms: platforms,
      architectures: nonEmptySubset(r, [
        CpuArchitecture.arm64,
        CpuArchitecture.x64,
      ]),
      minOsByPlatform: {
        for (final platform in platforms) platform: '${r.nextInt(20)}.0',
      },
      minPhysicalMemoryBytes: r.nextInt(8) * 1000000000,
      storageNeededBytes: r.nextInt(2000000),
    ),
    languages: [for (final code in languages) genCoverage(r, code)],
    measurements: [
      for (final code in languages)
        if (r.nextBool()) genMeasurement(r, code, 'android-arm64'),
    ],
  );
}

Generator<CatalogDocument> get anyCatalog =>
    (r) => CatalogDocument(
      schemaVersion: catalogSchemaVersion,
      catalogVersion: '${r.nextInt(100)}',
      models: [
        for (var i = 0; i < 1 + r.nextInt(5); i++)
          genModelEntry(r, modelId: 'model_$i'),
      ],
    );
