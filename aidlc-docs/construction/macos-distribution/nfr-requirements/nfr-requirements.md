# NFR Requirements: Unit 16, macOS Distribution (Zip Broadcast Alpha)

**Date**: 2026-12-13 (revised the same day after James Petersen's decisions; see "Decisions of 2026-12-13" below). **Model**: Opus (signing, entitlements, secrets and export-compliance review).
**Inputs**:
- `plans/macos-distribution-nfr-requirements-plan.md`: facts R1-R13 and P1-P4, answers Q1-Q12 (Q1-Q9, Q11, Q12 A; Q10 A with the USB microphone optional);
- `plans/macos-distribution-nfr-requirements-clarification-questions.md`: C1 A, C2 A, C3 A;
- the Unit 16 definition (`inception/application-design/phase2-unit-of-work.md`, Unit 16, Q1-Q11 all A);
- Unit 11's NFR Requirements and Amendments 1 and 2 (`internal-alpha-distribution/nfr-requirements/nfr-requirements.md`), as the precedent and the source of the standing rules in section 1.

**Scope**: `zip_broadcast` on macOS, TestFlight internal testing only. Packaging unit: the macOS project (bundle ID, team, entitlements, `Info.plist`, deployment target), the release guards, the "Not available in this alpha" notice and its ARB string. No Functional Design and no NFR Design (Units Generation Q11 A).

**Re-verified 2026-12-13** (`feature/macos-distribution` at `d2346a7`; nothing has merged to `develop` since): `Release.entitlements` is still `app-sandbox`, `network.client`, `device.audio-input`; `DebugProfile.entitlements` adds `cs.allow-jit` and `network.server`; `Info.plist` has no `ITSAppUsesNonExemptEncryption`, `LSApplicationCategoryType` or `NSCameraUsageDescription`; the bundle ID is `com.zipcaptions.zipBroadcast`; no `DEVELOPMENT_TEAM`; Release signs ad hoc (`CODE_SIGN_IDENTITY = "-"`, Runner `CODE_SIGN_STYLE = Automatic`; the two `Manual` lines belong to the Flutter Assemble aggregate target); deployment target 12.0 in the project and the `Podfile`; `main()` calls `Supabase.initialize` before `runApp`; `obs_websocket` 5.2.3+2 is imported at runtime (`obs_connection_notifier.dart:8`); Flutter is pinned to 3.47.9 in every workflow. Nothing was built, signed or launched for this stage.

## Decisions of 2026-12-13 (after the first presentation)

James Petersen, verbatim: "A, and yes to findings 1, 2 and 3. We've already determined that CI for mobile is unreliable, I think it makes sense to consider the same for desktop and not rely on CI to gate things provided we're running those gates on the local development machine."

- **Browser source, Option A**: the blocking findings F1 to F3 become requirements NFR-U16-BSRC-01 to 03 (section 11).
- **Finding 1 (CI and the committed team)**: accepted, and resolved by the local-gate decision: CI never signs and is advisory for this unit; the local gate is authoritative (NFR-U16-P-08, SIGN-04, GUARD-01).
- **Finding 2**: the "only if Validate asks" rule applies to `NSSpeechRecognitionUsageDescription` as well as the camera string (PLIST-03).
- **Finding 3**: Q1 A means no AI session runs a build that signs, ad hoc included (P-03).
- This changes Q7 A on one point: the source guard runs in the local gate, not in CI as the gate.

## How traceability was resolved

No AI-DLC engine is installed (`aidlc-project-rules/approach.md`), so the stage page's `sensor-traceability` command was not run. `traceability.json` was written by hand in the page's format, as Unit 15 did:
- **Upstream set**: every NFR in `inception/requirements/phase1-requirements.md` (prefix `P1:`) and `phase2-requirements.md` (prefix `P2:`). `phase2-unit-of-work-story-map.md` has no Unit 16 rows (checked), so it adds none.
- **IDs**: the project convention `NFR-U16-<category>-nn` is used in place of the page's `NFRx.y`. Each row names the inception NFR it refines in the **Refines** column, and its source answer in the **Source** column. A requirement with no inception parent (most of the signing and store work) traces to its answer only and shows "none" under Refines.
- Each upstream NFR is `OK` with its targets, or `N/A` with the reason.

## 1. Binding principles (Unit 11 standing rules, carried over)

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-P-01 | none | **Follow each platform's documented requirements.** Every signing, archive, validation, upload and store-declaration step is checked against current Apple and Flutter documentation at Infrastructure Design and again at Code Generation, and the source is cited. Nothing is written from memory. | NFR-U11-P-01 |
| NFR-U16-P-02 | none | **No signed build is ever public.** The signed `.app` and archive stay on the build Mac (in the gitignored `build/` folder or Xcode's archive store). They reach testers only through TestFlight: never committed, never a workflow artifact or release asset, never sent anywhere else. | NFR-U11-P-02 (Amendment 1) |
| NFR-U16-P-03 | none | **Custody of signing material.** James Petersen runs every step that signs, archives, validates or uploads, in his own Xcode and Terminal on the build Mac. The Apple Distribution private key stays in his login keychain and the profile where Xcode puts it. No AI session reads, prints, exports or asks for a certificate, private key, provisioning profile, `.p12`, keychain item, Apple ID or app-specific password. An AI session reads only non-secret output from the built or signed app (`codesign -d --entitlements -`, `codesign -dv`, `spctl`, `otool`, `vtool`, `lipo`, `plutil`, and `strings`/`nm` for EXP-03). The team ID `6RFWZWPM8H` is a public identifier and is committed. **Reading of Q1 A** (Q1 B was not chosen): an AI session also does not run a build that signs, including an ad-hoc or development-signed Release build; the owner produces the bundle that the AI inspects. Confirmed by James Petersen on 2026-12-13 (finding 3). **Narrowed by Amendment 1** (the macOS integration test's ad-hoc Debug build). | Q1 A; NFR-U11-P-03 (Amendment 1); Amendment 1 |
| NFR-U16-P-04 | none | **Internal testers only**: a TestFlight internal group for the Mac app, no external testers, no Mac App Store release. | Definition Q2 A; NFR-U11-P-04 |
| NFR-U16-P-05 | none | **No new dependency** without James Petersen's approval. The Xcode path needs none; `codemagic-cli-tools` and an App Store Connect API key are not introduced (Q2 C rejected). | Q2 A; NFR-U11-P-05 (Amendment 1) |
| NFR-U16-P-06 | none | **Approach before implementation.** Signing and entitlements are security-critical (AGENTS.md). Approving this stage approves the requirements; Infrastructure Design's guard shapes and runbook, and any entitlement added under ENT-03 or ENT-04, are approved before they are committed. | AGENTS.md; Q3 A |
| NFR-U16-P-07 | none | **QA through the app's own flows, on the store-installed build.** The gate runs on the TestFlight install, not a local build. Reports name the device model and macOS version and never quote caption text. | NFR-U11 section 7; definition Q7 A; Q11 A |
| NFR-U16-P-08 | none | **Local gates are authoritative; CI is advisory.** Every gate this unit relies on (analyze, unit and widget tests, the `zip_broadcast` macOS integration test, the source guard GUARD-01) runs on the local development machine before each PR and before each upload, and its result is recorded (the PR description, the release-log row). A red or missing CI run on macOS does not block when the local gate passed and is recorded; a red local gate always blocks. Mobile already works this way (`tool/prerelease_tests.sh`, 2026-12-08). CI may keep running the same checks for information. **Who runs it: see Amendment 1.** | Decisions of 2026-12-13; Amendment 1 |

## 2. Identity, signing and versioning

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-SIGN-01 | P1:NFR-5.1, P2:NFR-8.1 | Bundle ID `app.zipcaptions.broadcast` for the app and `app.zipcaptions.broadcast.RunnerTests` for its tests, changed in `AppInfo.xcconfig` and all three `RunnerTests` configurations **before** the identifier is registered with Apple. The OAuth URL scheme `io.zipcaptions.broadcast` is unchanged. Settings saved by earlier debug builds do not carry over (developers only). | Definition Q3 A; R1 |
| NFR-U16-SIGN-02 | none | **Xcode path with automatic signing**: `DEVELOPMENT_TEAM = 6RFWZWPM8H` committed for the Runner target; Release uses the Apple Distribution identity; Xcode fetches the Mac App Store profile on archive. Release flow: `flutter build macos --build-name 0.1.0 --build-number N`, then in `macos/Runner.xcworkspace` **Product > Archive**, **Validate App**, **Distribute App** (P3). No profile name is pinned in the repository. **Amended by Amendment 2** (Release configuration only; which copy carries the Apple Distribution identity; the order of the release flow). | Q2 A; P3; Amendment 2 |
| NFR-U16-SIGN-03 | none | **Build numbers per app** (C3 A): Zip Broadcast has its own increasing sequence starting at **1**, recorded in the existing `internal-alpha-distribution/infrastructure-design/release-log.md`, with the app named in every new row. Each upload needs a number higher than the last for that app (P1). `docs/RELEASING.md` changes to "per app" only at Documentation Refinement, with James Petersen's per-change approval. | C3 A; P1; NFR-U11-REL-04 (Amendment 1) |
| NFR-U16-SIGN-04 | none | **CI never signs, and is not the gate.** No signing material is ever on a hosted runner. `build-verify.yml` runs a plain `flutter build macos` (Release) and `desktop-tests.yml` runs integration tests on `macos-26`; once `DEVELOPMENT_TEAM` is committed with automatic signing (SIGN-02), these jobs are likely to look for a team identity the runner does not have (finding 1, accepted). They are advisory (P-08): Infrastructure Design decides whether they are adjusted to build unsigned, reduced, or left to report, but no gate depends on them, and no workaround may put signing material on a runner. | Definition scope 3; decisions of 2026-12-13; `build-verify.yml:101-134` |
| NFR-U16-SIGN-05 | P1:NFR-5.1 | **Universal build** (`x86_64 arm64`, R6). Apple silicon is verified on the build Mac; Intel is supported but not verified unless a tester has an Intel Mac. | Definition Q6 A; R6 |
| NFR-U16-SIGN-06 | none | **No Developer ID, hardened runtime, notarisation or DMG** in this unit (a later unit, before any public download). Infrastructure Design confirms from Apple's documentation that the Mac App Store and TestFlight path needs none of them, and cites it (P-01). | Definition Q2 A, out of scope |

## 3. Entitlements

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-ENT-01 | none | **Source allow-list.** `Release.entitlements` holds exactly `com.apple.security.app-sandbox`, `com.apple.security.network.client`, `com.apple.security.network.server` (added for the browser source) and `com.apple.security.device.audio-input`. The Release configuration's `CODE_SIGN_ENTITLEMENTS` names `Runner/Release.entitlements`. | Q3 A; definition Q4 A; R3 |
| NFR-U16-ENT-02 | none | **Signed-app allow-list.** The signed release app's entitlements (`codesign -d --entitlements -`) hold only the four keys of ENT-01, plus the application identifier and team identifier that the provisioning profile adds. The exact key names are taken from the first signed build and Apple's documentation at Infrastructure Design. Never present: `com.apple.security.cs.allow-jit`, `com.apple.security.get-task-allow`, or any `temporary-exception` key. | Q3 A; P2 |
| NFR-U16-ENT-03 | none | **Adding any other entitlement** needs an audit-evidence row (the symptom seen in the signed build, the entitlement, Apple's documentation for it), approved by James Petersen before it is committed. | Q3 A; definition Q4 A |
| NFR-U16-ENT-04 | P2:NFR-3.8 | **Keychain remedy, decided in advance.** If the signed release audit shows the OBS password (`obs.password`) or the desktop auth session (`SecureDesktopLocalStorage`) cannot be stored or read (a missing-entitlement keychain error), add `keychain-access-groups` limited to the app's own group, `$(AppIdentifierPrefix)app.zipcaptions.broadcast`, and nothing else; record the ENT-03 evidence row; re-run the keychain checks on the signed build. No Dart or plugin change, and `useDataProtectionKeyChain` stays at its default. If the app's own group is not enough, stop and ask. | Q4 A; R10 |
| NFR-U16-ENT-05 | none | **No camera entitlement** (`device.camera`) unless the audit shows a camera call; none is expected. | Q5 A |
| NFR-U16-ENT-06 | none | `DebugProfile.entitlements` keeps `cs.allow-jit` for Flutter debug and profile builds; the guards (GUARD-01, GUARD-02) make sure it never reaches the Release configuration or the signed app. | Q3 A |

## 4. `Info.plist` and store keys

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-PLIST-01 | none | `LSApplicationCategoryType = public.app-category.productivity`, added regardless of the audit (Flutter: the category cannot be none). | Definition Q8 A; Q5 A; P3 |
| NFR-U16-PLIST-02 | none | `ITSAppUsesNonExemptEncryption` is added **only after** the EXP audit and James Petersen's determination. It is `false` only if every item is exempt; otherwise it is not added and he decides. Until it has an answer a build is "Missing Compliance" (P4). | Q6 A; definition Q8 A; NFR-U11-IOS-04 |
| NFR-U16-PLIST-03 | none | **No usage string added speculatively.** `NSCameraUsageDescription` is added only if **Validate App** or App Store Connect asks for it, with the iOS text adapted: "Zip Broadcast does not record video. This message is required because a bundled component (WebRTC) references camera APIs." The rejected or warned build is a delivery note in the release log. **Same rule for a second key** (confirmed by James Petersen, 2026-12-13, finding 2): `speech_to_text` is still linked into the macOS app through `zip_core` (R7) and the macOS `Info.plist` has no `NSSpeechRecognitionUsageDescription` (Zip Broadcast does not use Apple speech recognition since Unit 15). If validation asks for it, the string says the app does not use Apple speech recognition, and the case is recorded the same way. | Q5 A; R7, R9; decisions of 2026-12-13 |
| NFR-U16-PLIST-04 | P1:NFR-5.1 | **Minimum macOS = the highest minimum of any binary in the bundle.** `LSMinimumSystemVersion` comes from `MACOSX_DEPLOYMENT_TARGET`, which, with the `Podfile` platform, equals the highest `minos` of every Mach-O file in a fresh Release build, read with `vtool -show-build` (not plugin metadata), on both the Intel and the Apple silicon slices. R5's 13.0 for `sqlite3.framework` and `objective_c.framework` comes from an October build, made before Unit 15, so the **first Code Generation step re-measures** it. If anything needs more than 12.0, the target and the `Podfile` are raised to that value. A library that cannot meet the target is replaced or the target is raised; it is never ignored. `docs/PLATFORM_SETUP.md` ("macOS 13+") is checked against the result at Documentation Refinement. | Q9 A; R5 |

## 5. Export-compliance audit (requirements for Code Generation)

Unit 11's iOS audit (`internal-alpha-distribution/evidence/group-f-ios-prep.md`, ratified by James Petersen on 2026-12-03) is the base. This unit repeats its four steps for Zip Broadcast over the current dependency set and the macOS bundle.

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-EXP-01 | none | **Carried over as ratified, not asked again**: hashing (`crypto`, SHA-256 in the model installer), the OS Keychain (`flutter_secure_storage`), TLS (`supabase_flutter` and HTTP clients), standard JWT signature verification (`dart_jsonwebtoken`, present in the lock file), and IETF DTLS-SRTP (`flutter_webrtc`), together with the signaling privacy code (Unit 3.1: no cipher, only a comment). The audit re-runs Unit 11's grep (`aes|gcm|cipher|encrypt|hmac|rsa|ecdsa|privatekey|publickey`) over `zip_core/lib` and `zip_broadcast/lib`, and confirms that no new hit has appeared. | Q6 A; R8 |
| NFR-U16-EXP-02 | none | **Classified anew, each with a cited source**: `obs_websocket` 5.2.3+2 (SHA-256 challenge-response for authentication, plain `ws://`: authentication hashing); the browser source (plain HTTP on loopback, no cryptography); `sherpa_onnx` 2.0.3; `record` 7.2.0; `speech_to_text` 7.5.0; `local_auth_darwin` 1.6.1. | Q6 A |
| NFR-U16-EXP-03 | none | **Native-framework check**: `strings` and `nm` on `WebRTC.framework`, `libsherpa-onnx-c-api.dylib` and `sqlite3.framework` in the Release bundle, for cryptographic code that the Dart tree does not show (for example BoringSSL inside WebRTC, which is the DTLS-SRTP stack already carried over in EXP-01). Every other non-Apple Mach-O file in `Contents/Frameworks` is listed with its classification. Run on the bundle the owner builds (P-03). | Q6 A; R7 |
| NFR-U16-EXP-04 | none | **Correction recorded**: Unit 11's audit table classes `obs_websocket` as "zip_broadcast dev tooling, not in the shipped binary". It is a runtime dependency (`pubspec.yaml:39`, `obs_connection_notifier.dart:8`). Unit 16's audit record states the correction; Unit 11's evidence file is left as written (history). | R8 |
| NFR-U16-EXP-05 | none | **Outcome rule**: if every item is exempt, the result, the sources and the proposed `false` go to James Petersen, and PLIST-02 is committed after his determination. If any item is not clearly exempt, stop; the key is not added and he decides. The result and sources are appended to this file as an amendment. | Q6 A; definition Q8 A |

## 6. The alpha notice and network behaviour

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-NET-01 | P1:NFR-2.3, P2:NFR-4.1 | **No request from the notice path.** Sign-in and broadcasting stay visible and show "Not available in this alpha". Opening them and tapping their controls makes no network call at all, proved in Code Generation by a test with a recording HTTP and socket double that fails on any request. | Q8 A (1); definition Q5 A |
| NFR-U16-NET-02 | P1:NFR-2.1 | **No backend request at launch or while captioning** in the alpha build. The audit checks whether `Supabase.initialize` (called in `main()` before `runApp`, with the `http://localhost:54321` default) sends anything when there is no stored session. If it does, Code Generation stops it in the alpha build (for example by not initialising the backend client until Unit 12). Loopback traffic that is the product itself (the browser source on the app's own port, the OBS connection on `localhost:4455`) is not a backend request and is unaffected. | Q8 A (2); R12 |
| NFR-U16-NET-03 | none | **One notice text**: the same string everywhere it appears, from `l10n/arb/app_en.arb` (British English) through `flutter gen-l10n`, with no error detail and no server address. Unit 12 removes the notice in one change. | Q8 A (3) |

## 7. Release guards

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-GUARD-01 | none | **Source guard, run in the local gate, unsigned.** It reads only the committed files and needs no signing: the bundle IDs (SIGN-01); `DEVELOPMENT_TEAM` set for Runner and the identity not ad hoc for Release (REL-01); `Release.entitlements` equal to the ENT-01 allow-list and named by the Release configuration; no `cs.allow-jit`, `get-task-allow` or `temporary-exception` key in Release; `Info.plist` has the category (PLIST-01) and, once decided, the export key with the audited value (PLIST-02). It runs on the development machine before each PR and each upload (P-08); CI may also run it, for information. | Q7 A, amended by the decisions of 2026-12-13 |
| NFR-U16-GUARD-02 | none | **Signed-app guard, run by James Petersen on the build Mac before Validate App.** It reads `codesign -d --entitlements -`, the app's `Info.plist` and `vtool -show-build` output, and checks: the ENT-02 allow-list; that no Mach-O in the bundle needs a macOS newer than `LSMinimumSystemVersion` (PLIST-04); and that `Info.plist` matches the source guard's keys. It reads only the built app, never a certificate, key or profile. **Amended by Amendment 2** (which copy it reads, and what else it checks). | Q7 A; Q9 A; P-03; Amendment 2 |
| NFR-U16-GUARD-03 | none | Both guards **fail closed and fail by naming** the offending key, entitlement, setting or file, never by printing a value. The shape and file names are decided at Infrastructure Design. | Q7 A; Unit 11 standing rule |

## 8. Alpha gate (performance and functional evidence)

The gate is recorded in an evidence file under `construction/macos-distribution/`, as Unit 11's were. Every line records pass, fail or not verified, with the device model, macOS version and the TestFlight build number. Numbers go in; no transcript text does. Over a threshold is a recorded failure, not a silent pass.

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-GATE-01 | P1:NFR-1.2, P1:NFR-3.3, P2:NFR-1.4 | **Session**: one continuous captioning session of at least 60 minutes (wall clock from "listening" to stop), screen on, on mains power, real speech throughout (a person, or a recorded programme played into the microphone), from the TestFlight install on a cold launch. The display does not sleep during the session (the wake lock in the sandboxed build). | Q10 A; definition Q7 A |
| NFR-U16-GATE-02 | P1:NFR-1.1 | **Delay**: timed on the **first word** of each sentence, as the gap between the speaker saying it and that word first appearing on screen (live text counts), from a QuickTime recording of screen and audio together. At minutes 1 to 5 and again at minutes 55 to 60, at least ten sentences each. Pass: p90 at or below 1.0 s and no sentence above 2.0 s, at both times (Unit 15 PERF-01's limits). The sentence close (the 1.2 s pause rule) is not timed. | Q10 A; C2 A; NFR-U15-PERF-01 |
| NFR-U16-GATE-03 | P1:NFR-1.2, P2:NFR-1.4 | **Memory**: resident memory of the app process, read from Activity Monitor or `ps`, at minute 5 and minute 60. Pass: the minute-60 value is no more than 10% above the minute-5 value (Unit 15 PERF-04's rule, measured from minute 5 because a person reads it). | Q10 A; NFR-U15-PERF-04 |
| NFR-U16-GATE-04 | none | **USB microphone (optional)**: the gate can pass without it. If not run, the evidence records it as **not verified, with the reason**, and it is carried to the Backlog as an open Unit 15 item (not closed by this unit). If run, it is pass or fail: a real USB microphone unplugged during the session and plugged back in; the app shows the input as gone, and captions from that microphone again within 10 s of plugging it in, without a restart. A virtual device (for example BlackHole) or a software mute does not count. | Q10 A; C1 A |
| NFR-U16-GATE-05 | none | **Other features**, each a pass or fail line: OBS shows the browser source and its captions for at least 5 minutes (the plain `http://localhost:<port>/` URL the app shows); the pop-out window appears and stays on top; an external display shows the overlay and survives being unplugged and plugged back in; the saved transcript opens and its length matches the session. The Intel Mac is not required. | Q11 A; definition Q6 A, Q7 A |

## 9. Reliability, logs and supply chain

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-REL-01 | none | **Fail closed** (SECURITY-09, 15): a release configuration with no `DEVELOPMENT_TEAM`, or with the ad-hoc identity, fails the source guard; a signed build whose entitlements differ from the allow-list fails the signed-app guard. The runbook stops on any failed guard, validation or upload. | Q12 A (1); NFR-U11-REL-06 (Amendment 1) |
| NFR-U16-REL-02 | P2:NFR-4.1 | **Clean install**: a clean install from TestFlight launches, asks for the microphone once, captions, quits and relaunches with its settings kept (in the sandbox container under the new bundle ID). **Clarified by Amendment 2** (what "clean" means on a Mac that has run development builds). | Q12 A (4); Amendment 2 |
| NFR-U16-REL-03 | none | **Signed-build audit of sandboxed features** (definition scope 2), the first step of Code Generation, on a release build signed and launched by James Petersen: the browser source server, the OBS connection, the keychain (ENT-04), the model download and its storage (`getApplicationSupportDirectory`), saved transcripts (`getApplicationDocumentsDirectory`), the pop-out and external display windows, and the minimum macOS (PLIST-04). Neither storage path needs a file-access entitlement (R11); the audit confirms it. | Definition Q4 A, scope 2; R10, R11 |
| NFR-U16-OBS-01 | P2:NFR-3.3, P1:NFR-2.1 | **Logs**: nothing the release app prints contains a secret or caption text (an existing constraint). The audit checks the signed release app's Console output during a session by searching for the OBS password and a known test sentence; neither may appear. | Q12 A (2); AGENTS.md |
| NFR-U16-SUP-01 | none | **Supply chain** (SECURITY-10): the bundle's frameworks come only from `pubspec.lock` and the CocoaPods and SwiftPM pins already in the repository; any new dependency needs approval (P-05). Before each upload, the runbook checks open Dependabot alerts and the Flutter and Dart security advisories, and checks `flutter --version` against the 3.47.9 pin. The bill of materials for an internal build is the committed `pubspec.lock` (and `Podfile.lock`) at the logged commit. | Q12 A (3); NFR-U11-REL-05, REL-08 (Amendment 1) |

## 10. Testing

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-TEST-01 | P1:NFR-4.1, P2:NFR-7.1, P2:NFR-7.3 | The notice (NET-01, NET-03) gets widget tests with a recording network double and no network; NET-02's change, if needed, gets a test at the same seam. Each guard gets a test that runs it against a passing fixture and against one failing fixture per check, asserting that the failure names the key and prints no value. The browser source changes (BSRC-01 to 03) are written test-first against the real `shelf` handler with no socket where possible: a foreign `Host` gets 403 on every route; missing connection info is treated as remote; the HTML response carries each header and a CSP nonce that matches the page's script and style. Package coverage stays at or above 80%. | Q7 A; Q8 A; Option A |
| NFR-U16-TEST-02 | P1:NFR-4.2, P2:NFR-7.2 | **Property-based testing**: the `Host` allow-list (BSRC-01) is a pure predicate over strings, so it gets a property test with the in-tree shim (`test/helpers/pbt.dart`): for generated host strings and ports, exactly the three allowed forms with the server's own port are accepted, including case variants of `localhost` (Q-7, case-insensitive checks), and everything else is rejected. The CSP nonce gets a property that it differs across responses. N/A for the project settings, entitlements and guards (fixed allow-lists, no state machine or round trip), and for the stateless notice, as in Unit 11. | `extensions/property-based-testing.md`; Option A |

## 11. Browser source in a signed release build (findings F1 to F3, resolved by Option A)

Adding `network.server` (ENT-01) makes Unit 16 the first unit to run the browser source server in a signed release build given to people other than the developer. Reading `browser_source_server.dart` against the Security Baseline found three problems in the existing code. They come from Phase 1 Unit 3, whose NFR record marked SECURITY-04 "Addressed" by token authentication (SEC-U3.3). None was demonstrated on a device; each comes from reading the code.

| # | Finding | Evidence | Rule |
|---|---|---|---|
| F1 | The index page (`/`) sets only `content-type`. None of the headers SECURITY-04 requires is set (CSP, `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`; HSTS is ignored by browsers over plain HTTP and would need a documented N/A). The page has an inline `<style>` and an inline `<script>`, so a CSP needs a nonce or a documented justification. | `browser_source_server.dart:136-141`, `:223-244` | SECURITY-04 |
| F2 | **Misuse case: a web page reading live captions through DNS rebinding.** The server binds to loopback only (`:82`), so every client's remote address is `127.0.0.1` and the token check on `/captions` (`:145-147`) is never applied. No route checks the `Host` header, and `/` embeds the current token in the page (`:242`). A malicious site open in the tester's browser could rebind its own host name to `127.0.0.1`, guess or scan the port, and read `/` and then the `/captions` event stream as same-origin: caption text leaving the device, against the absolute constraint in AGENTS.md. | `:82`, `:145-147`, `:211-221`, `:242`; no `Host` check in the file | SECURITY-11, SECURITY-08 |
| F3 | **Fail open**: `_defaultIsLocalhost` returns `true` (skip the token) when connection info is unavailable. | `:219-220` | SECURITY-15 |

**Decision (James Petersen, 2026-12-13): Option A.** Rejected: B (a documented exception for internal testers) and C (leaving `network.server` out of the alpha). The browser source is code that serves caption text, so the approach in Code Generation Part 1 is approved before it is written (AGENTS.md), and the changes are made test-first (TEST-01, TEST-02).

| ID | Refines | Requirement | Source |
|---|---|---|---|
| NFR-U16-BSRC-01 | P1:NFR-2.1, P2:NFR-3.3 | **`Host` allow-list (DNS-rebinding defence).** Every route of `BrowserSourceServer` rejects a request whose `Host` header is not `localhost:<port>`, `127.0.0.1:<port>` or `[::1]:<port>` for the server's own port, with 403 and no detail in the body. The host part is compared case-insensitively; a missing `Host` is rejected. Rejections are logged with the route only, never the header value or a token. | F2; Option A |
| NFR-U16-BSRC-02 | none | **Fail closed.** `_defaultIsLocalhost` returns `false` when connection info is unavailable, so the token is required. The loopback bind (`InternetAddress.loopbackIPv4`) is unchanged. | F3; Option A; SECURITY-15 |
| NFR-U16-BSRC-03 | none | **Security headers on the HTML response**: `Content-Security-Policy` with `default-src 'none'`, a per-response nonce for the page's one `<script>` and one `<style>`, `connect-src 'self'`, and `frame-ancestors 'none'`; `X-Content-Type-Options: nosniff`; `X-Frame-Options: DENY`; `Referrer-Policy: strict-origin-when-cross-origin`. `nosniff` is also set on the event stream. HSTS is recorded N/A: the server is plain HTTP on loopback, and the HSTS specification (RFC 6797) has user agents ignore the header over insecure transport; the citation is checked at Code Generation (P-01). The gate's OBS check (GATE-05) confirms OBS still shows the captions with these headers. | F1; Option A; SECURITY-04 |

These change no protocol and no URL: the app still shows `http://localhost:<port>/`, and OBS sends `Host: localhost:<port>`. No new dependency: `shelf` reads the header and sets the response headers.

## 12. Security Baseline compliance (this stage)

| Rule | Result |
|---|---|
| SECURITY-01 (encryption at rest and in transit) | N/A: no new data store. Transcripts and the model store are unchanged inside the sandbox container; no new network path to a store. |
| SECURITY-02 (intermediary access logs) | N/A: no load balancer, gateway or CDN. |
| SECURITY-03 (logging) | Compliant by requirement for sensitive data: OBS-01. Centralised log shipping is N/A by the project constraint of no telemetry (AGENTS.md), as recorded for Units 11 and 15. |
| SECURITY-04 (HTTP security headers) | Compliant by requirement: BSRC-03. HSTS is a documented N/A (plain HTTP on loopback). |
| SECURITY-05 (input validation) | Compliant by requirement: the `Host` header is validated against an allow-list on every route (BSRC-01). No other new parameter. |
| SECURITY-06 (least privilege) | Compliant by requirement: the entitlement allow-list (ENT-01, ENT-02), the keychain group limited to the app's own (ENT-04), no camera entitlement (ENT-05), no API key created (P-05). |
| SECURITY-07 (restrictive network configuration) | Compliant: the only listening socket binds to loopback (`InternetAddress.loopbackIPv4`); no inbound exposure beyond the Mac. |
| SECURITY-08 (application access control) | Compliant by requirement: BSRC-01 denies any request not addressed to the loopback host, and BSRC-02 fails closed. Clients on the same Mac addressed to `localhost` remain trusted, as designed in Phase 1 (SEC-U3.3). |
| SECURITY-09 (hardening) | Compliant by requirement: no debug entitlement in Release (ENT-02, ENT-06), no ad-hoc identity in Release (REL-01), guards (GUARD-01, GUARD-02). |
| SECURITY-10 (supply chain) | Compliant by requirement: SUP-01, P-05, the lock files and the pinned toolchain. |
| SECURITY-11 (secure design) | Compliant by requirement. Misuse cases considered are a public signed build (P-02), signing material reaching an AI session or a log (P-03, GUARD-03), a debug entitlement in the release app (ENT-02), a backend call from the notice (NET-01), a framework newer than the declared minimum (PLIST-04), and a web page reading captions through DNS rebinding (F2). F2 is mitigated by BSRC-01 and BSRC-02. |
| SECURITY-12 (credentials) | Compliant by requirement: P-03 (custody), no API key (P-05), no credentials in the repository. The OBS password and auth session stay in the keychain (ENT-04). |
| SECURITY-13 (integrity) | Compliant with Unit 11's documented one-maintainer exception (NFR-U11-REL-09): changes go through PRs; the signed build's integrity is Apple's code signature, checked by GUARD-02 and App Store Connect. |
| SECURITY-14 (alerting and monitoring) | N/A: no runtime service. App Store Connect and GitHub audit records are platform-provided. |
| SECURITY-15 (fail closed) | Compliant by requirement: BSRC-02, REL-01, GUARD-03. |
| Property-based testing | Compliant by requirement for the `Host` predicate and the nonce (TEST-02); N/A for configuration and guards. |

**No blocking findings** after the decision of 2026-12-13 (Option A). F1 to F3 are resolved by BSRC-01 to 03, which Code Generation implements test-first after its approach is approved.

## 13. Open items for Infrastructure Design

- **Guards and the local gate**: the shape and file names of GUARD-01 and GUARD-02, how each reads `Info.plist`, entitlements and the project file without printing values, and how the local macOS gate is run (for example a `macos` mode of `tool/prerelease_tests.sh`, or a sibling script), including the integration test and GUARD-01 (P-08).
- **CI (SIGN-04)**: what `build-verify.yml` and `desktop-tests.yml` do once `DEVELOPMENT_TEAM` is committed (build unsigned, reduce, or report only). Advisory; no signing material on a runner. The Backlog item on making the desktop suite a required check (Unit 14, 2026-12-07) is affected by P-08; it is left for James Petersen to close or update.
- **The Apple setup checklist** (for James Petersen, one step at a time, no values): register `app.zipcaptions.broadcast`, add the macOS platform to an App Store Connect record, the Apple Distribution certificate and Mac App Store profile through Xcode's automatic signing, the TestFlight internal group for the Mac app. Each step cites Apple's documentation (P-01).
- **The build Mac runbook**: the Flutter pin check, the Dependabot and advisory checks, `flutter build macos --build-name 0.1.0 --build-number N`, GUARD-02, Archive, Validate, Distribute, the release-log row naming the app (SIGN-03). It is drafted under `construction/macos-distribution/`; `docs/RELEASING.md` changes only at Documentation Refinement with per-change approval.
- **The signed-app guard** inputs: the exact entitlement key names the profile adds (ENT-02), taken from Apple's documentation and the first signed build.
- **SIGN-06**: Apple's documentation confirming the TestFlight for Mac path needs no hardened runtime or notarisation.
- **Branding** (not in scope, #56): `PRODUCT_NAME = zip_broadcast` and `PRODUCT_COPYRIGHT` ("com.zipcaptions") are what testers see in Finder and the menu bar. Recorded only.

## Amendment 1 (2026-12-13, Infrastructure Design Question 3)

James Petersen, verbatim: "B - we only require a manual run of the local macOS gate during the release process, during development an ad-hoc-signed debug build from the integration test is acceptable."

- **P-03 narrowed for one build only.** An AI session may run the `zip_broadcast` macOS integration test, `flutter test integration_test/app_test.dart -d macos`. That test builds a Debug app signed ad hoc, with no team and no signing identity. The session may also run it as a step of `tool/prerelease_tests.sh macos` during development. This holds only while the Debug configuration has no `DEVELOPMENT_TEAM` (Infrastructure Design Q5 A). If Debug ever gets a team, the permission lapses until it is asked again.
- **Unchanged**: no AI session runs any other macOS app build (`flutter run -d macos`, `flutter build macos` in any mode), any build that uses a team or a signing identity, or Archive, Validate, Export or Upload. No AI session reads signing material.
- **P-08, who runs the gate.** During development and before a PR, an AI session may run the local macOS gate and record its summary in the PR description. Before every upload, James Petersen runs the gate by hand in his own Terminal, and its summary goes in the release-log row.
- The NFR plan's Q1 answer stays A. This amendment is a later decision of the owner that replaces it for this one build.
- **Enforced by** (added with Amendment 2): `tool/check_macos_release_source.sh --debug-only` (Infrastructure Design 5.3, checks S13 and S14) passes before any AI session runs the integration test, directly or through the gate.

## Amendment 2 (2026-12-13, Infrastructure Design revision; takes effect when Infrastructure Design is approved)

The owner asked for this amendment after the Infrastructure Design review ("yes, make the revision"). Its source facts are in `plans/macos-distribution-infrastructure-design-plan.md` (P1, P7, P14, P15, P16). It corrects wording that the approved requirements got wrong or left open; it widens no permission.

- **SIGN-02, team.** `DEVELOPMENT_TEAM` is set for the Runner target's **Release** configuration only (Infrastructure Design Q5 A). Debug and Profile keep no team and the ad-hoc identity, which is what Amendment 1 depends on. Apple's distribution guide says to assign all targets to a team (P15); this unit departs from that on purpose for Debug and Profile, and the RunnerTests target is never distributed.
- **SIGN-02, identity.** "Release uses the Apple Distribution identity" means the app that is **exported and uploaded** carries an Apple Distribution signature (P7), checked by GUARD-02. The identity Xcode's automatic signing uses for the archive itself is not specified by Apple (P9) and is not a requirement. "Xcode fetches the Mac App Store profile on archive" is replaced by Apple's wording: "When you upload or export your build, Xcode creates the necessary signing assets" (P15).
- **SIGN-02, release flow.** `flutter build macos --build-name 0.1.0 --build-number N`; **Product > Archive**; Distribute App > **Custom** > App Store Connect > **Export** (P14); GUARD-02 on the exported app; **Validate App**; then Distribute App > **Custom** > App Store Connect > **Upload** from the same archive with the same options (Infrastructure Design Question 7, revised, answered A). "Manage version and build number" stays off at Export and Upload, so the build string is N (P14, P15).
- **GUARD-02.** It runs on the **exported** copy, after Export and before Validate App and the upload; the "before Validate App" order of the original row stands. Besides the original checks, it checks that the signature is an Apple Distribution one, that the team identifier and the application identifier match the committed team ID and bundle ID, that the provisioning profile file is present (by existence only; it never opens it), the version strings, and that every Mach-O file is universal. It reads `codesign -dvv` and `lipo -archs` output as well. It still never reads a certificate, key or profile.
- **Section 13, App Store Connect record.** "Add the macOS platform to an App Store Connect record" is replaced by: **create a new app record** ("New App", platform macOS, bundle ID `app.zipcaptions.broadcast`). Adding a platform to the Zip Captions record would share its bundle ID (P1), against SIGN-01. The unit definition's matching wording is read the same way.
- **REL-02, clean install.** Development and test runs leave a sandbox container and a microphone decision for `app.zipcaptions.broadcast` on the development Mac. A clean install is therefore tested in a macOS user account that has never run Zip Broadcast under that bundle ID (a new account on the gate Mac, or another Mac). No container or privacy setting is deleted to fake a clean state.
- **Transporter** is not adopted (revised Question 7 answered A); P-05 is unchanged. The upload is a second signing of the same archive, not the exported file; that gap is recorded in the runbook, and App Store Connect processing and the build number check follow it.

## Amendment 3 (2026-12-14, Code Generation, EXP-05): export compliance determination

The audit is `code/export-compliance-audit.md` (sources and commands there). Result: every item is exempt on the classification ratified in Unit 11. The new items add no cryptography of their own: SHA-256 hashing in the model installer; `obs_websocket` 5.2.3+2 (SHA-256 authentication hashing only; Unit 11's "dev tooling" entry for it was wrong, corrected by EXP-04); the browser source (plain loopback HTTP); `sherpa_onnx` 2.0.3, `record` 7.2.0, `speech_to_text` 7.5.0 and `local_auth_darwin` 1.6.1 (none contains cryptographic code; the last two link Apple's own frameworks). The native frameworks in the bundle show no cryptography beyond WebRTC's BoringSSL (IETF DTLS-SRTP, carried over) and the OS keychain calls.

- **PLIST-02.** James Petersen determined on 2026-12-14 that all items are exempt. `ITSAppUsesNonExemptEncryption` is `false` in `Runner/Info.plist`, and `ZB_EXPORT_KEY_STATE="false"` in `tool/macos_release_policy.sh`, committed together. GUARD-01 S11 and GUARD-02 A7 now require the key.
- **Flag recorded with the determination.** WebRTC's own BoringSSL carries DTLS-SRTP outside the OS crypto; the Unit 11 ratification covers it. The answer is re-audited before any build that ships the ADR-006 AES-256-GCM transcript encryption.

## Amendment 4 (2026-12-15, Code Generation): REL-02 clean-account test is not a blocker

The owner decided (step 33, after asking where the clean-account restriction came from): the gate does not need a separate macOS user account or a second Mac.

- **REL-02, clean install.** The TestFlight gate session runs on the build Mac, in the owner's own account. The lines that a clean account would prove, the first-run microphone prompt appearing once and a first launch with no existing container, are recorded in the gate evidence as **not verified** unless the owner chooses to use a clean account. They are not passed on the strength of this Mac. Launch from TestFlight, captioning, quit and relaunch with settings kept are still tested.
- Unchanged from Amendment 2: no container or privacy setting is deleted to fake a clean state.
- **Checklist Part 1, step 7** (prepare the gate account) is therefore optional, and TestFlight is installed on the build Mac.
