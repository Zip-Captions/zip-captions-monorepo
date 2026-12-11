import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';

/// Lower case with `-` as the separator, so `fr_CA` and `FR-ca` are equal.
String normalizeLocaleId(String localeId) =>
    localeId.replaceAll('_', '-').toLowerCase();

/// The language part of a locale or model tag, for example `fr`.
String languageOf(String localeId) =>
    normalizeLocaleId(localeId).split('-').first;

/// The model tag for [localeId], or `null` when [model] does not cover its
/// language (BR7.1, BR1.10).
///
/// An exact app locale wins, then the language's default tag.
String? resolveModelTag(ModelEntry model, String localeId) {
  final wanted = normalizeLocaleId(localeId);
  for (final language in model.languages) {
    for (final locale in language.locales) {
      if (normalizeLocaleId(locale.appLocaleId) == wanted) {
        return locale.modelTag;
      }
    }
  }
  final code = languageOf(localeId);
  for (final language in model.languages) {
    if (language.languageCode.toLowerCase() == code) {
      return language.defaultModelTag;
    }
  }
  return null;
}
