import 'dart:convert';

import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';

/// The outcome of reading a catalog.
class CatalogParseResult {
  /// Creates a [CatalogParseResult].
  const CatalogParseResult(this.document, {this.droppedEntries = 0});

  /// The catalog, or `null` when the file as a whole is not acceptable.
  final CatalogDocument? document;

  /// How many model entries failed validation and were left out (BR2.2).
  final int droppedEntries;
}

/// Thrown inside the codec for a value that fails validation.
class _Invalid implements Exception {
  const _Invalid();
}

final RegExp _modelId = RegExp(r'^[A-Za-z0-9_-]+$');
final RegExp _sha256 = RegExp(r'^[0-9a-f]{64}$');
final RegExp _host = RegExp(r'^[a-z0-9]([a-z0-9.-]*[a-z0-9])?$');

/// Parses and validates [source]. Never throws (SECURITY-15).
CatalogParseResult parseCatalog(String source) {
  try {
    final json = _map(jsonDecode(source));
    if (json['schemaVersion'] != catalogSchemaVersion) {
      return const CatalogParseResult(null);
    }
    final models = <ModelEntry>[];
    final ids = <String>{};
    var dropped = 0;
    for (final raw in _list(json['models'])) {
      try {
        final entry = _entry(_map(raw));
        if (!ids.add(entry.modelId)) throw const _Invalid();
        models.add(entry);
      } on Object {
        dropped++;
      }
    }
    return CatalogParseResult(
      CatalogDocument(
        schemaVersion: catalogSchemaVersion,
        catalogVersion: _text(json['catalogVersion']),
        models: models,
      ),
      droppedEntries: dropped,
    );
  } on Object {
    return const CatalogParseResult(null);
  }
}

ModelEntry _entry(Map<String, dynamic> json) {
  final modelId = _text(json['modelId']);
  _check(_modelId.hasMatch(modelId));
  final delivery = ModelDelivery.values.byName(_text(json['delivery']));
  final urls = [for (final url in _list(json['downloadUrls'])) _https(url)];
  _check(delivery != ModelDelivery.downloaded || urls.isNotEmpty);
  final redirectHosts = [
    for (final host in _list(json['downloadRedirectHosts'])) _text(host),
  ];
  _check(redirectHosts.every(_host.hasMatch));
  final digest = json['archiveSha256'];
  _check(digest == null || _sha256.hasMatch(_text(digest)));
  final files = _map(json['files']);
  final languages = [
    for (final raw in _list(json['languages'])) _language(_map(raw)),
  ];
  _check(languages.isNotEmpty);
  return ModelEntry(
    modelId: modelId,
    displayName: _text(json['displayName']),
    runtime: ModelRuntime.values.singleWhere(
      (runtime) => runtime.wireName == json['runtime'],
    ),
    modelVersion: _text(json['modelVersion']),
    licenceName: _text(json['licenceName']),
    licenceUrl: _https(json['licenceUrl']),
    delivery: delivery,
    downloadUrls: urls,
    downloadRedirectHosts: redirectHosts,
    downloadSizeBytes: _positive(json['downloadSizeBytes']),
    unpackedSizeBytes: _positive(json['unpackedSizeBytes']),
    archiveSha256: digest as String?,
    files: ModelFiles(
      encoder: _relativePath(files['encoder']),
      decoder: _relativePath(files['decoder']),
      joiner: _relativePath(files['joiner']),
      tokens: _relativePath(files['tokens']),
    ),
    hardLimits: _limits(_map(json['hardLimits'])),
    languages: languages,
    measurements: [
      for (final raw in _list(json['measurements'])) _measurement(_map(raw)),
    ],
  );
}

HardLimits _limits(Map<String, dynamic> json) => HardLimits(
  platforms: {
    for (final name in _list(json['platforms']))
      DevicePlatform.values.byName(_text(name)),
  },
  architectures: {
    for (final name in _list(json['architectures']))
      CpuArchitecture.values.singleWhere((a) => a.wireName == name),
  },
  minOsByPlatform: {
    for (final entry in _map(json['minOsByPlatform']).entries)
      DevicePlatform.values.byName(entry.key): _text(entry.value),
  },
  minPhysicalMemoryBytes: _nonNegative(json['minPhysicalMemoryBytes']),
  storageNeededBytes: _nonNegative(json['storageNeededBytes']),
);

LanguageCoverage _language(Map<String, dynamic> json) {
  final locales = [
    for (final raw in _list(json['locales']))
      LocaleMapping(
        appLocaleId: _text(_map(raw)['appLocaleId']),
        modelTag: _text(_map(raw)['modelTag']),
      ),
  ];
  final defaultTag = _text(json['defaultModelTag']);
  _check(locales.any((locale) => locale.modelTag == defaultTag));
  return LanguageCoverage(
    languageCode: _text(json['languageCode']),
    defaultModelTag: defaultTag,
    locales: locales,
  );
}

Measurement _measurement(Map<String, dynamic> json) => Measurement(
  languageCode: _text(json['languageCode']),
  deviceClass: _text(json['deviceClass']),
  wordErrorRate: _number(json['wordErrorRate']),
  captionDelayP90Ms: _nonNegative(json['captionDelayP90Ms']),
  realTimeFactor: _number(json['realTimeFactor']),
  peakMemoryBytes: _nonNegative(json['peakMemoryBytes']),
  measuredOn: _text(json['measuredOn']),
  testSet: _text(json['testSet']),
  deviceNote: json['deviceNote'] as String?,
);

void _check(bool condition) {
  if (!condition) throw const _Invalid();
}

Map<String, dynamic> _map(Object? value) => value! as Map<String, dynamic>;

List<dynamic> _list(Object? value) => value! as List<dynamic>;

String _text(Object? value) {
  final text = value! as String;
  _check(text.isNotEmpty);
  return text;
}

int _nonNegative(Object? value) {
  final number = value! as int;
  _check(number >= 0);
  return number;
}

int _positive(Object? value) {
  final number = value! as int;
  _check(number > 0);
  return number;
}

double _number(Object? value) {
  final number = (value! as num).toDouble();
  _check(number >= 0);
  return number;
}

String _https(Object? value) {
  final text = _text(value);
  final uri = Uri.parse(text);
  _check(uri.scheme == 'https' && uri.host.isNotEmpty);
  return text;
}

String _relativePath(Object? value) {
  final path = _text(value);
  _check(
    !path.startsWith('/') &&
        !path.contains(r'\') &&
        !path.split('/').any((part) => part.isEmpty || part == '..'),
  );
  return path;
}

/// Serialises [catalog] in the form [parseCatalog] reads.
String encodeCatalog(CatalogDocument catalog) => jsonEncode({
  'schemaVersion': catalog.schemaVersion,
  'catalogVersion': catalog.catalogVersion,
  'models': [
    for (final model in catalog.models)
      {
        'modelId': model.modelId,
        'displayName': model.displayName,
        'runtime': model.runtime.wireName,
        'modelVersion': model.modelVersion,
        'licenceName': model.licenceName,
        'licenceUrl': model.licenceUrl,
        'delivery': model.delivery.name,
        'downloadUrls': model.downloadUrls,
        'downloadRedirectHosts': model.downloadRedirectHosts,
        'downloadSizeBytes': model.downloadSizeBytes,
        'unpackedSizeBytes': model.unpackedSizeBytes,
        if (model.archiveSha256 != null) 'archiveSha256': model.archiveSha256,
        'files': {
          'encoder': model.files.encoder,
          'decoder': model.files.decoder,
          'joiner': model.files.joiner,
          'tokens': model.files.tokens,
        },
        'hardLimits': {
          'platforms': [
            for (final p in model.hardLimits.platforms) p.name,
          ],
          'architectures': [
            for (final a in model.hardLimits.architectures) a.wireName,
          ],
          'minOsByPlatform': {
            for (final e in model.hardLimits.minOsByPlatform.entries)
              e.key.name: e.value,
          },
          'minPhysicalMemoryBytes': model.hardLimits.minPhysicalMemoryBytes,
          'storageNeededBytes': model.hardLimits.storageNeededBytes,
        },
        'languages': [
          for (final language in model.languages)
            {
              'languageCode': language.languageCode,
              'defaultModelTag': language.defaultModelTag,
              'locales': [
                for (final locale in language.locales)
                  {
                    'appLocaleId': locale.appLocaleId,
                    'modelTag': locale.modelTag,
                  },
              ],
            },
        ],
        'measurements': [
          for (final m in model.measurements)
            {
              'languageCode': m.languageCode,
              'deviceClass': m.deviceClass,
              'wordErrorRate': m.wordErrorRate,
              'captionDelayP90Ms': m.captionDelayP90Ms,
              'realTimeFactor': m.realTimeFactor,
              'peakMemoryBytes': m.peakMemoryBytes,
              'measuredOn': m.measuredOn,
              'testSet': m.testSet,
              if (m.deviceNote != null) 'deviceNote': m.deviceNote,
            },
        ],
      },
  ],
});
