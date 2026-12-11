# Frontend Components: Unit 15, Local-Model Speech Engine

**Stage**: Functional Design (conditional artefact: the unit has screens in both apps). Behaviour is in `functional-spec.md`; rules in `rules.md`.
**Scope**: components, their inputs and states, and interaction flows. No layout or styling. All user-visible text is localised from ARB files (project rule); proposed English wording is below and is confirmed at review.

## 1. Components

| Component | App | Shows or does | Inputs | States |
|---|---|---|---|---|
| FirstRunModelStep | ZC, ZB | The one-time offer: model name, size, licence name and link, Wi-Fi advice, Download and Not now (BR4.1) | model entry, device profile | offered, dismissed, confirming |
| DownloadConfirmation | ZC, ZB | Size, licence link, Wi-Fi recommended, and the prominent warning that the app cannot tell Wi-Fi from mobile data (BR4.2). Confirm and Cancel | model entry | open, confirmed |
| ModelDownloadView | ZC, ZB | Progress bar with percentage and phase (downloading, verifying, extracting), Cancel, keeps the screen awake while visible (BR4.3). Failure with the matching message and a Try again action | `DownloadProgress` | waiting, downloading, verifying, extracting, done, failed(network, integrity, unsafeArchive, notEnoughStorage) |
| EnginePicker | ZC, ZB (Settings) | Automatic, each eligible model, and on phones Device recogniser (BR1.2). Each model row shows its state, its labels (BR2.7) and not yet tested where it applies. Shows the reason line for the current Automatic result (BR3.3) | catalog, device profile, `EngineChoice`, installed states | each row: not installed, downloading, installed, corrupt |
| ModelManagementRow | ZC, ZB (Settings) | Download, Cancel, Remove download, Remove, Check model, with progress for Check model (BR5.4). Remove is disabled while a session uses the model (BR4.10) | `InstalledModel` | idle, checking(progress), result ok or corrupt |
| EngineInUseBadge | ZC recording screen, ZB dashboard | The engine in use; Device recogniser shows the word fallback (BR1.7) | `SelectionResult` | local, fallback, chosen device |
| StartOutcomeMessage | ZC, ZB | The message and action buttons for blocked, needsDownload and failure outcomes: Download again, Check model, Change language, Use Automatic for this session, Retry (BR1.5, BR1.9) | `SelectionResult` | one per outcome |
| PreparingIndicator | ZC, ZB | Shown while the model loads at start (BR11.5) | session start state | shown, hidden |
| SessionNotice | ZC | fallbackInUse, modelReadyNextStart, audioInterrupted (BR1.8, BR6.4) | `Notice` | one per kind |
| EngineBanner | ZB | noEngineAvailable and untestedHardware banners (BR9.1, BR9.2). The untested banner is dismissible until next launch and has no buttons | `DeviceProfile`, catalog | hidden, noEngine, untested |
| SilenceSetting | ZC, ZB (Settings) | A switch and a whole-minutes field, 1 to 60, with the value shown while enabled (BR8.1). Changes apply at once (BR8.5) | `SilencePolicy` | disabled, enabled(minutes) |
| InputStatusRow | ZB dashboard | Per input: active, paused, or error with a Retry button (BR12.2) | `InputBinding` | active, paused, error |
| AutoPauseNotice | ZB dashboard | Says a pause was automatic (silence or lost inputs) with a Resume button (BR8.3, BR12.3) | pause reason | silence, inputLost |
| WaitingForModelView | ZB | Shown when captioning or going live with captions has no model yet: the download offer, then progress, then the start proceeds (BR4.11) | pending start, `DownloadProgress` | offer, downloading, starting |

## 2. Interaction flows

**First launch**: FirstRunModelStep, then on Download DownloadConfirmation, then ModelDownloadView. On Not now the step closes and is not shown again.

**Start captioning (phone, no model)**: StartOutcomeMessage offers the download once per launch; the session runs on the device recogniser with EngineInUseBadge showing the fallback and SessionNotice fallbackInUse.

**Start captioning (phone, model installed)**: PreparingIndicator for about 2 s, then captions with EngineInUseBadge showing the model.

**Explicit choice unavailable**: no session starts; StartOutcomeMessage names the cause and offers the actions of BR1.5. Use Automatic for this session applies for that start only.

**Download in the background of use**: the user may leave ModelDownloadView; EnginePicker and ModelManagementRow keep showing progress.

**ZB, no model**: WaitingForModelView replaces the start; when the model is ready the start proceeds by itself.

**ZB, input lost**: that InputStatusRow shows the error and Retry; the others continue. When every row is in error, AutoPauseNotice appears with Resume.

**ZB, silence pause**: AutoPauseNotice with the reason; viewers see captions paused; the broadcaster presses Resume.

## 3. Validation

- SilenceSetting: whole numbers only; a value outside 1 to 60 is clamped (BR8.1) and shown as clamped.
- Download confirmation cannot be skipped for a model above the existing 100 MB threshold.
- Remove is refused while the model is in use (BR4.10).

## 4. Strings needed (ARB keys, proposed English)

Edit the ARB source files only. ZB runs `flutter gen-l10n`; ZC adds a `ZcStrings` getter, as the project does today.

| Key | Proposed English |
|---|---|
| modelOfferTitle | Download the speech model |
| modelOfferBody | Captions run on this device. The model is {size} and is needed once. |
| modelOfferWifiAdvice | Wi-Fi is recommended. |
| modelOfferConnectionWarning | This app cannot tell whether you are on Wi-Fi or mobile data. Mobile data charges may apply. |
| modelLicenceLine | Licence: {licenceName} |
| modelNotNow | Not now |
| modelDownloadFailedNetwork | The download was interrupted. You can try again and it will continue. |
| modelDownloadFailedIntegrity | The downloaded file did not pass its check. Download it again. |
| modelDownloadFailedStorage | Not enough free space. {size} is needed. |
| modelDownloadFailedGeneric | The model could not be installed. Download it again. |
| engineAutomatic | Automatic |
| engineDeviceRecogniser | Device recogniser |
| engineFallbackSuffix | fallback |
| reasonFitsAndCoversLanguage | Fits this device and covers {language} |
| reasonNoModelInstalledUsingDevice | No speech model is installed yet, so the device recogniser is used |
| reasonLocalFailedUsingDevice | The speech model could not start, so the device recogniser is used for this session |
| reasonDeviceBelowRequirementsUsingDevice | This device is below the speech model's requirements, so the device recogniser is used |
| reasonLanguageNotCoveredUsingDevice | No speech model covers {language}, so the device recogniser is used |
| labelAccuracyHigh / Good / Fair / Lower | High accuracy for {language} / Good accuracy for {language} / Fair accuracy for {language} / Lower accuracy for {language} |
| labelDelayHalfSecond / UnderSecond / SecondOrTwo / Several | Captions appear in about half a second / in under a second / in a second or two / can lag by several seconds |
| labelNotYetTested | Not yet tested for {language} on this kind of device |
| labelDownloadSize / labelMemory | {size} download / Needs about {memory} of memory |
| noticeModelReadyNextStart | The speech model is ready. It will be used the next time you start. |
| noticeAudioInterrupted | Captioning paused because another app is using the microphone. |
| bannerNoEngine | No speech engine is available on this computer. |
| bannerUntestedHardware | The speech model has not been tested on this kind of computer. |
| silenceSettingTitle / silenceSettingMinutes | Pause or stop after silence / Minutes of silence |
| noticeAutoPausedSilence | Captioning paused automatically after {minutes} minutes without speech. |
| noticeInputsLost | Captioning paused because every audio input was lost. |
| inputRetry / sessionResume | Retry / Resume |
| actionDownloadAgain / actionCheckModel / actionChangeLanguage / actionUseAutomaticThisSession | Download again / Check model / Change language / Use Automatic for this session |
