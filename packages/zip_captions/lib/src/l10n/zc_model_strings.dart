import 'package:zip_captions/src/l10n/zc_strings.dart';

/// The copy of the speech model, its engine choice and its notices (Unit 15).
extension ZcModelStrings on ZcStrings {
  String _filled(String key, Map<String, Object> placeholders) {
    var text = copy(key);
    for (final entry in placeholders.entries) {
      text = text.replaceAll('{${entry.key}}', '${entry.value}');
    }
    return text;
  }

  /// Title of the model offer.
  String get modelOfferTitle => copy('modelOfferTitle');

  /// Body of the model offer.
  String modelOfferBody(String size) =>
      _filled('modelOfferBody', {'size': size});

  /// Free space and memory the model needs.
  String modelOfferRequirements(String storage, String memory) => _filled(
    'modelOfferRequirements',
    {'storage': storage, 'memory': memory},
  );

  /// Wi-Fi advice.
  String get modelOfferWifiAdvice => copy('modelOfferWifiAdvice');

  /// The prominent mobile-data warning.
  String get modelOfferConnectionWarning => copy('modelOfferConnectionWarning');

  /// The licence line.
  String modelLicenceLine(String licenceName) =>
      _filled('modelLicenceLine', {'licenceName': licenceName});

  /// Declines the offer.
  String get modelNotNow => copy('modelNotNow');

  /// Starts a download.
  String get modelDownload => copy('modelDownload');

  /// Cancels.
  String get modelCancel => copy('modelCancel');

  /// Phase: downloading.
  String get modelPhaseDownloading => copy('modelPhaseDownloading');

  /// Phase: checking.
  String get modelPhaseVerifying => copy('modelPhaseVerifying');

  /// Phase: installing.
  String get modelPhaseExtracting => copy('modelPhaseExtracting');

  /// A percentage.
  String modelPercent(int percent) =>
      _filled('modelPercent', {'percent': percent});

  /// The download finished.
  String get modelDownloadDone => copy('modelDownloadDone');

  /// Failure: network.
  String get modelDownloadFailedNetwork => copy('modelDownloadFailedNetwork');

  /// Failure: integrity.
  String get modelDownloadFailedIntegrity =>
      copy('modelDownloadFailedIntegrity');

  /// Failure: storage.
  String modelDownloadFailedStorage(String size) =>
      _filled('modelDownloadFailedStorage', {'size': size});

  /// Failure: any other cause.
  String get modelDownloadFailedGeneric => copy('modelDownloadFailedGeneric');

  /// Retries a download.
  String get modelDownloadTryAgain => copy('modelDownloadTryAgain');

  /// Row state: not installed.
  String get modelStateNotInstalled => copy('modelStateNotInstalled');

  /// Row state: installed.
  String get modelStateInstalled => copy('modelStateInstalled');

  /// Row state: corrupt.
  String get modelStateCorrupt => copy('modelStateCorrupt');

  /// Removes a partial download.
  String get modelRemoveDownload => copy('modelRemoveDownload');

  /// Removes an installed model.
  String get modelRemove => copy('modelRemove');

  /// Why removal is disabled.
  String get modelRemoveInUse => copy('modelRemoveInUse');

  /// Verifies the files.
  String get modelCheck => copy('modelCheck');

  /// Check result: complete.
  String get modelCheckOk => copy('modelCheckOk');

  /// Check result: damaged.
  String get modelCheckCorrupt => copy('modelCheckCorrupt');

  /// Settings section for the engine.
  String get engineSettingTitle => copy('engineSettingTitle');

  /// Engine choice: automatic.
  String get engineAutomatic => copy('engineAutomatic');

  /// Engine choice: the platform recogniser.
  String get engineDeviceRecogniser => copy('engineDeviceRecogniser');

  /// Badge word for a fallback.
  String get engineFallbackSuffix => copy('engineFallbackSuffix');

  /// Badge of the engine in use.
  String engineInUse(String name) => _filled('engineInUse', {'name': name});

  /// A reason line, by its ARB [key], for the session [language].
  String reason(String key, String language) =>
      _filled(key, {'language': language});

  /// A model label, by its ARB [key].
  String modelLabel(
    String key, {
    String language = '',
    String size = '',
    String memory = '',
  }) => _filled(key, {'language': language, 'size': size, 'memory': memory});

  /// Notice: the model is ready for the next start.
  String get noticeModelReadyNextStart => copy('noticeModelReadyNextStart');

  /// Notice: the microphone was taken.
  String get noticeAudioInterrupted => copy('noticeAudioInterrupted');

  /// Notice: a fallback is in use.
  String get noticeFallbackInUse => copy('noticeFallbackInUse');

  /// Notice: the model is loading.
  String get noticePreparing => copy('noticePreparing');

  /// Notice: captions are behind.
  String get noticeBehind => copy('noticeBehind');

  /// Silence setting switch.
  String get silenceSettingTitle => copy('silenceSettingTitle');

  /// Silence setting field.
  String get silenceSettingMinutes => copy('silenceSettingMinutes');

  /// A start-outcome action, by its ARB [key].
  String action(String key) => copy(key);
}
