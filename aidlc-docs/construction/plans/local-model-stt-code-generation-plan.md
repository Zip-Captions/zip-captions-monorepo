# Code Generation Plan: Unit 15, Local-Model Speech Engine (S-24; #59 and G10)

## Summary

- Builds: the on-device model engine (catalog, selection, verified download, decode isolate, capture) as primary engine in Zip Captions (iOS, Android) and as Zip Broadcast's desktop engine.
- Touches: `packages/zip_core`, both apps, platform manifests and entitlements, `release-check.yml`, `docs/licences/`.
- Tests: TP-1 to TP-15 as property tests on the `pbt.dart` shim, example tests for AC24.1 to AC24.9, unit and widget tests per component, and the existing app suites extended.

**Status**: DRAFT, awaiting owner approval. Nothing is generated and no `pubspec` file is edited until then.
**Inputs**: `construction/local-model-stt/` (functional-design, nfr-requirements, nfr-design, infrastructure-design). **Branch**: `feature/local-model-stt`. **Test commands**: `construction/local-model-stt/code/unit-test-instructions.md`.

## 0. Decisions needed with this approval

The first two are the "report as blocking" items from the dependency checks. The others are places where the approved design does not match the code or the real download.

| Id | Finding | Recommendation |
|---|---|---|
| D1 | `record` 7.2.0 on Linux runs the external programs `parecord`, `pactl` and `ffmpeg`. PCM streaming needs `parecord` (package `pulseaudio-utils`). The dependency record does not mention this | Accept. Document it as a Linux requirement; a missing program becomes an input error with a message, not a crash |
| D2 | The Windows `onnxruntime.dll` in `sherpa_onnx` registers an ETW telemetry provider (`Microsoft.ML.ONNXRuntime`). The version in use today (1.12.x) does the same. NFR-U15-OBS-01 says no telemetry | Accept for this unit, since Windows is compiled only; record in the dependency record and Backlog "turn ONNX Runtime telemetry off before a Windows release" |
| D3 | The model URL answers with a redirect to `release-assets.githubusercontent.com`. The approved design allows only hosts present in the catalog's URLs, so every download would be refused | Add a `downloadRedirectHosts` list to the catalog entry, validated like the URLs |
| D4 | "Excluded from device backups" (BR4.8, NFR-U15-SEC-06) has no mechanism in the infrastructure design. Android and iOS back up the app-support directory by default | Android: backup rule XML excluding the model directory. iOS and macOS: a small method channel in each Runner that sets the exclude-from-backup attribute |
| D5 | Zip Broadcast has no audio device list. Inputs are saved with placeholder ids (`device_<timestamp>`), so AC24.8 (several inputs) cannot work | Add an optional `captureDeviceId` (null means system default) and a device dropdown on the audio inputs screen |
| D6 | The NFR Design reports "captions are behind" and capture interruption, but `SttErrorSource` carries only error kinds | Add a second sibling capability, `SttSessionEventSource` (`behind`, `caughtUp`, `interrupted`). `SttEngine`, `SttResult` and the caption bus stay unchanged |
| D7 | Zip Broadcast debug builds always use the fake engine, so the real engine could only be tried in profile or release | Use the fake in debug only with `--dart-define=ZIP_FAKE_STT=true`, as Zip Captions does on phones. Test worlds override the factory already |

## 1. Rules for every step

- Tests first: write the step's tests, run them and see them fail, implement, run `dart analyze --fatal-infos` and the package's `flutter test`, then tick the box.
- No recognised text in logs or test output. New code logs only through `localSttLog`.
- `SttEngine`, `SttResult` and the caption bus do not change. If a step needs a change, stop and ask.
- Package imports only; no `// ignore`; strings only from ARB files.
- No commit until a PR or branch switch.

## 2. Steps

### Part A: baseline and dependencies

- [x] **1. Baseline.** Run analyze and tests in the three packages; record pass counts and coverage in the code summary. (2026-12-10: analyze clean; zip_core 1339 pass, 5 skipped, 81.2%; zip_captions 447, 83.5%; zip_broadcast 200, 77.4%, already under target. Coverage excludes generated and l10n files.)
- [x] **2. Close the dependency checks** (BR13.1, NFR-U15-SEC-03). Append the "to check" results to `nfr-design/security-10-dependency-records.md`, with the owner's answers to D1 and D2. Results: `sherpa_onnx`, `record` and `device_info_plus` sources have no network code (the `sherpa_onnx` web bundle's wasm loader is not shipped by either app); macOS, iOS, Android and Linux native libraries import no networking symbols; the only added permission is `RECORD_AUDIO` (already declared); the third dry-run change is `win32_registry` 2.1.0; `device_info_plus` 13.x is blocked by `share_plus` 11 (`win32` 5).
- [x] **3. Dependency change** (BR13.1). `zip_core/pubspec.yaml`: `sherpa_onnx: 2.0.3`, `record: ^7.2.0`, `device_info_plus: ^12.4.0`. Root `pubspec.yaml`: remove the `record_platform_interface: 1.2.0` override and its comment. `flutter pub get`; confirm the resolved versions in `pubspec.lock`; adapt `SherpaOnlineRecognizerAdapter` to 2.0.3; existing tests stay green.

### Part B: pure logic in `zip_core`

- [x] **4. Generators and constants** (PBT-07). Catalog, device, locale and byte-chunk generators in `test/helpers/`. One constants file: threads 4, max inputs 4, max behind 5 s, lead-in 0.5 s, label thresholds, size cap 1.1. (Catalog generators are shared; device, locale and byte-chunk generators sit in the one test file that uses each.)
- [x] **5. `localSttLog`** (BR11.7, BR5.5, NFR-U15-OBS-01). Typed fields only (numbers, booleans, enum names); test that no free string can be passed.
- [x] **6. Catalog model, parser, validation** (BR2.1, BR2.2, BR2.3, BR2.8). `CatalogDocument`, `ModelEntry` and parts; unknown schema version rejected; bad entry dropped and logged as a kind; https URLs; 64-hex digests; redirect hosts (D3). **TP-5**.
- [x] **7. Catalog asset** (BR2.3, BR2.4, BR2.5, BR2.6; NFR-U15-SCAL-03, REL-05). `assets/models/catalog.json` with the Nemotron entry, listed under `flutter: assets:`. Sizes and digest from the infrastructure spec; file names from the archive; the language list from the model's published card (verified, not from memory); locale mappings including en-CA to en-US; measurements from the spike report, with accuracy taken from the six-episode pooled WER and delay and memory per device class, each with its test set. A parse test reads the real asset (runs in `ci.yml`).
- [x] **8. Locale resolution** (BR7.1, BR1.10). **TP-4**.
- [x] **9. Device profile, hard limits, memory probe** (BR2.4; NFR-U15-REL-02, REL-03, REL-05). `PhysicalMemoryProbe` over `device_info_plus`, `/proc/meminfo` on Linux; any failure returns null; unit conversion in one place.
- [x] **10. Label derivation** (BR2.7). **TP-6**.
- [x] **11. Engine choice setting** (BR1.1). `EngineChoice` under a new preference key; the old `stt.activeEngineId` value is read as automatic. Replaces `activeEngineIdNotifierProvider` (its tests are replaced too). (The old provider was removed in step 47.)
- [x] **12. Candidates and ranking** (BR3.1, BR3.2, BR3.4). **TP-1**, **TP-2**, **TP-3** (the oracle sort is written in the test).
- [x] **13. Selection decision table** (BR1.2, BR1.3, BR1.4, BR1.5, BR1.6, BR1.10, BR3.3; BR9.1, BR9.2, BR9.3). `SelectionResolver` returns `SelectionResult` with reason and actions, and derives the two hardware banners; no banner on phones. One test per table row.
- [x] **14. Silence setting** (BR8.1). `SilencePolicy` with per-app default and action; clamp 1 to 60. **TP-10**. Replaces `speechInactivityTimeoutProvider` (existing overrides in tests updated). (Setting and TP-10 done. `speechInactivityTimeoutProvider` is kept and will be derived from the setting in step 27, so existing overrides keep working.)
- [x] **15. PCM conversion** (BR6.2). Offsets, views, odd-byte carry. **TP-7**.

### Part C: model install in `zip_core`

- [x] **16. Readiness** (BR5.1, BR5.2, BR5.3, BR5.4; BR2.3). Manifest, sizes at start, hashes on load failure or on demand with progress and cancel, off the UI isolate. **TP-13**.
- [x] **17. Safe extraction** (BR4.6, BR4.7; NFR-U15-SEC-04). bzip2 to a temporary tar, entries copied in 1 MiB blocks; any link, device entry, absolute path, `..` or backslash rejects the archive; resolved-path check; 1.1 size cap; manifest written last, then rename. **TP-12**. Example tests with real small `.tar.bz2` archives.
- [x] **18. Download** (BR4.2 data, BR4.3, BR4.4, BR4.5, BR4.9; NFR-U15-REL-04, REL-06). Foreground, resumable by range; partial from another `modelVersion` discarded; every redirect checked for https and an allowed host; streamed digest before extraction, mismatch deletes; no-space reports `notEnoughStorage`. The transport sits behind an interface so tests use a fake; no test touches the real asset.
- [x] **19. Install worker, state machine, storage** (BR4.7, BR4.8, BR4.10). Worker isolate with progress messages; app-support directory; stale `.partial` and `.tmp` removal at launch; remove refused while in use. **TP-11**.

### Part D: engine in `zip_core`

- [x] **20. Recogniser adapter** (BR7.2). Extend `OnlineRecognizerAdapter` with stream language option, endpoint check and input-finished; update the mock.
- [x] **21. Recogniser host logic** (BR7.2, BR10.1, BR11.1, BR11.2, BR11.3, BR11.5, BR12.1; NFR-U15-SCAL-01). A plain class: decode driven by fed audio, changed text only, endpoint to final and reset, lead-in, silent tail on finish, round robin, 5 s queue that drops oldest with one `behind` and one `caughtUp`, `tooManyStreams`. **TP-8**.
- [x] **22. Host isolate and client** (NFR-U15-PERF-02, REL-01). Isolate wrapper, message protocol, `initBindings` inside the isolate, `TransferableTypedData`, exit and error ports, reference-counted release. Small example tests on the wrapper.
- [x] **23. Capture service** (BR6.1, BR6.3, BR6.4, BR6.5; NFR-U15-SCAL-02). `PcmCaptureService` interface over `record` 7: PCM16 16 kHz mono stream, processing off, chosen or default device, release on stop and pause, interruption and permission loss reported, multi-input capability. The `record` 7 API is read from its documentation first. Fake for tests. Nothing written to disk.
- [x] **24. `SttSessionEventSource`** (D6) and its handling in `SttSessionManager`.
- [x] **25. `LocalSttEngine`** (BR11.4, BR11.6, BR11.8; BR1.7). `SttEngine`, `SttErrorSource` and `SttSessionEventSource`; `engineId` is the model id; confidence 1.0; native failure maps to an existing error kind; end-to-end delay stamps (numbers only, NFR-U15-PERF-01). **TP-15** with the root logger at the finest level.

### Part E: recording logic

- [x] **26. Engine resolution at start** (BR1.5, BR1.6, BR1.7, BR1.8, BR1.9, BR1.11; BR5.1; NFR-U15-PERF-03). A resolution service used by `RecordingStateNotifier`: resolves once per start, registers engines by model id, per-session fallback on a failed local start, explicit choice never substituted, preparing state, engine-in-use state. Debug fake rules unchanged.
- [x] **27. Zip Captions silence stop** (BR8.2, BR8.4, BR8.5). **TP-9**.
- [x] **28. Interruption, behind, mid-session failure** (BR6.4, BR1.7). Pause with `audioInterrupted`; behind notice state; lasting error stops the session; the REL-U2.1 restart still applies.
- [x] **29. Zip Broadcast input states** (BR12.2, BR12.3, BR12.4). A pure per-input state machine with the derived session state. **TP-14**.
- [x] **30. Zip Broadcast engines (G10)** (BR1.4, BR7.3, BR12.1, BR12.4). Factory builds `LocalSttEngine` on one shared host (no `UnimplementedError`); notifier listens to both sibling capabilities; Retry per input; input limit from the capture capability; D7.
- [x] **31. Zip Broadcast silence pause** (BR8.3, BR8.4, BR8.5). One session timer, any input's result restarts it, pause marked automatic, hand resume, viewers see captions paused.
- [x] **32. Zip Broadcast capture device** (D5; BR6.3; AC24.8). `captureDeviceId`, device dropdown data, limit shown when the platform opens one input only.

### Part F: screens and strings

- [x] **33. Strings** (BR13.2). Keys from `frontend-components.md` section 4, plus those for D1 and D5, in each app's `l10n/arb/app_en.arb`; Zip Broadcast runs `flutter gen-l10n`; Zip Captions adds `ZcStrings` getters. Messages carry no path, URL, file name or model text.
- [x] **34. Download flow controller** (BR4.1, BR4.2, BR4.3, BR4.11). Offer once at first run, once per launch on a phone at Start, confirmation above 100 MB, progress, wake lock while the view is visible, pending Zip Broadcast start proceeds unless cancelled.
- [x] **35. Zip Captions: first run, confirmation, download view** (BR4.1, BR4.2; NFR-U15-SEC-05, REL-02, REL-04). Licence name and link, Wi-Fi advice and warning, 1.5 GB free and about 1 GB memory.
- [x] **36. Zip Captions: settings** (BR1.2, BR2.5, BR2.6, BR3.3, BR5.4, BR4.10, BR8.1). Engine picker with labels and reason line, model management row, silence setting.
- [x] **37. Zip Captions: recording screen** (BR1.5, BR1.7, BR1.8, BR1.9). Engine badge, start outcome message with actions, preparing indicator, session notices.
- [x] **38. Zip Broadcast: offer, download, waiting view** (BR4.1, BR4.2, BR4.11). Going live is not blocked.
- [x] **39. Zip Broadcast: settings and inputs** (BR1.2, BR3.3, BR5.4, BR8.1; D5).
- [x] **40. Zip Broadcast: dashboard and banners** (BR1.7, BR8.3, BR9.1, BR9.2, BR9.3, BR12.2, BR12.3, BR12.5). Engine badge, input rows with Retry, auto-pause notice with Resume, preparing and behind notices, dismissible untested-hardware banner with no buttons.
- [x] **41. Licence page** (NFR-U15-SEC-05). `docs/licences/nemotron-3.5.md` with the OpenMDW-1.1 text and NVIDIA's notices, copied from the published sources; the same file bundled as a `zip_core` asset and registered with `LicenseRegistry`; a test that the two are identical. This is a new file under `docs/`, approved at Infrastructure Design.

All interactive widgets in steps 35 to 40 get stable keys for tests.

### Part G: platform edits (infrastructure specification section 3)

- [x] **42. Android** (BR11.8). `zip_captions` main manifest: add `INTERNET`, `android:networkSecurityConfig`, replace the BR-U10-32 comment; new `res/xml/network_security_config.xml` (cleartext false, system trust anchors); backup rules (D4). Note: Dart sockets do not read this file, so the https rule is enforced by the code in step 18.
- [x] **43. macOS Zip Broadcast** (BR12.5). `com.apple.security.device.audio-input` in `Release.entitlements` and `DebugProfile.entitlements`; `NSMicrophoneUsageDescription` with the text in the specification.
- [x] **44. Backup exclusion channel** (D4; BR4.8). iOS and macOS Runners, called by the installer after creating the model directory.
- [x] **45. Release check** (CI). `release-check.yml` and a script in `tool/`: print the bundle's merged-manifest permissions, fail on one outside the expected set or if the network security configuration is missing. The set is fixed from the first release build's output and shown to the owner. Path filters extended.
- [x] **46. Build verify.** No change expected. Confirm Linux, Windows and macOS still compile on the first CI run (after a PR is approved); a missing Linux build library goes in that job's `ci_apt_install.sh` arguments. Done 2026-12-11: the CI builds for Linux, Windows, macOS, Android and iOS passed on `a146f0d` (PR #82).

### Part H: cleanup, app flows, gates

- [x] **47. Remove the old path** (BR2.1; finding F6). `SherpaModelManager`, `CatalogCache`, `catalogUrl`, the old catalog models, providers and engine, and their tests. Check no reference remains.
- [x] **48. Keep the app suites deterministic** (BR1.11). Patrol and `integration_test` worlds mark the first-run step seen and override the host and installer with fakes.
- [x] **49. App flow tests.** First-run offer, download against a fake transport, engine picker, blocked outcome, Zip Broadcast waiting view then auto-start, input error and Retry, silence pause. Run through the apps' own UI only.
- [x] **50. Full gates** (NFR-U15-TEST-01). Analyze, all tests, coverage at least 80 percent per package; local release builds of Zip Captions (Android, iOS) and Zip Broadcast (macOS) where signing allows; record artefact sizes. (2026-12-10: analyze, tests, coverage and the three release builds pass, iOS after pinning `device_info_plus` 12.3.0. iOS app tests pass on a Simulator.)
- [x] **51. Records.** `code/code-summary.md`, `code/traceability.json`, handoff summary, state and audit entries. Self-review under `common/review-contract.md`.

## 3. Example tests for the acceptance criteria (PBT-10)

| Criterion | Example test | Step |
|---|---|---|
| AC24.1 | Installed model on a phone profile: local engine chosen, captions flow from the fake host; no network call during a session | 13, 26 |
| AC24.2 | No model on a phone: offer shows the size before any request; session runs on the device recogniser labelled fallback | 34, 37 |
| AC24.3 | No model on desktop: offer, progress, then the start proceeds; no platform engine is constructed | 30, 34, 38 |
| AC24.4 | Picker lists Automatic, models and (phones only) device recogniser; the engine in use is shown during a session | 36, 37, 40 |
| AC24.5 | Silence: Zip Captions stops; Zip Broadcast, when enabled, pauses with the broadcast live and resumes by hand | 27, 31 |
| AC24.6 | Missing, corrupt and load-failed model: labelled fallback or a failure with actions, never a blank screen | 26, 37 |
| AC24.7 | Archive digest mismatch and a changed file size: not used, fresh download offered | 16, 18 |
| AC24.8 | Two inputs on one host; one fails and the other continues; all fail and the session pauses | 29, 30 |
| AC24.9 | A session with a known generated sentence: no log record or failure message contains it | 25 |

AC24.10 to AC24.12 are covered by steps 7 to 13 and 36. The on-device halves (airplane mode, real speech, real inputs) are Build and Test.

## 4. Property tests

| Property | Step | Property | Step |
|---|---|---|---|
| TP-1, TP-2, TP-3 | 12 | TP-9 | 27 |
| TP-4 | 8 | TP-10 | 14 |
| TP-5 | 6 | TP-11 | 19 |
| TP-6 | 10 | TP-12 | 17 |
| TP-7 | 15 | TP-13 | 16 |
| TP-8 | 21 | TP-14 | 29 |
| | | TP-15 | 25 |

All use `test/helpers/pbt.dart`. No new test dependency. Sequence properties print the failing sequence.

## 5. Rules and requirements not tied to one step

| Item | Where |
|---|---|
| BR9.4 (future performance report) | Not built. Step 51 confirms it is in the Backlog and that nothing sends performance data |
| BR10.2 (French lead-in evidence) | The named constant in step 4; the value is measured at Build and Test |
| BR13.2 (fail closed, generic messages) | Steps 17, 18, 22, 25, 33 |
| NFR-U15-PERF-01 to PERF-06, SCAL-01 measurements, OBS-02, TEST-04, TEST-05 | Build and Test; this unit supplies the constants, stamps and seeded tests |
| NFR-U15-SEC-01, SEC-02 | Steps 5, 18, 25 |
| NFR-U15-SEC-06 | Steps 19, 42, 44 |
| NFR-U15-TEST-02, TEST-03 | Section 4; fakes in steps 18, 20, 23 |

## 6. Deliberately not in this unit

Build and Test measurements and the harness; the OpenHands weekly check (issue #81); Play Console data-safety answers (owner, at release); the model-finder page; per-input language; per-model tuning.
