import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/catalog_repository.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ModelEntry model;

  setUpAll(() async {
    final catalog = await loadBundledCatalog();
    model = catalog.models.single;
  });

  test('the bundled catalog parses with nothing dropped', () {
    expect(model.modelId, 'nemotron-3_5-streaming-560ms-int8');
    expect(model.runtime, ModelRuntime.sherpaOnnx);
  });

  test('BR2.3: the published digest and sizes are pinned', () {
    expect(
      model.archiveSha256,
      'c6bf5e0df765f9d5b43bc9e0536d4b4b3e7d40bdf5ecf13e45f134c51c05ae3a',
    );
    expect(model.downloadSizeBytes, 475271763);
    expect(model.unpackedSizeBytes, 684589056);
  });

  test('downloads may reach only GitHub and its asset host', () {
    expect(model.allowedDownloadHosts, {
      'github.com',
      'release-assets.githubusercontent.com',
    });
  });

  test('BR2.4: the memory floor is 3.5 GB on all five platforms', () {
    expect(model.hardLimits.minPhysicalMemoryBytes, 3500000000);
    expect(model.hardLimits.platforms, DevicePlatform.values.toSet());
  });

  test('BR2.5: en-CA maps to en-US and 32 locales map to themselves', () {
    final locales = {
      for (final language in model.languages)
        for (final locale in language.locales)
          locale.appLocaleId: locale.modelTag,
    };

    expect(locales['en-CA'], 'en-US');
    expect(
      locales.entries.where((e) => e.key == e.value),
      hasLength(32),
    );
  });

  test('BR2.6: English and French are measured on three device classes', () {
    expect(
      {
        for (final m in model.measurements)
          '${m.deviceClass}/${m.languageCode}',
      },
      {
        for (final device in ['android-arm64', 'ios-arm64', 'macos-arm64'])
          for (final language in ['en', 'fr']) '$device/$language',
      },
    );
  });

  test('BR2.1: a catalog that cannot be read offers no model', () async {
    final catalog = await loadBundledCatalog(
      read: (_) async => 'not a catalog',
    );

    expect(catalog.models, isEmpty);
  });

  test('BR2.1: a missing asset offers no model', () async {
    final catalog = await loadBundledCatalog(
      read: (_) async => throw StateError('missing'),
    );

    expect(catalog.models, isEmpty);
  });
}
