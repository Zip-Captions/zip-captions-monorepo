import 'dart:convert';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/catalog_codec.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';

import '../helpers/local_stt_generators.dart';
import '../helpers/pbt.dart';

Map<String, dynamic> _validJson() {
  final catalog = anyCatalog.call(_seeded());
  return jsonDecode(encodeCatalog(catalog)) as Map<String, dynamic>;
}

Random _seeded() => Random(7);

Map<String, dynamic> _firstModel(Map<String, dynamic> json) =>
    (json['models'] as List).first as Map<String, dynamic>;

CatalogParseResult _parseWith(
  void Function(Map<String, dynamic> model) change,
) {
  final json = _validJson();
  json['models'] = [_firstModel(json)];
  change(_firstModel(json));
  return parseCatalog(jsonEncode(json));
}

void main() {
  Glados(anyCatalog).test(
    'TP-5: a valid catalog survives serialising and parsing',
    (catalog) {
      final result = parseCatalog(encodeCatalog(catalog));

      expect(result.document, catalog);
      expect(result.droppedEntries, 0);
    },
  );

  Glados(anyCatalog).test('TP-5: an unknown schema version is rejected', (c) {
    final json = jsonDecode(encodeCatalog(c)) as Map<String, dynamic>
      ..['schemaVersion'] = catalogSchemaVersion + 1;

    expect(parseCatalog(jsonEncode(json)).document, isNull);
  });

  test('text that is not a catalog is rejected', () {
    for (final input in ['', 'x', '[]', '{}', '{"schemaVersion":1}']) {
      expect(parseCatalog(input).document, isNull, reason: input);
    }
  });

  final broken = <String, void Function(Map<String, dynamic>)>{
    'a non-https download address': (m) =>
        m['downloadUrls'] = ['http://models.example.com/a'],
    'no download address': (m) => m['downloadUrls'] = <String>[],
    'a non-https licence address': (m) =>
        m['licenceUrl'] = 'http://example.com',
    'a short digest': (m) => m['archiveSha256'] = 'abc',
    'a model id with a path': (m) => m['modelId'] = '../a',
    'an unknown runtime': (m) => m['runtime'] = 'other',
    'a redirect host with a path': (m) =>
        m['downloadRedirectHosts'] = ['example.com/x'],
    'a file outside the model directory': (m) =>
        (m['files'] as Map)['tokens'] = '../tokens.txt',
    'no language': (m) => m['languages'] = <Object>[],
    'a default tag no locale uses': (m) =>
        ((m['languages'] as List).first as Map)['defaultModelTag'] = 'xx-XX',
    'a missing size': (m) => m.remove('downloadSizeBytes'),
  };

  for (final entry in broken.entries) {
    test('BR2.2: an entry with ${entry.key} is dropped', () {
      final result = _parseWith(entry.value);

      expect(result.document!.models, isEmpty);
      expect(result.droppedEntries, 1);
    });
  }

  test('a repeated model id keeps the first entry only', () {
    final json = _validJson();
    json['models'] = [_firstModel(json), _firstModel(json)];

    final result = parseCatalog(jsonEncode(json));

    expect(result.document!.models, hasLength(1));
    expect(result.droppedEntries, 1);
  });

  test('the allowed download hosts are the address and redirect hosts', () {
    final result = _parseWith((m) {
      m['downloadUrls'] = ['https://a.example.com/x'];
      m['downloadRedirectHosts'] = ['b.example.com'];
    });

    expect(result.document!.models.single.allowedDownloadHosts, {
      'a.example.com',
      'b.example.com',
    });
  });
}
