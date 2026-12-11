# Code Summary: Unit 15, Local-Model Speech Engine

S-24; issue #59 and G10. Branch `feature/local-model-stt`. Written 2026-12-10. Nothing is committed.
Plan: `construction/plans/local-model-stt-code-generation-plan.md`. Rule and test mapping: `traceability.json`.

## What was built

- **Engine** (`zip_core/lib/src/local_stt/`): bundled model catalog, device limits, Automatic selection, verified and resumable download, safe extraction, a recogniser isolate shared by up to four streams, PCM capture, and `LocalSttEngine`.
- **Zip Captions** (iOS, Android): the local model is the primary engine, with the device recogniser as a labelled fallback. First-run offer, engine picker, model management, silence setting, session notices, licences screen.
- **Zip Broadcast** (macOS): the desktop engine (G10), one engine per audio input, per-input device choice and Retry, silence pause, waiting-for-model start, banners.
- **Platform**: Android `INTERNET` with a cleartext-forbidding network security config and backup rules; iOS and macOS backup-exclusion channel; macOS microphone entitlement and usage text.
- **Release check**: `tool/check_release_manifest.sh`, run by `release-check.yml`.
- **Removed**: the old Sherpa catalog, model manager, providers, engine and their tests.

`SttEngine`, `SttResult` and the caption bus are unchanged. Dependencies: `sherpa_onnx` 2.0.3, `record` 7.2.0, `device_info_plus` 12.3.0 (exact); the `record_platform_interface` override is removed. Moving to these also moved CocoaPods entries to Swift Package Manager in two `Podfile.lock` files.

## Departures from the design

| Departure | Reason |
|---|---|
| `speechInactivityTimeoutProvider` is kept and derived from the silence setting | Existing overrides keep working |
| Session events reach the manager through a `sessionEventListener` field | Smallest change beside `SttErrorSource` |
| Install work is two `Isolate.run` calls with an own tar reader and a `DownloadTransport` typedef; a corrupt marker file records a failed check | Simpler than a long-lived worker |
| Android reports no OS version for the limits check | The build id is not a version number |
| The download, engine and silence widgets are shared in `zip_core` | Both apps show the same controls |
| "Change language" is not shown | Neither app has a language picker |
| Zip Broadcast copies the licence link to the clipboard | The app has no link opener |
| Zip Broadcast shows Retry in the engine section, not on the input row | The section already holds the input errors |
| A Licences tile was added to both apps | Neither had a licences screen |
| One permission allow-list, in Gradle; the script does not repeat it | One place to change |

## Gates (2026-12-10, local)

| Gate | Result |
|---|---|
| `dart analyze --fatal-infos`, four packages | clean |
| `zip_core` tests, coverage | 1504 passed, 5 skipped; 86.2 percent |
| `zip_captions` tests, coverage | 461 passed; 84.3 percent |
| `zip_broadcast` tests, coverage | 243 passed; 80.2 percent |
| Zip Broadcast app tests, macOS | 45 of 45 |
| Zip Captions app tests, Android API 34 emulator | 14 passed, 2 skipped; the 3 local-engine flows were rerun after their last edit |
| Zip Captions app tests, Android API 36 emulator | NAV-1 fails (finding 2) |
| Android release app bundle | built, 143.6 MB (120.2 MB on 2026-11-01); no test-only code |
| Zip Broadcast macOS release | built, 168.1 MB |
| Zip Captions iOS release, no code signing | built, 73.4 MB |
| Zip Captions app tests, iOS 26.0 Simulator | 14 passed, 2 skipped; the 3 local-engine flows were fixed and rerun on their own |

Coverage leaves out generated and localisation files. At the start of the unit `zip_broadcast` was at 77.4 percent.

Release permissions: `RECORD_AUDIO`, `INTERNET`, `USE_BIOMETRIC`, `USE_FINGERPRINT`, `MODIFY_AUDIO_SETTINGS`, `BLUETOOTH`, `app.zipcaptions.captions.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`. Cleartext is forbidden.

## Findings

1. **Resolved: iOS did not build with `device_info_plus` 12.4.0**, which needs the iOS 26.1 SDK; the release Mac has Xcode 26.0.1. Pinned to 12.3.0 with the owner's approval (2026-12-10; amendment in the dependency record). The analyzer, unit tests, all three release builds and the iOS and Android app tests were rerun with the pin. The macOS app tests were not.
2. **Back closes Zip Captions on Android 16 instead of returning Home.** Seen on the API 36 emulator from History: the system runs a close transition for the activity. The same flow passes on API 34. The shell's `BackButtonListener` is not changed by this unit; the likely cause, not proven, is that it does not claim Back from predictive-back handling. Needs its own issue.
3. **Fixed during app flows:** `SilenceSetting` crashed on dispose when the rule was off, which is Zip Broadcast's default. A regression test was added.

4. **Fixed after the first iPhone run: the download offer showed catalog limits as needs** (1.1 GB free and 3.3 GB of memory). It now shows 1.5 GB free (NFR-U15-REL-04; `storageNeededBytes` in the catalog changed to 1,500,000,000) and the measured peak memory for the device's class, and sizes use decimal units. No test had checked the figures; one now does, against the real catalog. The release builds and app tests above predate this change, apart from the iOS device build.

## Not verified

- The automated suites fake the recogniser, download transport and capture. One real run exists: iPhone 11 Pro, iOS 16.3.1, release build, 2026-12-10, driven by a temporary Patrol flow that was not kept. The model downloaded and installed; with airplane mode on, the app captioned synthetic English speech played from the Mac, named Nemotron 3.5 as the engine, matched the spoken sentences, and saved a transcript. A second flow played the first 90 seconds of the spike's `en-ep32-aging` recording (Statistics Canada, real speech) from the Mac, offline: 242 words in 7 segments, 27 word errors against the published transcript (about 11 percent), nothing lost at the start. Numbers the model spells out count as errors, since the transcript writes digits. Not covered: Android or a Mac with the real model, French, delay, memory, a long session.
- Windows and Linux compile (step 46): first CI run.
- Multi-input capture on a Mac with two real devices; airplane mode; the French lead-in (BR10.2).
- Linux needs `parecord` from `pulseaudio-utils` (D1).
- ONNX Runtime on Windows registers a telemetry provider (D2): in the Backlog, to turn off before a Windows release.
