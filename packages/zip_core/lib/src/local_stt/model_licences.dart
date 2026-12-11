import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const String _assetKey = 'packages/zip_core/assets/licences/nemotron-3.5.md';

/// Adds the speech model's licence page to the app's licences screen
/// (NFR-U15-SEC-05). The page is read only when that screen is opened.
void registerModelLicences({Future<String> Function(String key)? read}) {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(
      const ['Nemotron 3.5 speech model'],
      await (read ?? rootBundle.loadString)(_assetKey),
    );
  });
}
