import 'package:zip_core/src/local_stt/selection/locale_resolution.dart';

const _names = {
  'ar': 'Arabic',
  'bg': 'Bulgarian',
  'cs': 'Czech',
  'da': 'Danish',
  'de': 'German',
  'en': 'English',
  'es': 'Spanish',
  'et': 'Estonian',
  'fi': 'Finnish',
  'fr': 'French',
  'hi': 'Hindi',
  'hr': 'Croatian',
  'hu': 'Hungarian',
  'it': 'Italian',
  'ja': 'Japanese',
  'ko': 'Korean',
  'nb': 'Norwegian',
  'nl': 'Dutch',
  'no': 'Norwegian',
  'pl': 'Polish',
  'pt': 'Portuguese',
  'ro': 'Romanian',
  'ru': 'Russian',
  'sk': 'Slovak',
  'sv': 'Swedish',
  'tr': 'Turkish',
  'uk': 'Ukrainian',
  'vi': 'Vietnamese',
  'zh': 'Chinese',
};

/// The English name of the language of [localeId], for the copy that names it.
/// A language without a name here is shown as its code.
String languageDisplayName(String localeId) {
  final code = languageOf(localeId);
  return _names[code] ?? code;
}
