# NFR Requirements Plan: Unit 16, macOS Distribution (Zip Broadcast Alpha)

**Stage**: Construction, NFR Requirements (Phase 2). Started 2026-12-12, branch `feature/macos-distribution` from `develop` at `d2346a7`. The unit has no Functional Design and no NFR Design (Units Generation, Q11 A).
**Input**: the Unit 16 definition (`inception/application-design/phase2-unit-of-work.md`, Unit 16) and its eleven answers (`plans/macos-distribution-unit-definition-questions.md`, all A); Unit 11's NFR Requirements as the precedent (`internal-alpha-distribution/nfr-requirements/nfr-requirements.md`, `plans/internal-alpha-distribution-nfr-requirements-plan.md` and its clarification file); `docs/RELEASING.md`.
**Exit (Zip Broadcast alpha gate, Q7)**: an internal tester installs from TestFlight and runs a real-speech session covering the Unit 15 "not verified" list.
**Model**: Sonnet for this plan. **Switch to Opus before the answers to Questions 1 to 8 are reviewed** (signing, entitlements, secrets, export compliance).
**Constraints carried forward** (from Unit 11 and the definition, not asked again):
- No signed build is ever public. Testers are internal only (Play and TestFlight internal tracks in Unit 11; TestFlight internal only here).
- No secret in the repository, a log, a prompt or an artifact. Release guards fail by naming a key, never a value.
- Signing happens on the build Mac. CI keeps building the macOS app unsigned.
- Every platform step is checked against current platform documentation, and the source is cited (NFR-U11-P-01).
- Security Baseline (`aidlc-project-rules/extensions/security-baseline.md`) is blocking from this stage.
- Signing and entitlements are security-critical: the approach needs your approval before any implementation (AGENTS.md).

## Plan checklist

- [x] Step 1. Read the definition, the answered definition questions, the Unit 11 precedent and `docs/RELEASING.md`
- [x] Step 2. Verify the repository facts below (R1 to R13) and the platform facts (P1 to P4) against current documentation
- [x] Step 3. Create this plan, with questions
- [x] Step 4. Answers recorded; ambiguity check; follow-up questions if any (clarifications C1-C3 answered A, 2026-12-13)
- [x] Step 5. Generate `nfr-requirements.md` and `tech-stack-decisions.md` in `aidlc-docs/construction/macos-distribution/nfr-requirements/` (security, performance, reliability, maintainability; Security Baseline compliance) (2026-12-13)
- [x] Step 6. Write `nfr-requirements/handoff-summary.md` and `traceability.json` (2026-12-13)
- [x] Step 7. Present the completion message and stop at the approval gate. Infrastructure Design does not start. (2026-12-13: first presented with "Request Changes" only, because of blocking Security Baseline findings F1-F3 on the browser source; James Petersen chose Option A and confirmed findings 1 to 3, and set local gates as authoritative over CI; artifacts revised and presented again with Approve / Request Changes)
- [x] Step 8. After approval only: log it in `audit.md` and tick NFR Requirements in `aidlc-state.md` (APPROVED 2026-12-13 by James Petersen)

## Facts from the repository (2026-12-12, `develop` at `d2346a7`)

| # | Fact | Evidence |
|---|---|---|
| R1 | Bundle ID is `com.zipcaptions.zipBroadcast` (app) and `com.zipcaptions.zipBroadcast.RunnerTests` (three build configurations). The OAuth URL scheme is `io.zipcaptions.broadcast`. | `macos/Runner/Configs/AppInfo.xcconfig:11`; `macos/Runner.xcodeproj/project.pbxproj:492,507,522`; `macos/Runner/Info.plist` |
| R2 | No `DEVELOPMENT_TEAM` in the macOS project. `CODE_SIGN_IDENTITY = "-"` (ad hoc) in the three project-level configurations; the Runner target uses `CODE_SIGN_STYLE = Automatic`. No hardened runtime setting. The iOS app commits team `6RFWZWPM8H` (two occurrences in its project file). | `project.pbxproj:556,632,688,737`; `packages/zip_captions/ios/Runner.xcodeproj/project.pbxproj` |
| R3 | `Release.entitlements` is exactly `app-sandbox`, `network.client`, `device.audio-input`. `DebugProfile.entitlements` (used by Debug and Profile) adds `cs.allow-jit` and `network.server`. | `macos/Runner/Release.entitlements`, `DebugProfile.entitlements`; `project.pbxproj:584,716,736` |
| R4 | `Info.plist` has the microphone text, the OAuth URL scheme and `LSMinimumSystemVersion = $(MACOSX_DEPLOYMENT_TARGET)`. It has no `ITSAppUsesNonExemptEncryption`, no `LSApplicationCategoryType` and no `NSCameraUsageDescription`. Deployment target is 12.0 in the project and the Podfile. | `macos/Runner/Info.plist`; `project.pbxproj:570,652,702`; `macos/Podfile:1` |
| R5 | **Minimum macOS of bundled binaries, measured on a local Release build (`zip_broadcast.app`, built 2026-10-29, before Unit 15, so indicative only)**: `sqlite3.framework` 13.0 and `objective_c.framework` 13.0, both against the 12.0 target. `FlutterMacOS`, `App`, `desktop_multi_window` and `flutter_secure_storage_macos` are 12.0; `WebRTC` 10.15/11.0; `libsherpa-onnx-c-api.dylib` 10.14/11.0; `libswift_Concurrency.dylib` 11.0, 13.1 and 14.0 (several slices reported). The same two frameworks are 13.0 in a local Debug build (arm64 only, newer). The plugin metadata minimums are all 10.11 to 11.0. `docs/PLATFORM_SETUP.md` already says "macOS 13+". #77 (closed 2026-12-09) concerned an earlier library. | `vtool -show-build` on `build/macos/Build/Products/Release` and `Debug`; plugin podspecs and `Package.swift` files in the pub cache; `docs/PLATFORM_SETUP.md:18` |
| R6 | The release app is universal (`x86_64 arm64` for the executable and every framework above except the arm64-only Debug `sqlite3` and `objective_c`). `ONLY_ACTIVE_ARCH = YES` is set for Debug only. | `lipo -archs`; `project.pbxproj:654` |
| R7 | The macOS binary links the native `WebRTC.framework`, `libsherpa-onnx-c-api.dylib` and a `sqlite3` framework built by the package's build hook. Plugins registered: `app_links`, `desktop_multi_window`, `device_info_plus`, `flutter_secure_storage_macos`, `flutter_webrtc`, `local_auth_darwin`, `package_info_plus`, `record_darwin`, `screen_retriever_macos`, `shared_preferences_foundation`, `speech_to_text`, `url_launcher_macos`, `wakelock_plus`. | `macos/Flutter/GeneratedPluginRegistrant.swift`; `build/macos/.../Frameworks` |
| R8 | **Unit 11's iOS export-compliance audit already covers `zip_broadcast`'s `lib/` tree and the WebRTC plugin and the Supabase signaling services in `zip_core`**, and James Petersen ratified it on 2026-12-03 (hashing, OS Keychain, TLS, standard JWT signature verification, IETF DTLS-SRTP). It has zero implementation hits for `aes|gcm|cipher|encrypt|hmac|rsa|ecdsa|privatekey|publickey`. A re-run today of the same grep over `zip_core/lib`, `zip_broadcast/lib` and `zip_captions/lib` finds crypto-family imports only in the model installer (`crypto` for SHA-256). Unit 3.1's signaling code adds no cipher: the only reference is a comment. **Two gaps in that table for Zip Broadcast**: `obs_websocket` is classed "zip_broadcast dev tooling, not in the shipped binary", but it is now a runtime dependency (`pubspec.yaml`, `obs_connection_notifier.dart:8`); and the OBS connection is plain `ws://` with a SHA-256 challenge-response (`obs_websocket_base.dart:149,208-210`; hashing, not encryption). The browser source is plain HTTP. | `evidence/group-f-ios-prep.md` rows 44 to 54; this session's grep; `obs_websocket-5.2.3+2` |
| R9 | **iOS precedent for the camera string**: App Store Connect rejected iOS build 2 (ITMS-90683) because the bundled WebRTC framework references camera APIs and the app had no `NSCameraUsageDescription`. The fix was a string saying the app does not record video. The macOS `Info.plist` has none, and the same `WebRTC.framework` is bundled. | `release-log.md` (2026-12-06 row); `packages/zip_captions/ios/Runner/Info.plist:58-59` |
| R10 | `flutter_secure_storage` 9.2.4 defaults to the data-protection keychain on macOS (`useDataProtectionKeyChain = true`), and both call sites use the default `const FlutterSecureStorage()`. The OBS password (`obs.password`) and the desktop auth session (`SecureDesktopLocalStorage`) use it. Whether a sandboxed Mac App Store build needs `keychain-access-groups` or gets what it needs from the provisioning profile is unconfirmed; it is a signed-build audit item (definition scope 2). | `macos/Classes/FlutterSecureStoragePlugin.swift:139-142`; `options/macos_options.dart:10`; `broadcast_providers.dart:24`; `secure_desktop_local_storage.dart:19` |
| R11 | Saved transcripts use `getApplicationDocumentsDirectory()` and the model store uses `getApplicationSupportDirectory()`: both inside the sandbox container, so neither needs a file-access entitlement. No file picker is used. | `transcript_providers.dart:21`; `local_stt_providers.dart:81` |
| R12 | `main()` calls `Supabase.initialize(url: supabaseUrl, ...)` at startup, and `supabaseUrl` defaults to `http://localhost:54321`. Whether that call, or anything else on the launch path, sends a request to localhost with no stored session is **not yet verified**. Sign-in and broadcasting are the only app features that need the backend. The external-display window deliberately does not initialise Supabase. The OBS client defaults to `localhost:4455` and the browser source URL to `http://localhost:<port>/`; both are local features, not the backend. | `main.dart:49-57`; `supabase_config.dart:10`; `turn_config.dart:18`; `obs_settings.dart:17` |
| R13 | Measurement targets already approved for the engine (Unit 15): caption delay p90 at or below 1.0 s and no chunk more than 2.0 s behind live (PERF-01); a 60-minute sustained session with resident memory rising by no more than 10% after the first 15 minutes (PERF-04). **No in-app delay or memory report exists in `zip_core` or `zip_broadcast`** (searched 2026-12-12), so a tester using a TestFlight build has no built-in way to read either. | `local-model-stt/nfr-requirements/nfr-requirements.md` rows PERF-01, PERF-04, OBS-02; grep of `lib/` |

## Facts from the platform documentation (fetched 2026-12-12)

| # | Fact | Source |
|---|---|---|
| P1 | macOS apps can be uploaded with Xcode (14 or later), `altool`, Transporter or the App Store Connect API; the macOS app target is built with Xcode 6 or later. Each upload needs a unique build string, and the bundle ID and version associate the build with the app record. | developer.apple.com/help/app-store-connect: Upload builds |
| P2 | TestFlight for Mac needs apps built with Xcode 13 or later. Builds must include application identifiers within the provisioning profiles to be eligible for TestFlight. Internal testers: up to 100 App Store Connect users. Builds can be tested for 90 days. Export compliance applies to TestFlight builds. | TestFlight overview |
| P3 | Flutter's macOS release path: set the bundle ID in `macos/Runner/Configs/AppInfo.xcconfig`; the App Category "cannot be none"; run `flutter build macos`, open `macos/Runner.xcworkspace`, **Product > Archive**, **Validate App**, then **Distribute App**. `--build-name` sets `CFBundleShortVersionString` and `--build-number` sets `CFBundleVersion`. Automatic signing and a team are the default. The Codemagic path needs a Mac App Distribution and a Mac Installer Distribution certificate, a `.pkg` made with `productbuild`/`productsign`, and an API key. | docs.flutter.dev/deployment/macos (page for Flutter 3.50, updated 2026-07-31; our pin is 3.47.9) |
| P4 | Unit 11 recorded (P7, P11): Apple says the encryption determination, and any claimed exemption, is the developer's responsibility; a build with no encryption answer is "Missing Compliance". | Unit 11 plan P7 |

## Context

- The definition's scope item 4 and Question 8 say Zip Broadcast "adds WebRTC and the signaling privacy code" to what Zip Captions has. R8 shows that Unit 11's audit already covered both for all three packages. The real new items for Zip Broadcast are `obs_websocket` (now a runtime dependency) and the macOS binaries (`WebRTC.framework`, `libsherpa-onnx-c-api.dylib`). Question 6 is written on that basis.
- R5 may show that the 12.0 target is wrong, not only that a library is newer. It is a design question (Question 9), not a bug to patch silently.

---

## Questions

Please put a letter after each `[Answer]:` tag. The recommended option is first and marked. Where none fits, choose the last option and describe it. Opus is recommended for reviewing the answers to Questions 1 to 8.

## Question 1 (who touches the signing material)
The Apple Distribution certificate's private key, the Mac App Store provisioning profile and your Apple ID credentials are the secrets in this unit. The release-build audit (definition scope 2) also needs a signed build.

A) **(Recommended)** You run every step that signs, archives or uploads, in your own Xcode and Terminal on the build Mac, as in Unit 11's iOS work (NFR-U11-P-03). The certificate private key stays in your login keychain and the profile stays where Xcode puts it. No AI session reads, prints, exports or asks for a certificate, key, profile, `.p12`, keychain item, Apple ID or app-specific password. I read only non-secret output that you paste or that I produce from the signed app: `codesign -d --entitlements -`, `codesign -dv`, `spctl`, `otool`, `vtool`, `lipo` and `plutil`. The team ID `6RFWZWPM8H` is a public identifier and is committed as `DEVELOPMENT_TEAM`, as for iOS.
B) As A, but I may also run the unsigned and ad-hoc-signed builds in my shell. Anything signed with the distribution identity still runs only in your terminal.
C) Other (please describe after [Answer]: tag below)

[Answer]:  A

## Question 2 (signing and upload path)
Per P3, Flutter's documented macOS path is `flutter build macos`, then Xcode **Product > Archive**, **Validate App**, **Distribute App**. Xcode makes the signed package and uploads it, so the Mac Installer Distribution certificate and any `.pkg` handling stay inside Xcode. The command-line path (`productbuild`, `productsign`, `app-store-connect publish`) needs that installer certificate, a Python tool (`codemagic-cli-tools`, a new dependency) and an API key.

A) **(Recommended)** The Xcode path with **automatic signing** (the Flutter default and Unit 11's iOS choice, IOS-01). `DEVELOPMENT_TEAM = 6RFWZWPM8H` is committed for the Runner target. Release builds use the Apple Distribution identity; Xcode fetches the Mac App Store profile on archive. Version and build come from `flutter build macos --build-name 0.1.0 --build-number N`, with N from the shared release log (the Unit 11 rule). No API key is created and no new dependency is added.
B) The Xcode path with **manual signing**: you create the Mac App Store profile in the developer portal and name it in the project. This pins a profile name in the repository and breaks when the profile renews.
C) The command-line path, so a later CI lane can reuse it. Needs a new dependency and an API key.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 3 (the entitlement policy)
`Release.entitlements` is `app-sandbox`, `network.client`, `device.audio-input` (R3). The definition adds `network.server` for the browser source (Q4 A). The signed app also receives entitlements from the provisioning profile (the application identifier and team identifier), which are not in the source file and are what TestFlight requires (P2). `DebugProfile.entitlements` has `cs.allow-jit` and `get-task-allow` is present in debug-signed builds; neither belongs in a distribution build.

A) **(Recommended)** An exact allow-list. The source `Release.entitlements` holds exactly the four keys above, and the **signed release app** is checked too: its entitlements (`codesign -d --entitlements -`) may hold only those four plus the application and team identifiers the profile adds, and never `cs.allow-jit`, `get-task-allow` or any `temporary-exception` key. Any other key is added only with an audit-evidence row (the symptom seen in the signed build, the entitlement, Apple's documentation for it), approved by you before it is committed. The guard fails by naming the key, never a value.
B) The allow-list on the source file only.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 4 (the keychain remedy, decided before the audit)
R10: the OBS password and the auth session use the data-protection keychain by default. If the signed release audit shows they cannot be stored (the usual symptom is a missing-entitlement keychain error), the remedy touches secret storage, which AGENTS.md says needs your approval of the approach first. Deciding the remedy now keeps the audit from stopping mid-way.

A) **(Recommended)** If the audit shows a keychain failure, add `keychain-access-groups` limited to the app's own group (`$(AppIdentifierPrefix)app.zipcaptions.broadcast`) and nothing else, record the evidence row (Question 3 A), and re-run the keychain checks on the signed build. No Dart or plugin change. If the app's own group is not enough, stop and ask.
B) Change the app's secure storage options (for example `useDataProtectionKeyChain: false`) so no entitlement is needed. This is a code change in security-critical storage and loses the data-protection keychain's isolation.
C) Do not decide now; stop at the audit and ask.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 5 (what the audit may add to `Info.plist`, and the camera string)
R9: the iOS build was rejected until the app carried a camera usage string, because the bundled WebRTC framework references camera APIs. The macOS app bundles the same framework and has no string. Apple's Mac validation is not documented in the pages checked, so whether it rejects is a result, not a fact.

A) **(Recommended)** Do not add it speculatively. The first **Validate App** decides. If validation or App Store Connect asks for `NSCameraUsageDescription`, add the same honest text as iOS ("Zip Broadcast does not record video. This message is required because a bundled component (WebRTC) references camera APIs.") and record the build as a delivery note. Add no camera entitlement unless the audit shows a camera call (none is expected). `LSApplicationCategoryType = public.app-category.productivity` is added regardless (Q8 A; P3: the category cannot be none).
B) Add the camera string now, to avoid a rejected build number.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 6 (export compliance for Zip Broadcast)
R8: Unit 11's audit and your 2026-12-03 ratification already cover the three `lib/` trees, `flutter_webrtc` and the signaling services. The new items are `obs_websocket` and the macOS binaries. `ITSAppUsesNonExemptEncryption` is set to `false` only if every item is exempt; otherwise we stop and ask (Q8 A, and NFR-U11-IOS-04).

A) **(Recommended)** Re-run Unit 11's four-step audit over the current dependency set and the macOS binaries. Carry over Unit 11's classifications as ratified (hashing, OS Keychain, TLS, standard JWT signature verification, IETF DTLS-SRTP) without asking again, and classify only what is new or changed: `obs_websocket` (SHA-256 challenge for authentication, plain `ws://`; classed as authentication hashing), the browser source (plain HTTP, no cryptography), `sherpa_onnx`, `record`, `speech_to_text`, `local_auth_darwin`, and the native frameworks (`strings`/`nm` on `WebRTC.framework`, `libsherpa-onnx-c-api.dylib` and `sqlite3.framework` for crypto code the Dart tree does not show). Each new item gets a documented source. If any item is not clearly exempt, the key is not added and you decide. The audit's result and sources are recorded in the NFR Requirements artifacts.
B) Re-ratify everything from scratch, as if Unit 11's audit had not run.
C) Copy the Zip Captions answer without a new audit. (The definition's Q8 already rejected this.)
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 7 (release guards, and where they run)
Unit 11 had a signing guard and a manifest guard (`tool/check_release_manifest.sh`). The macOS equivalents must fail by naming a key or a setting, never a value, and CI must stay unsigned. The guards can read three things: the source files (project settings, entitlements, `Info.plist`), the unsigned release app that CI builds, and the signed app on the build Mac.

A) **(Recommended)** Two guards. (1) A **source guard** that runs in CI against the committed files, with no signing: bundle ID is `app.zipcaptions.broadcast` and `.RunnerTests`; `DEVELOPMENT_TEAM` is set; `Release.entitlements` equals the allow-list (Q3); `Info.plist` has the category and the export key with the audited value; no debug-only entitlement in Release. (2) A **signed-app guard** that you run on the build Mac before Validate: it reads `codesign -d --entitlements -` and the app's `Info.plist` and `vtool` output, and checks the signed entitlements (Q3), that no binary in the bundle needs a macOS newer than the deployment target (Question 9), and that `Info.plist` matches. Both name the offending key, entitlement or file and never print a value. The shape and file names are decided at Infrastructure Design.
B) The signed-app guard only, run by hand.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 8 (the "Not available in this alpha" notice: what it must guarantee)
Q5 A says sign-in and broadcasting show "Not available in this alpha" instead of failing against `localhost`. R12 shows `main()` calls `Supabase.initialize` with the `localhost` URL at launch, and it is not yet known whether that sends a request.

A) **(Recommended)** Three guarantees, each tested in Code Generation. (1) **No request to `localhost` from the notice path**: opening sign-in or broadcasting, and tapping its controls, makes no network call at all, proved by a test with a recording HTTP/socket double that fails on any request. (2) **No request to the backend at launch or while captioning** in the alpha build: the audit checks whether `Supabase.initialize` sends anything with no stored session, and if it does, Code Generation stops it in the alpha build (for example by not initialising the backend client until Unit 12). Loopback traffic that is the product itself (the browser source on the app's own port, the OBS connection on `localhost:4455`) is not "a request to the backend" and is unaffected. (3) The notice is the same text in every place it appears, comes from the ARB file, contains no error detail and says nothing about a server address. The notice is removed by Unit 12 with one change.
B) Guarantee only (1), the notice path.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 9 (the minimum macOS version)
R5 shows `sqlite3.framework` and `objective_c.framework` with a minimum of macOS 13.0 while the app declares 12.0 (`LSMinimumSystemVersion = 12.0`). On a Mac running macOS 12 the app would be offered by TestFlight and then fail to load a framework. `docs/PLATFORM_SETUP.md` says "macOS 13+". #77 was closed for an earlier library. The numbers come from an October build and a newer Debug build, so a fresh Release build is needed to settle them.

A) **(Recommended)** The requirement is "the deployment target equals the highest minimum of any binary in the signed bundle". The first Code Generation step re-measures every Mach-O file in a fresh Release build (`vtool -show-build`, not plugin metadata). If any needs more than 12.0, the deployment target and `Podfile` platform are raised to the highest value (13.0 by R5), `docs/PLATFORM_SETUP.md` is already consistent, and the signed-app guard (Q7) enforces the rule from then on. The Intel and Apple silicon slices are both measured. A library that cannot meet the target is replaced or the target is raised; it is never ignored.
B) Keep 12.0 and tell testers they need macOS 13; no project change.
C) Raise the target to 13.0 now without re-measuring.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 10 (the alpha gate's measurable thresholds)
Q7 A set the session list. R13 shows Unit 15 already set the engine's numbers, and that a TestFlight build has no built-in way for a tester to read delay or memory.

A) **(Recommended)**
- **Duration**: one continuous captioning session of at least 60 minutes (wall clock from "listening" to stop), screen on, on mains power, real speech throughout (a person speaking, or a recorded programme played into the microphone), started from the TestFlight install on a cold launch.
- **Delay**: measured at minutes 1 to 5 and again at minutes 55 to 60, at least ten sentences each, by recording the screen and the audio together (QuickTime) and reading the gap from the end of each sentence to its caption. Threshold: p90 at or below 1.0 s and no sentence more than 2.0 s late at both times, which are Unit 15's own limits (PERF-01).
- **Memory**: resident memory of the app process read from Activity Monitor (or `ps`) at minute 5 and minute 60. Threshold: no more than 10% above the minute-5 value (Unit 15's PERF-04 rule, applied from minute 5 because a tester reads it by hand).
- **USB microphone**: a real USB microphone used as an input, unplugged during the session and plugged back in. Pass: the app shows the input as gone, captions from the other input (or the stop notice) as designed, and captions from the microphone again after it returns, within 10 s of plugging it in, without restarting the app.
- Numbers go into the evidence file; no transcript text goes into it. Over a threshold is a recorded failure, not a silent pass.
B) As A, but add an in-app measurement report so the numbers are exact. This is new code and a new surface in a packaging unit, and it needs its own requirements.
C) As A, with different numbers (please give them after [Answer]: tag below).
D) Other (please describe after [Answer]: tag below)

[Answer]: A but the USB microphone is optional

## Question 11 (what else the gate must record)
The definition lists the browser source in OBS, the pop-out, an external display and the saved transcript.

A) **(Recommended)** Each item gets a pass or fail line with the device and OS in the evidence file: OBS shows the browser source and its captions for at least 5 minutes (a plain `http://localhost:<port>/` URL, because that is what the app shows); the pop-out window appears and stays on top; an external display shows the overlay and survives being unplugged and replugged; the saved transcript opens and its length matches the session. The tester runs on the TestFlight build, not a local build, and the build number shown by TestFlight is recorded. The Intel Mac is not required (Q6 A). A tester's report names the device model and macOS version and never quotes caption text.
B) As A, but without the external display unplug test.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 12 (other non-functional requirements for a signed build)
A signed, sandboxed release build changes how the app is installed and how it fails.

A) **(Recommended)** Four requirements. (1) **Fail closed**: a release build with no `DEVELOPMENT_TEAM`, or with the ad-hoc identity, fails the source guard, and a signed build whose entitlements differ from the allow-list fails the signed-app guard (SECURITY-09, 15). (2) **Logs**: nothing the app prints in a release build contains a secret or caption text (existing constraint); the audit checks Console output of the signed release app for both during the session, by looking for the OBS password and a known test sentence. (3) **Supply chain**: the signed bundle's frameworks come only from `pubspec.lock` and CocoaPods/SwiftPM pins already in the repository; any new dependency still needs your approval (SECURITY-10). The Dependabot alert check and the Flutter and Dart advisory check of `docs/RELEASING.md` run before each upload. (4) **Reliability**: a clean install from TestFlight launches, asks for the microphone once, captions, quits and relaunches with its settings kept (they live in the container under the new bundle ID).
B) Fewer: only (1) and (4).
C) Other (please describe after [Answer]: tag below)

[Answer]: A
