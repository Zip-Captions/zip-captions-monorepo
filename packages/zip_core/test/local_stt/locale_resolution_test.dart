import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/selection/locale_resolution.dart';

import '../helpers/local_stt_generators.dart';
import '../helpers/pbt.dart';

class _Case {
  _Case(this.model, this.locale);

  final ModelEntry model;
  final String locale;
}

void main() {
  final locales = [
    'en-US',
    'en-CA',
    'en_gb',
    'FR-ca',
    'fr',
    'de-AT',
    'es-419',
    'ja-JP',
    '',
  ];

  Glados<_Case>(
    (r) => _Case(genModelEntry(r, modelId: 'm'), pick(r, locales)),
  ).test(
    'TP-4: resolving is idempotent, case blind and yields a model tag',
    (value) {
      final tag = resolveModelTag(value.model, value.locale);

      expect(
        resolveModelTag(
          value.model,
          value.locale.toUpperCase().replaceAll('-', '_'),
        ),
        tag,
      );
      if (tag != null) {
        expect(resolveModelTag(value.model, tag), tag);
        expect(
          [
            for (final language in value.model.languages)
              for (final locale in language.locales) locale.modelTag,
          ],
          contains(tag),
        );
      }
    },
  );

  const model = LanguageCoverage(
    languageCode: 'en',
    defaultModelTag: 'en-US',
    locales: [
      LocaleMapping(appLocaleId: 'en-US', modelTag: 'en-US'),
      LocaleMapping(appLocaleId: 'en-GB', modelTag: 'en-GB'),
      LocaleMapping(appLocaleId: 'en-CA', modelTag: 'en-US'),
    ],
  );

  test('BR7.1: mapping, language default and not covered', () {
    final entry = genModelEntry(Random(1), modelId: 'm').copyWith(
      languages: [model],
    );

    expect(resolveModelTag(entry, 'en_ca'), 'en-US');
    expect(resolveModelTag(entry, 'en-GB'), 'en-GB');
    expect(resolveModelTag(entry, 'en-AU'), 'en-US');
    expect(resolveModelTag(entry, 'fr-CA'), isNull);
    expect(resolveModelTag(entry, ''), isNull);
  });
}
