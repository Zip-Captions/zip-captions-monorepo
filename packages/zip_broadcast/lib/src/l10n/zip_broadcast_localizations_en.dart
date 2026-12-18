// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'zip_broadcast_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ZipBroadcastLocalizationsEn extends ZipBroadcastLocalizations {
  ZipBroadcastLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Zip Broadcast';

  @override
  String get homePlaceholder => 'Tap Start to begin captioning';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get appearanceTextSize => 'Text size';

  @override
  String get appearanceTextSizeLabelXs => 'XS';

  @override
  String get appearanceTextSizeLabelSm => 'SM';

  @override
  String get appearanceTextSizeLabelMd => 'MD';

  @override
  String get appearanceTextSizeLabelLg => 'LG';

  @override
  String get appearanceTextSizeLabelXl => 'XL';

  @override
  String get appearanceTextSizeLabelXxl => 'XXL';

  @override
  String get appearanceFont => 'Font';

  @override
  String get appearanceScrollDirection => 'Scroll direction';

  @override
  String get appearanceNewAtBottom => '↑ New at bottom';

  @override
  String get appearanceNewAtTop => '↓ New at top';

  @override
  String get appearanceDarkTheme => 'Dark Theme';

  @override
  String get obsStatusConnected => 'Connected';

  @override
  String get obsStatusConnecting => 'Connecting…';

  @override
  String get obsStatusReconnecting => 'Reconnecting…';

  @override
  String get obsStatusError => 'Error';

  @override
  String get obsStatusDisconnected => 'Disconnected';

  @override
  String get obsNotConfigured => 'Test connection in Settings first';

  @override
  String get obsConnectionError =>
      'Could not connect to OBS. Check your settings and try again.';

  @override
  String get obsStatusDisabled => 'Disabled';

  @override
  String get homeStartBroadcast => 'Start Broadcast';

  @override
  String get homeOutputTargets => 'Output targets';

  @override
  String get homeNoAudioInputs => 'No audio inputs configured.';

  @override
  String get homeAudioInputs => 'Audio inputs';

  @override
  String get homeManage => 'Manage';

  @override
  String homeStatusSummary(int inputCount, int targetCount) {
    String _temp0 = intl.Intl.pluralLogic(
      inputCount,
      locale: localeName,
      other: '$inputCount inputs',
      one: '1 input',
    );
    String _temp1 = intl.Intl.pluralLogic(
      targetCount,
      locale: localeName,
      other: '$targetCount targets',
      one: '1 target',
    );
    return 'Ready · $_temp0 · $_temp1 active';
  }

  @override
  String get recordingPaused => 'Paused';

  @override
  String get recordingResume => 'Resume';

  @override
  String get recordingAppearance => 'Appearance';

  @override
  String recordingStartError(String error) {
    return 'Could not start broadcast: $error';
  }

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAppearanceSubtitle => 'Text size, font, scroll direction';

  @override
  String get settingsObs => 'OBS WebSocket';

  @override
  String get settingsOutputTargets => 'Output Targets';

  @override
  String get settingsAudioInputs => 'Audio Inputs';

  @override
  String get settingsTranscripts => 'Transcripts & Behaviour';

  @override
  String get settingsObsHost => 'Host';

  @override
  String get settingsObsPort => 'Port';

  @override
  String get settingsObsPassword => 'Password';

  @override
  String get settingsObsTestConnection => 'Test Connection';

  @override
  String get settingsObsConnectedSuccess => 'Connected successfully';

  @override
  String settingsObsConnectionFailed(String status) {
    return 'Connection failed ($status)';
  }

  @override
  String settingsObsStatus(String status) {
    return 'Status: $status';
  }

  @override
  String get settingsOnScreenCaptions => 'On-Screen Captions';

  @override
  String get settingsBrowserSource => 'Browser Source';

  @override
  String get settingsCaptionOverlay => 'Caption Overlay';

  @override
  String get settingsTranscriptsTarget => 'Transcripts';

  @override
  String get settingsManageAudioInputs => 'Manage Audio Inputs';

  @override
  String get settingsSaveTranscripts => 'Save Transcripts';

  @override
  String get settingsSaveTranscriptsNeedsLock =>
      'Requires a device password or biometrics to protect stored transcripts.';

  @override
  String get settingsSaveTranscriptsUnsupported =>
      'Transcripts are not saved on Linux, because device security cannot be checked.';

  @override
  String get settingsKeepScreenOn => 'Keep Screen On';

  @override
  String get settingsReleaseOnPause => 'Release on Pause';

  @override
  String get appTitleDefault => 'Zip Broadcast';

  @override
  String get appTitleBroadcast => 'Broadcast';

  @override
  String get appTitleSettings => 'Settings';

  @override
  String get appTitleHistory => 'History';

  @override
  String get appTitleAudioInputs => 'Audio Inputs';

  @override
  String browserSourceFailedToStart(String reason) {
    return 'Browser source failed to start: $reason';
  }

  @override
  String get audioSourceNoInputs => 'No audio inputs configured.';

  @override
  String get audioSourceAddInput => 'Add Audio Input';

  @override
  String get audioSourceLabel => 'Label';

  @override
  String get audioSourceLabelHint => 'e.g. Presenter';

  @override
  String get audioSourceColour => 'Colour';

  @override
  String audioSourceColourOption(int index) {
    return 'Colour $index';
  }

  @override
  String audioSourceInputPosition(int position) {
    return 'Input $position';
  }

  @override
  String get audioSourceRemoveTooltip => 'Remove';

  @override
  String get audioSourceDevice => 'Microphone';

  @override
  String get audioInputSharedMicrophone =>
      'Not captioning: another input may use this microphone. Choose a different microphone for each input.';

  @override
  String get audioSourceSystemDefault => 'System default';

  @override
  String get audioSourceDeviceUnavailable => 'Not connected';

  @override
  String get audioSourceOneInputOnly =>
      'This computer can open one microphone at a time. Only the first input will caption.';

  @override
  String get audioSourceNewInputName => 'New Input';

  @override
  String get statusPillObs => 'OBS';

  @override
  String get statusPillBrowserSource => 'Browser Source';

  @override
  String get statusPillOverlay => 'Overlay';

  @override
  String get recordingControlsPause => 'Pause';

  @override
  String get recordingControlsResume => 'Resume';

  @override
  String get recordingControlsStop => 'Stop';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get outputTargetsRemoteViewers => 'Remote Viewers';

  @override
  String get outputTargetsPhase2 => 'Phase 2';

  @override
  String get signInTitle => 'Sign in to broadcast';

  @override
  String get signInCopy =>
      'Signing in is only needed to broadcast to remote viewers over the internet. Local captioning, on-screen display and your other output targets all work fully signed out.';

  @override
  String get alphaNotAvailable => 'Not available in this alpha';

  @override
  String signInContinueWith(String providerLabel) {
    return 'Continue with $providerLabel';
  }

  @override
  String get signInAccountTitle => 'Your account';

  @override
  String get signInAccountStatus => 'Signed in · ready to broadcast remotely';

  @override
  String get signInAccountCopy =>
      'You\'re signed in for remote broadcasting. Local captioning and your other output targets don\'t require this account.';

  @override
  String get signInSignOut => 'Sign out';

  @override
  String get signInFailureAlert =>
      'Sign-in didn\'t complete. The provider didn\'t confirm your identity — check your connection and try again.';

  @override
  String get signInRetry => 'Try again';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsAccountSubtitle => 'Sign in for remote broadcasting';

  @override
  String get appTitleGoLive => 'Go Live';

  @override
  String get broadcastSignedOutTitle => 'Sign in to broadcast';

  @override
  String get broadcastSignedOutCopy =>
      'Sign in to broadcast to remote viewers over the internet, or go back to use your local output targets only.';

  @override
  String get broadcastSessionNameLabel => 'Session name';

  @override
  String get broadcastSessionNameErrorEmpty => 'Session name is required';

  @override
  String get broadcastSessionNameErrorTooLong => 'Session name is too long';

  @override
  String get broadcastSessionNameErrorControlChar =>
      'Session name contains an invalid character';

  @override
  String get broadcastAutoStartCaptioning =>
      'Start captioning automatically when I go live';

  @override
  String get broadcastUrlLabel => 'Your broadcast link';

  @override
  String get broadcastUrlCopyAction => 'Copy';

  @override
  String get broadcastUrlCopied => 'Link copied to clipboard';

  @override
  String get broadcastGoLiveAction => 'Go Live';

  @override
  String get broadcastGoingLive => 'Going live…';

  @override
  String get broadcastFailedTitle => 'Couldn\'t go live';

  @override
  String get broadcastFailureSignedOut =>
      'You\'ve been signed out. Sign in again and try once more.';

  @override
  String get broadcastFailureSignalingUnavailable =>
      'Couldn\'t publish your broadcast\'s live status. Check your connection and try again.';

  @override
  String get broadcastFailureRelayUnavailable =>
      'Couldn\'t set up a connection relay. Check your connection and try again.';

  @override
  String get broadcastFailureIdentityUnavailable =>
      'Couldn\'t look up your broadcast identity. Try again in a moment.';

  @override
  String get broadcastFailureUnknown =>
      'Something went wrong starting your broadcast. Try again.';

  @override
  String get broadcastRetryAction => 'Try again';

  @override
  String get broadcastDashboardTitle => 'You\'re live';

  @override
  String broadcastViewerCount(int count, int max) {
    return '$count of $max viewers';
  }

  @override
  String get broadcastDurationLabel => 'Duration';

  @override
  String get broadcastCaptionsNeverStarted =>
      'Captioning hasn\'t started yet — viewers are connected but won\'t see any captions until you start captioning.';

  @override
  String get broadcastCaptionsNotRunning =>
      'Captions are not running — viewers are connected but won\'t see any captions until you start captioning.';

  @override
  String broadcastFullBanner(int cap) {
    return 'This broadcast is at its $cap-viewer cap — new viewers can\'t join until someone disconnects.';
  }

  @override
  String get broadcastCaptionPreviewEmpty =>
      'No captions yet — start captioning to show live captions here.';

  @override
  String get broadcastStartCaptioningAction => 'Start Captioning';

  @override
  String get broadcastPauseCaptioningAction => 'Pause';

  @override
  String get broadcastResumeCaptioningAction => 'Resume';

  @override
  String get broadcastEndAction => 'End Broadcast';

  @override
  String get broadcastSignOutRefused =>
      'End the live broadcast before signing out';

  @override
  String get broadcastViewers => 'Viewers';

  @override
  String get broadcastAudioInputStatusActive => 'active';

  @override
  String get broadcastAudioInputStatusStarting => 'starting';

  @override
  String get broadcastAudioInputStatusPaused => 'paused';

  @override
  String get broadcastAudioInputStatusError => 'error';

  @override
  String get broadcastAudioInputStatusInactive => 'inactive';

  @override
  String get externalDisplay => 'External Display';

  @override
  String get externalDisplayAvailableDisplays => 'Available Displays';

  @override
  String get externalDisplayNoDisplays => 'No displays detected';

  @override
  String externalDisplayDisplayFallback(int number) {
    return 'Display $number';
  }

  @override
  String get externalDisplayPrimaryMarker => 'primary';

  @override
  String get externalDisplaySelectedMarker => 'selected';

  @override
  String get externalDisplayConnectedMarker => 'connected';

  @override
  String get externalDisplayDisconnectedMarker => 'disconnected';

  @override
  String get externalDisplayActivePill => 'Active';

  @override
  String get externalDisplayOpening => 'opening';

  @override
  String get externalDisplayCaptionPosition => 'Caption Position';

  @override
  String get externalDisplayPositionTop => 'Top';

  @override
  String get externalDisplayPositionBottom => 'Bottom';

  @override
  String externalDisplayDisconnectedBanner(String display) {
    return 'The $display was disconnected. Captioning continues, but the external display output has stopped.';
  }

  @override
  String get externalDisplayWaitingForDisplay => 'waiting for display';

  @override
  String get externalDisplayFailedCreate =>
      'The external display window could not be opened.';

  @override
  String get externalDisplaySelectedDisplay => 'selected display';

  @override
  String get externalDisplayUnavailable => 'Window unavailable';

  @override
  String get cancel => 'Cancel';

  @override
  String get popOutEnter => 'Picture in Picture';

  @override
  String get popOutExit => 'Exit Picture in Picture';

  @override
  String get popOutHint => 'Captions are displaying in Picture-in-Picture';

  @override
  String get popOutReturn => 'Return to Window';

  @override
  String get popOutUnavailableNoSession =>
      'Start captioning to pop captions out';

  @override
  String get popOutUnavailableNoEngine =>
      'No speech recognition engine is available on this device';

  @override
  String get popOutOpenFailed => 'The pop-out window could not be opened';

  @override
  String get modelOfferTitle => 'Download the speech model';

  @override
  String modelOfferBody(String size) {
    return 'Captions run on this computer. The model is $size and is needed once.';
  }

  @override
  String modelOfferRequirements(String storage, String memory) {
    return 'Needs $storage of free space while installing and about $memory of memory.';
  }

  @override
  String get modelOfferWifiAdvice =>
      'A wired or Wi-Fi connection is recommended.';

  @override
  String get modelOfferConnectionWarning =>
      'This is a large download. If your connection is metered, for example a phone hotspot, data charges may apply.';

  @override
  String modelLicenceLine(String licenceName) {
    return 'Licence: $licenceName';
  }

  @override
  String get modelNotNow => 'Not now';

  @override
  String get modelDownload => 'Download';

  @override
  String get modelCancel => 'Cancel';

  @override
  String get modelPhaseDownloading => 'Downloading';

  @override
  String get modelPhaseVerifying => 'Checking';

  @override
  String get modelPhaseExtracting => 'Installing';

  @override
  String modelPercent(int percent) {
    return '$percent%';
  }

  @override
  String get modelDownloadDone => 'The speech model is installed.';

  @override
  String get modelDownloadFailedNetwork =>
      'The download was interrupted. You can try again and it will continue.';

  @override
  String get modelDownloadFailedIntegrity =>
      'The downloaded file did not pass its check. Download it again.';

  @override
  String modelDownloadFailedStorage(String size) {
    return 'Not enough free space. $size is needed.';
  }

  @override
  String get modelDownloadFailedGeneric =>
      'The model could not be installed. Download it again.';

  @override
  String get modelDownloadTryAgain => 'Try again';

  @override
  String get modelStateNotInstalled => 'Not installed';

  @override
  String get modelStateInstalled => 'Installed';

  @override
  String get modelStateCorrupt => 'Needs to be downloaded again';

  @override
  String get modelRemoveDownload => 'Remove download';

  @override
  String get modelRemove => 'Remove';

  @override
  String get modelRemoveInUse => 'In use by this session';

  @override
  String get modelCheck => 'Check model';

  @override
  String get modelCheckOk => 'The model files are complete.';

  @override
  String get modelCheckCorrupt =>
      'The model files are damaged. Download it again.';

  @override
  String get engineSettingTitle => 'Speech engine';

  @override
  String get engineAutomatic => 'Automatic';

  @override
  String engineInUse(String name) {
    return 'Engine: $name';
  }

  @override
  String reasonFitsAndCoversLanguage(String language) {
    return 'Fits this computer and covers $language';
  }

  @override
  String get reasonOnlyModelFits =>
      'The only speech model that fits this computer';

  @override
  String get reasonExplicitChoiceNotInstalled =>
      'The speech model you chose is not installed.';

  @override
  String get reasonExplicitChoiceNeedsDownloadAgain =>
      'The speech model you chose is damaged. Download it again.';

  @override
  String get reasonExplicitChoiceNotSupportedHere =>
      'The speech model you chose cannot run on this computer.';

  @override
  String reasonExplicitChoiceLanguageNotCovered(String language) {
    return 'The speech model you chose does not cover $language.';
  }

  @override
  String get reasonExplicitChoiceFailedToStart =>
      'The speech model you chose could not start.';

  @override
  String get engineDeviceRecogniser => 'Device recogniser';

  @override
  String get engineFallbackSuffix => 'fallback';

  @override
  String get reasonNoModelInstalledUsingDevice =>
      'No speech model is installed yet, so the device recogniser is used';

  @override
  String get reasonLocalFailedUsingDevice =>
      'The speech model could not start, so the device recogniser is used for this session';

  @override
  String get reasonDeviceBelowRequirementsUsingDevice =>
      'This device is below the speech model\'s requirements, so the device recogniser is used';

  @override
  String reasonLanguageNotCoveredUsingDevice(String language) {
    return 'No speech model covers $language, so the device recogniser is used';
  }

  @override
  String get reasonWaitingForModel =>
      'Captioning starts when the speech model is installed.';

  @override
  String get reasonNoModelFitsThisComputer =>
      'No speech model fits this computer.';

  @override
  String reasonNoModelCoversLanguage(String language) {
    return 'No speech model covers $language.';
  }

  @override
  String labelAccuracyHigh(String language) {
    return 'High accuracy for $language';
  }

  @override
  String labelAccuracyGood(String language) {
    return 'Good accuracy for $language';
  }

  @override
  String labelAccuracyFair(String language) {
    return 'Fair accuracy for $language';
  }

  @override
  String labelAccuracyLower(String language) {
    return 'Lower accuracy for $language';
  }

  @override
  String get labelDelayHalfSecond => 'Captions appear in about half a second';

  @override
  String get labelDelayUnderSecond => 'Captions appear in under a second';

  @override
  String get labelDelaySecondOrTwo => 'Captions appear in a second or two';

  @override
  String get labelDelaySeveral => 'Captions can lag by several seconds';

  @override
  String labelNotYetTested(String language) {
    return 'Not yet tested for $language on this kind of computer';
  }

  @override
  String labelLanguageNotCovered(String language) {
    return 'Does not cover $language';
  }

  @override
  String get settingsLicences => 'Licences';

  @override
  String labelDownloadSize(String size) {
    return '$size download';
  }

  @override
  String labelMemory(String memory) {
    return 'Needs about $memory of memory';
  }

  @override
  String get noticeAudioInterrupted =>
      'Captioning paused because another app is using the microphone.';

  @override
  String get noticePreparing => 'Preparing the speech model';

  @override
  String get noticeBehind => 'Captions are running behind.';

  @override
  String get bannerNoEngine =>
      'No speech engine is available on this computer.';

  @override
  String get bannerUntestedHardware =>
      'The speech model has not been tested on this kind of computer.';

  @override
  String noticeAutoPausedSilence(int minutes) {
    return 'Captioning paused automatically after $minutes minutes without speech.';
  }

  @override
  String get noticeInputsLost =>
      'Captioning paused because every audio input was lost.';

  @override
  String get inputRetry => 'Retry';

  @override
  String get sessionResume => 'Resume';

  @override
  String get silenceSettingTitle => 'Pause after silence';

  @override
  String get silenceSettingMinutes => 'Minutes of silence';

  @override
  String get actionDownloadModel => 'Download model';

  @override
  String get actionDownloadAgain => 'Download again';

  @override
  String get actionCheckModel => 'Check model';

  @override
  String get actionChangeLanguage => 'Change language';

  @override
  String get actionUseAutomaticThisSession => 'Use Automatic for this session';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionOpenEngineSettings => 'Speech engine settings';

  @override
  String get linuxAudioInputMissing =>
      'The microphone cannot be opened. Install pulseaudio-utils, which provides parecord.';
}
