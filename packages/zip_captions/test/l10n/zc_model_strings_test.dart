import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_captions/src/l10n/zc_model_strings.dart';
import 'package:zip_captions/src/l10n/zc_strings.dart';
import 'package:zip_captions/src/widgets/speech_model_offer.dart';
import 'package:zip_core/zip_core.dart';

void main() {
  late ZcStrings strings;

  setUpAll(() {
    final decoded =
        jsonDecode(File('l10n/arb/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    strings = ZcStrings.fromMap({
      for (final entry in decoded.entries)
        if (entry.value is String) entry.key: entry.value as String,
    });
  });

  test('BR13.2: every speech model getter has its copy', () {
    final shown = [
      strings.modelOfferTitle,
      strings.modelOfferBody('1 MB'),
      strings.modelOfferRequirements('1 GB', '2 GB'),
      strings.modelOfferWifiAdvice,
      strings.modelOfferConnectionWarning,
      strings.modelLicenceLine('X'),
      strings.modelNotNow,
      strings.modelDownload,
      strings.modelCancel,
      strings.modelPhaseDownloading,
      strings.modelPhaseVerifying,
      strings.modelPhaseExtracting,
      strings.modelPercent(5),
      strings.modelDownloadDone,
      strings.modelDownloadFailedNetwork,
      strings.modelDownloadFailedIntegrity,
      strings.modelDownloadFailedStorage('1 GB'),
      strings.modelDownloadFailedGeneric,
      strings.modelDownloadTryAgain,
      strings.modelStateNotInstalled,
      strings.modelStateInstalled,
      strings.modelStateCorrupt,
      strings.modelRemoveDownload,
      strings.modelRemove,
      strings.modelRemoveInUse,
      strings.modelCheck,
      strings.modelCheckOk,
      strings.modelCheckCorrupt,
      strings.engineSettingTitle,
      strings.engineAutomatic,
      strings.engineDeviceRecogniser,
      strings.engineFallbackSuffix,
      strings.engineInUse('M'),
      strings.noticeModelReadyNextStart,
      strings.noticeAudioInterrupted,
      strings.noticeFallbackInUse,
      strings.noticePreparing,
      strings.noticeBehind,
      strings.silenceSettingTitle,
      strings.silenceSettingMinutes,
    ];
    for (final text in shown) {
      // A key that is missing comes back as the key, which has no space.
      if (!_oneWord.contains(text)) {
        expect(text, contains(' '), reason: text);
      }
      expect(text, isNot(contains('{')), reason: text);
    }
  });

  test('every reason and label the settings show has its copy', () {
    final copy = speechEngineCopy(strings);
    final shown = [
      for (final kind in ReasonKind.values) copy.reason(kind, 'French'),
      for (final tier in AccuracyTier.values) copy.accuracy(tier, 'French'),
      for (final tier in DelayTier.values) copy.delay(tier),
      copy.notYetTested('French'),
      copy.languageNotCovered('French'),
      copy.downloadSize('1 GB'),
      copy.memory('1 GB'),
    ];

    for (final text in shown) {
      expect(text, contains(' '), reason: text);
      expect(text, isNot(contains('{')), reason: text);
    }
  });
}

const _oneWord = {
  'Download',
  'Cancel',
  'Downloading',
  'Checking',
  'Installing',
  '5%',
  'Installed',
  'Remove',
  'Automatic',
  'fallback',
};
