import 'package:flutter/services.dart';
import 'package:zip_core/src/local_stt/catalog/catalog_codec.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/local_stt_log.dart';

/// Where the one catalog file is bundled (BR2.1).
const String catalogAssetKey = 'packages/zip_core/assets/models/catalog.json';

/// Loads the bundled catalog. Never throws and never uses the network.
///
/// A file that cannot be read or fails validation yields a catalog with no
/// models, so no local model is offered (BR2.1, SECURITY-15).
Future<CatalogDocument> loadBundledCatalog({
  Future<String> Function(String key)? read,
}) async {
  CatalogParseResult result;
  try {
    result = parseCatalog(
      await (read ?? rootBundle.loadString)(
        catalogAssetKey,
      ),
    );
  } on Object {
    result = const CatalogParseResult(null);
  }
  if (result.droppedEntries > 0) {
    localSttLog(
      LocalSttEvent.catalogEntryDropped,
      fields: {LocalSttField.count: LogValue.number(result.droppedEntries)},
    );
  }
  final document = result.document;
  if (document != null) return document;
  localSttLog(LocalSttEvent.catalogInvalid);
  return const CatalogDocument(
    schemaVersion: catalogSchemaVersion,
    catalogVersion: 'none',
    models: [],
  );
}
