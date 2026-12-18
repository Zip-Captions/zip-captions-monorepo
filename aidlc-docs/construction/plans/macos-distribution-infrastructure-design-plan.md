# Infrastructure Design Plan: Unit 16, macOS Distribution (Zip Broadcast Alpha)

**Stage**: Construction, Infrastructure Design (Phase 2). NFR Requirements approved 2026-12-13 (`d73a1b4`).
**Input**: `construction/macos-distribution/nfr-requirements/handoff-summary.md`, then `nfr-requirements.md` (50 requirements), `tech-stack-decisions.md` and `traceability.json`. All four were loaded in full at the owner's instruction (session prompt, 2026-12-13); the reason is logged in `audit.md` under the stage-handoff rule.
**Method**: the `infrastructure-design` stage page (`ai-dlc` library), method only; Unit 11's Infrastructure Design is the format precedent. Model: Opus (release guards, signing runbook, Apple setup).
**Scope of this stage**: section 13 of `nfr-requirements.md`: the guards and their tests, the local macOS gate, the CI jobs, the Apple setup checklist, the build Mac runbook, ENT-02's key names and SIGN-06's citation. Nothing is built, signed or launched for this stage.

## Plan checklist

- [x] Step 1. Read the NFR handoff, the NFR artifacts, the stage page, Unit 11's Infrastructure Design, the existing gate, guards and macOS CI jobs, `docs/RELEASING.md` and `docs/PLATFORM_SETUP.md` (read only), and the Unit 16 state entries
- [x] Step 2. Re-verify the repository (facts R1-R12) and check the platform documentation (facts P1-P13)
- [x] Step 3. Create this plan, with questions (2026-12-13)
- [x] Step 4. Answers recorded; ambiguity check; follow-up questions if any (2026-12-13: Q3 B, all others A; Q7 with "gitignore artifacts from the process"; no follow-up needed; NFR Amendment 1 written for Q3 B)
- [x] Step 5. Generate the artifacts in `construction/macos-distribution/infrastructure-design/`, in Unit 11's layout: `infrastructure-design.md` (component mapping, category review, repository changes for Code Generation, security design), `deployment-architecture.md` (the release path, the local gate, CI), `release-setup-checklist.md` (Part 1: Apple setup, one step at a time; Part 2: the build Mac runbook) and `traceability.json` (every NFR-U16 requirement, OK or N/A). The stage page's `infrastructure-specification.md`, `monitoring-design.md` and `cicd-pipeline.md` are folded into these, as Unit 11 did; there is no runtime service to monitor.
- [x] Step 6. Write `infrastructure-design/handoff-summary.md` (Infrastructure Design -> Code Generation: file names, setting names, script names, constraints)
- [x] Step 7. Present the completion message (Security Baseline compliance) and stop at the approval gate
- [x] Step 7a. Adversarial review (2026-12-13): 1 blocking (F1), 9 major, 10 minor findings; stage presented with "Request Changes" only. The owner asked for the revision.
- [x] Step 7b. Revision: P9 corrected; facts R13-R14 and P14-P17 added; NFR Amendment 2 written; every artifact revised for F1-F20 (see "Revision of 2026-12-13" below)
- [x] Step 7c. The owner answers the revised Question 7 below (2026-12-13: A, "7 a. proceed"); the B variants are removed from the artifacts
- [x] Step 7d. Present again for approval
- [x] Step 8. After approval only: log it in `audit.md` and tick Infrastructure Design in `aidlc-state.md` (APPROVED 2026-12-13 by James Petersen)

## Facts from the repository (2026-12-13)

| # | Fact | Evidence |
|---|---|---|
| R1 | **Branch state.** `feature/macos-distribution` is at `d73a1b4`, "docs(aidlc): Unit 16 NFR Requirements for macOS distribution", committed by James Petersen on 2026-12-13. The NFR artifacts are therefore committed, not uncommitted as the session prompt expected, and the working tree is clean. `develop` and `origin/develop` are both `d2346a7`, so nothing has merged since. The NFR `handoff-summary.md` header still reads "awaiting approval"; the approval is recorded in `audit.md` and `aidlc-state.md`. | `git log`, `git ls-remote origin`, `git status` |
| R2 | **Entitlements unchanged.** `Release.entitlements` = `app-sandbox`, `network.client`, `device.audio-input`. `DebugProfile.entitlements` adds `cs.allow-jit` and `network.server`. Debug **and Profile** use `DebugProfile.entitlements`; only Release uses `Release.entitlements`. The scheme's Archive action uses the Release configuration. | `Runner/*.entitlements`; `project.pbxproj:584,716,736`; `Runner.xcscheme:114` |
| R3 | **`Info.plist` unchanged**: microphone string, OAuth URL scheme, `LSMinimumSystemVersion = $(MACOSX_DEPLOYMENT_TARGET)`, `CFBundleShortVersionString = $(FLUTTER_BUILD_NAME)`, `CFBundleVersion = $(FLUTTER_BUILD_NUMBER)`. No `LSApplicationCategoryType`, `ITSAppUsesNonExemptEncryption`, `NSCameraUsageDescription` or `NSSpeechRecognitionUsageDescription`. | `macos/Runner/Info.plist` |
| R4 | **Signing settings.** No `DEVELOPMENT_TEAM` anywhere in the macOS project. `CODE_SIGN_IDENTITY = "-"` is set only at **project level** (Profile, Debug, Release). The three Runner target configurations set `CODE_SIGN_STYLE = Automatic`, `CODE_SIGN_ENTITLEMENTS` and `PROVISIONING_PROFILE_SPECIFIER = ""`, but no identity, so they inherit `"-"`. The Flutter Assemble aggregate target is `Manual` for Debug and Profile and `Automatic` for Release. No `ENABLE_HARDENED_RUNTIME`. Bundle IDs are still `com.zipcaptions.zipBroadcast` and `.RunnerTests` (three configurations). Deployment target is 12.0 (project and `Podfile`). | `project.pbxproj:556,632,688` (identity), `:585,717,737` (style), `:600,752,760` (Assemble), `:492,507,522`; `AppInfo.xcconfig:11`; `Podfile:1` |
| R5 | **`plutil` reads every file GUARD-01 needs**, with no new tool. `plutil -lint` passes on `project.pbxproj` (an old-style plist), `Info.plist` and both entitlement files. Key paths navigate the project file. `objects.<id>.buildSettings.CODE_SIGN_ENTITLEMENTS` returns `Runner/Release.entitlements`. A missing key fails with "No value at that key path", which names the path and never a value. | `plutil -lint`, `plutil -extract ... raw` (read only, this session) |
| R6 | **Generated includes.** `Release.xcconfig` includes `Flutter/Flutter-Release.xcconfig`. That includes the optional Pods xcconfig and `ephemeral/Flutter-Generated.xcconfig`, which is generated and gitignored. So `xcodebuild -showBuildSettings` depends on files a fresh checkout lacks; reading the committed files with `plutil` does not. | `macos/Flutter/Flutter-Release.xcconfig`; `macos/.gitignore` |
| R7 | **Existing guards and gate.** Unit 11's guards are bash with `set -euo pipefail`: `check_release_manifest.sh` and `check_release_has_no_patrol.sh`, run by `release-check.yml` on Ubuntu and by hand per `docs/RELEASING.md`. **No guard has a test against fixtures.** `tool/prerelease_tests.sh` takes `android` or `ios`, always checks the `patrol_cli` pin (not used on macOS), checks the Flutter pin against `ci.yml`, runs `melos run analyze` and `melos run test`, and builds, signs and uploads nothing. | `tool/*.sh`; `release-check.yml:19-20,80-84`; `docs/RELEASING.md:55-60` |
| R8 | **CI on macOS today.** `build-verify.yml` `build-macos` runs `flutter build macos` (Release, the default) for `zip_broadcast` on `macos-26`. `desktop-tests.yml` runs `flutter test integration_test/app_test.dart -d macos` (a Debug build) on `macos-26`, `permissions: contents: read`, no secrets. All workflows pin Flutter 3.47.9. | `build-verify.yml:101-134`; `desktop-tests.yml:24-25,45-46,82-86` |
| R9 | **`flutter build macos` (3.47.9) has no code-signing flag.** Its options are `--debug`, `--profile`, `--release`, `--obfuscate`, `--split-debug-info`, `--build-name` (sets `CFBundleShortVersionString`), `--build-number` (sets `CFBundleVersion`), `--flavor`, `--config-only` and the general ones. There is no `--no-codesign` for macOS. | `flutter build macos -h` (this session) |
| R10 | **Debug builds are signed ad hoc.** Debug inherits `CODE_SIGN_IDENTITY = "-"` (R4), so the macOS integration test, which builds a Debug app, produces an ad-hoc-signed app. The NFR plan's Q1 B ("I may also run the unsigned and ad-hoc-signed builds in my shell") was not chosen; P-03 says no AI session runs a build that signs, ad hoc included. | R4; NFR plan Q1; NFR-U16-P-03 |
| R11 | **Local toolchain**: Flutter 3.47.9 (`c197ca5199`), Dart 3.13.7, Xcode 26.0.1 (17A400), macOS 15.8.3. CocoaPods lock (`desktop_multi_window`, `flutter_secure_storage_macos`) and both SwiftPM `Package.resolved` files are tracked. | `flutter --version --machine`; `xcodebuild -version`; `sw_vers`; `git ls-files` |
| R12 | **The unit definition's Apple setup row** says "macOS platform on an App Store Connect record". The existing record holds the Zip Captions iOS app, `app.zipcaptions.captions`; Zip Broadcast will be `app.zipcaptions.broadcast` (SIGN-01). See P1. | `macos-distribution-unit-definition-questions.md:55`; `release-setup-checklist.md` (Unit 11) 1D |
| R13 | **The xcconfig chain** (added at the revision, finding F3). Seven committed xcconfig files. `AppInfo.xcconfig` is the Runner target's base for all three configurations; it sets `PRODUCT_NAME`, `PRODUCT_BUNDLE_IDENTIFIER` and `PRODUCT_COPYRIGHT` and includes nothing. The project's bases are `Debug.xcconfig` and `Release.xcconfig` (Profile uses `Release.xcconfig`); each includes `Flutter/Flutter-<Debug or Release>.xcconfig` and `Warnings.xcconfig`. `Flutter-Release.xcconfig` includes the optional (`#include?`) Pods file and `ephemeral/Flutter-Generated.xcconfig`, both gitignored (`macos/.gitignore`: `**/Flutter/ephemeral/`, `**/Pods/`). No committed xcconfig sets any signing setting today. | `git ls-files`; the seven files read; `macos/.gitignore` |
| R14 | **Signature output formats** (added at the revision, findings F4, F11), from read-only runs on a system app (`/System/Applications/Calculator.app`), not on any signing material: `codesign -dvv` prints `Authority=` lines (leaf first) and a `TeamIdentifier=` line, which can read `not set`; `xcrun vtool -show-build` prints, per architecture, a load command (`LC_BUILD_VERSION` there) with a `minos` field; `xcrun lipo -archs` prints the slices (`x86_64 arm64e` there). The root `.gitignore` already has `*.p12`, `*.app`, `*.ipa` and `build/`. | `codesign -dvv`, `vtool`, `lipo` (this session); root `.gitignore` |

## Facts from the platform documentation (fetched 2026-12-13)

| # | Fact | Source |
|---|---|---|
| P1 | **Adding a platform shares the bundle ID.** "a macOS, tvOS, visionOS app ... uses the same Apple ID (an app identifier), SKU, and bundle ID as the iOS app", and "you can't merge" separate records. A new record is made with **New App**, choosing one or more platforms, a name, a primary language, a bundle ID and an SKU. Required role: Account Holder, App Manager or Admin. | App Store Connect Help: "Add platforms"; "Add a new app" |
| P2 | **Register an App ID**: Certificates, Identifiers & Profiles > Identifiers > (+) > App IDs > App > a description > **Explicit App ID** with the bundle ID > capabilities > Register. "Beginning with Xcode 11.4, a single App ID can be used to build iOS, macOS, tvOS, and watchOS apps." Required role: Account Holder or Admin. | Account Help: "Register an App ID" |
| P3 | **TestFlight for Mac**: build with Xcode 13 or later; "For builds to be eligible for TestFlight, they must include application identifiers within the provisioning profiles"; up to 100 internal testers; builds testable for 90 days; testers install the TestFlight app. | App Store Connect Help: "TestFlight overview" |
| P4 | **Build statuses**: "Not Available for Testing: ... the provisioning profile is missing an application identifier"; "Missing Compliance: Your build is missing export compliance documentation". | App Store Connect Help: "App build statuses" |
| P5 | **Internal group**: TestFlight tab > (+) next to Internal Testing > name > Create, with an optional "Enable automatic distribution" checkbox, then Invite Testers. "Builds uploaded as TestFlight Internal Only from Xcode ... You can only add builds with this indicator to internal tester groups". | App Store Connect Help: "Add internal testers" |
| P6 | **Provisioning profiles on macOS** (TN3125): the profile's entitlements are an allow-list, and every entitlement the app claims must be in it. App Sandbox entitlements and `com.apple.security.get-task-allow` are *unrestricted* (no profile needed); `keychain-access-groups` is restricted. "A Mac app that uses no restricted entitlements doesn't need a provisioning profile. ... The only exception to this rule is TestFlight, which always requires a profile." A Mac app embeds it at `Contents/embedded.provisionprofile`. The App Store re-signs on distribution, and downloaded apps carry no embedded profile. | developer.apple.com, TN3125 "Inside Code Signing: Provisioning Profiles" |
| P7 | **ENT-02 key names (macOS)**: Apple's macOS sample of a development-signed app's entitlements has `com.apple.application-identifier` (value: team prefix plus bundle ID) and `com.apple.developer.team-identifier`, alongside `com.apple.security.app-sandbox`. TN3125's iOS example uses `application-identifier` without the prefix, so the macOS name is the prefixed one. "To distribute an app on the Mac App Store, use an Apple Distribution code-signing identity." `get-task-allow` "allows the debugger to attach to your program, so you rarely apply it to a distribution-signed program." The per-key entitlement reference pages for both identifiers return 404. | developer.apple.com, "Creating distribution-signed code for the Mac" (sample plist; JSON form of the page) |
| P8 | **SIGN-06**: "you aren't required to notarize software that you distribute through the Mac App Store", because the store process "already includes equivalent security checks". The Hardened Runtime is stated as a requirement for notarisation ("To upload a macOS app to be notarized, you must enable the Hardened Runtime capability"), and neither page makes it a requirement for the Mac App Store. **Neither page names TestFlight**, so for TestFlight specifically the confirmation is by inference from the shared App Store Connect upload path, not an explicit statement. | developer.apple.com, "Notarizing macOS software before distribution"; "Hardened Runtime" (JSON forms) |
| P9 | **Xcode distribution** (corrected at the revision, finding F1): "For all distribution methods, you first create an archive"; the distribution sheet offers the presets "**TestFlight Internal Only**" ("To share your app with internal testers through TestFlight") and "**App Store Connect**"; Validate App is in the Archives organizer. **Correction**: the first version of this fact read the page's "click the **Export** button to access the assets locally" as an export *before* upload through the preset. The presets upload; an export without an upload is documented only for the **Custom** method (P14). The page does not say which identity signs the archive, or that distribution re-signs it. | developer.apple.com, "Distributing your app for beta testing and releases"; P14 |
| P10 | **Build settings**: `CODE_SIGN_STYLE` Automatic lets "Xcode automatically create and update profiles, app IDs, and certificates"; `CODE_SIGN_IDENTITY`: "A missing or invalid certificate will cause a build error"; `DEVELOPMENT_TEAM`: "The team ID of a development team to use for signing certificates and provisioning profiles"; `CODE_SIGN_INJECT_BASE_ENTITLEMENTS` injects the platform's base entitlements; `ENABLE_HARDENED_RUNTIME`. `CODE_SIGNING_ALLOWED` and `CODE_SIGNING_REQUIRED` were **not found** in the part of the reference read (about a third of a 540,000-character page). The xcconfig page documents no environment-variable override. **So no CI design here relies on either setting or on an override file.** | developer.apple.com, "Build settings reference"; "Adding a build configuration file to your project" (JSON forms) |
| P11 | **Flutter macOS release** (docs-mcp `flutter-deployment`): App Category "cannot be none"; Bundle Identifier "The App ID you registered"; "Automatically manage signing ... set true by default, which should be sufficient for most apps"; Team "Select the team ... If required, select Add Account". Then `flutter build macos`, **Product > Archive**, **Validate App** ("You can reuse the same build ID until you upload an archive"), **Distribute App**, and an email "within 30 minutes". | docs.flutter.dev/deployment/macos |
| P12 | **Intel support**: "You can now drop support for Intel-based Mac computers if your universal macOS app has a minimum system version of 13 or later." Recorded only, for SIGN-05 and PLIST-04: the build stays universal. | App Store Connect release notes, June 18, 2026 |
| P13 | Unit 11's checks still apply: Dependabot alerts and the `flutter/flutter` and `dart-lang/sdk` advisories before each upload (`docs/RELEASING.md` step 3), and App Store Connect's Xcode 26 floor (Unit 11 I2). The local Xcode is 26.0.1 (R11). | Unit 11 plan I2; `docs/RELEASING.md` |
| P14 | **Custom distribution** (added at the revision, finding F1): "select Custom and then click Distribute. In the next sheet, select the distribution method to customize". "For App Store Connect, choose whether to upload your build to App Store Connect, or export and upload it later." Options for App Store Connect: "Upload your app's symbols"; "**Manage version and build number**: Allows Xcode to update the build number of all the content in your archive"; "**TestFlight internal testing only**: Prepares the app for distribution through TestFlight and restricts access to your team. Use this option to prevent a development build of your app from being submitted to the App Store." Signing: "Automatically manage signing" or "Manually manage signing". "For App Store Connect distribution, click Upload in the last sheet ... Otherwise, click Export in the last sheet to save the files on disk." | developer.apple.com, "Customizing your distribution method" (JSON form) |
| P15 | **Preparing for distribution** (added at the revision, findings F2, F5, F6): "assign all of the targets in a project to a team ... When you upload or export your build, Xcode creates the necessary signing assets"; the documented control is "the Team pop-up menu" in Signing & Capabilities, **with no per-configuration choice described**. "For macOS apps, you must increment the build string before you distribute a new build." "If you use a Custom distribution method and disable the 'Manage version and build number' option, you need to manage the build string yourself". "Build strings for Mac apps must increment across all versions of your app." App Store distribution requires App Sandbox; notarisation requires the Hardened Runtime. | developer.apple.com, "Preparing your app for distribution" (JSON form) |
| P16 | **Build setting precedence** (added at the revision, findings F3, F6): "1. Target-level values. 2. Configuration settings file values mapped to a target. 3. Project-level values. 4. Configuration settings file mapped to the project. 5. System default values"; settings passed to `xcodebuild` take the highest precedence. "To configure different values for debug and release builds, click a setting's disclosure triangle to reveal the configuration-specific values, and make the changes there" (the Build Settings tab). In an xcconfig, a setting may carry `[sdk=...]`, `[arch=...]` and `[config=...]` conditions; "If you add the same setting multiple times, Xcode uses the last instance"; `#include` and `#include?` pull in other files. | developer.apple.com, "Configuring the build settings of a target"; "Adding a build configuration file to your project" (JSON forms) |
| P17 | **Upload tools** (added at the revision, revised Question 7): "you can upload a build using Xcode, Swift Playground, altool, or Transporter". Transporter "is a macOS app" from the Mac App Store that shows "delivery progress including warnings, errors, delivery logs". "The build string is used to uniquely identify the build throughout the system." | App Store Connect Help, "Upload builds" |

## Findings for the questions

1. **The App Store Connect record (R12, P1).** "Add Platform" would make the Mac app share `app.zipcaptions.captions`, which contradicts SIGN-01 and cannot be undone. Zip Broadcast therefore needs its **own new app record with the macOS platform**. That corrects the definition's wording, not a decision. Question 8 asks only the record's name.
2. **Which signed app GUARD-02 reads (P6, P7, P9).** Apple does not document how Xcode signs the archive, nor that distribution re-signs it. A development-signed archive may legitimately carry `com.apple.security.get-task-allow`, which ENT-02 forbids in what ships. The guard should read a **distribution-signed** copy: Question 7.
3. **P-03 and the local gate (R10).** The macOS integration test builds an ad-hoc-signed Debug app, so under P-03 an AI session may not run it: Question 3.
4. **SIGN-06 (P8).** Apple confirms the Mac App Store needs no notarisation, and gives the Hardened Runtime only as a notarisation requirement, but no page names TestFlight: Question 9.
5. **CI (R8, R9, P10).** No documented way to switch signing off for a macOS Release build was found, so the CI options below use only what is documented: Question 6.

## Category review (stage page, Step 2)

| Category | Applies? | Why |
|---|---|---|
| Deployment environment | Yes | One environment: the TestFlight internal group for the new Mac app record. No staging, no production, nothing deployed from GitHub. |
| Compute | Limited | The build Mac (Flutter 3.47.9, Xcode 26). Hosted `macos-26` runners for advisory CI only, unsigned or ad hoc as today. |
| Storage | Limited | The signed app, archive and export stay in `build/` and Xcode's archive store on the build Mac (P-02). |
| Networking | Limited | Outbound HTTPS from Xcode to Apple. The app's own listener stays on loopback (SECURITY-07). |
| Monitoring | Limited | TestFlight build status (P4), App Store Connect emails, Dependabot alerts, the release log. No runtime telemetry. |
| Secrets management | Yes | Apple Distribution identity and profile in the owner's keychain and Xcode only (P-03); none in the repository, CI or any AI session. |
| Scaling | N/A | Up to 100 internal testers (P3). |

---

## Answers (James Petersen, 2026-12-13) and ambiguity check

| Q | Answer | Effect |
|---|---|---|
| Q1 | A | Bash guards that read plists with `plutil`: `tool/check_macos_release_source.sh` (GUARD-01) and `tool/check_macos_signed_app.sh` (GUARD-02) |
| Q2 | A | `tool/test/check_macos_release_test.sh` with fixtures under `tool/test/fixtures/macos_release/`; no new dependency |
| Q3 | **B**, verbatim: "we only require a manual run of the local macOS gate during the release process, during development an ad-hoc-signed debug build from the integration test is acceptable." | Read narrowly, because it is a security rule. AI sessions may run the integration test and the gate that includes it during development; you run the gate by hand before every upload. Everything with a team or identity, and Archive, Validate, Export and Upload, stay yours. Recorded as `nfr-requirements.md` Amendment 1 (P-03, P-08). |
| Q4 | A | `tool/prerelease_tests.sh macos` |
| Q5 | A | Team set by you in Xcode for Release only; Debug and Profile stay team-free and ad hoc |
| Q6 | A | `build-verify.yml` builds macOS with `--debug`; `desktop-tests.yml` unchanged |
| Q7 | A, "and gitignore artifacts from the process". **Superseded at the revision**: the answer rested on the wrong P9, so the question is asked again below ("Question 7, revised"). The ignore-rules part stands. | Root `.gitignore` gains patterns for export artefacts as a second barrier (ID 5.8). The distribution path is the revised answer A (below). |
| Q7 (revised) | **A** (2026-12-13) | Xcode only: Custom Export, GUARD-02 on the export, Validate App, Custom Upload from the same archive with the same options. The second-signing gap is recorded. Transporter is not adopted; P-05 is unchanged. |
| Q8 | A | New macOS app record "Zip Broadcast" |
| Q9 | A | SIGN-06 confirmed for the Mac App Store; for TestFlight by inference; Validate App is the check; no Hardened Runtime |

**Ambiguity check**: no contradictions between answers. Q3 B depends on Q5 A, because the Debug build stays team-free; Amendment 1 says the permission lapses if that changes. Q7's ignore patterns cannot cover a folder outside the repository, so the runbook fixes the export path. No follow-up questions.

---

## Questions

Please put a letter after each `[Answer]:` tag. The recommended option comes first and is marked. Where none fits, choose the last option and describe it. All nine questions touch signing, guards or CI, so the answers are reviewed on Opus.

## Question 1 (GUARD-01 and GUARD-02: language, file names, how they read)
A) **(Recommended)** Two bash scripts with `set -euo pipefail`, as Unit 11's guards are. They read plists only with `plutil` (R5), which ships with macOS, so no new tool is added.
- `tool/check_macos_release_source.sh` (GUARD-01) takes no argument and reads only committed files: `AppInfo.xcconfig`, `project.pbxproj`, `Info.plist` and `Release.entitlements`.
  - It finds the Runner and RunnerTests targets by name, then each target's Release configuration through its configuration list. A setting the target leaves unset is read from the project-level configuration, which is how `CODE_SIGN_IDENTITY` reaches Runner today (R4).
  - It checks SIGN-01, REL-01 (team set; Release identity not `-`), ENT-01 (exactly four keys, named by the Release configuration), ENT-06 (no `cs.allow-jit`, `get-task-allow` or `temporary-exception` key in Release), PLIST-01 and, once committed, PLIST-02.
- `tool/check_macos_signed_app.sh <path to .app>` (GUARD-02) reads only the given app with `codesign -d --entitlements - --xml`, `plutil` on `Contents/Info.plist`, and `vtool -show-build` on every Mach-O file in the bundle.
  - It checks ENT-02 (the four keys plus `com.apple.application-identifier` and `com.apple.developer.team-identifier`, P7) and that the application identifier ends in the bundle ID.
  - It also checks that `Contents/embedded.provisionprofile` exists (P6; it does not read the profile), PLIST-04 (no `minos` above `LSMinimumSystemVersion`, on both slices) and the GUARD-01 plist keys.
- Both fail closed. Each failure line names the file and the key or setting, and never prints a value: no team ID, no entitlement value and no identity name. Each exits non-zero on the first class of failure, after listing every offending key of that class.

B) As A, but GUARD-01 reads the effective settings from `xcodebuild -showBuildSettings -configuration Release`. That resolves inheritance exactly, but it depends on generated, gitignored xcconfig files (R6), is slower, and needs `flutter pub get` first.
C) Dart scripts under `packages/zip_broadcast/tool/`, tested with `flutter test`. That adds a Dart plist reader for the old-style project file, and GUARD-02 would still have to shell out to `codesign` and `vtool`.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 2 (TEST-01: how the guards are tested)
A) **(Recommended)** A plain bash test runner, `tool/test/check_macos_release_test.sh`, with fixtures under `tool/test/fixtures/macos_release/`.
- GUARD-01: one passing fixture (a minimal copy of the four files in the target state) and one failing fixture per check, each a single-key change.
- GUARD-02: it runs against fixture output, not a real app. The script reads `codesign`, `vtool` and `plutil` through a small seam: the commands can be replaced by fixture files when a test variable is set. One passing set and one failing set per check.
- Each case asserts the exit code, that the failure line names the key, and that none of the fixture's sentinel values (a fake team ID, a fake identity name) appears in stdout or stderr.
- The runner is part of the local macOS gate (Question 4). No `bats` or other new dependency.

B) As A, using `bats-core`. It's a new dependency and needs your approval (P-05).
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 3 (who runs the macOS integration test, R10)
A) **(Recommended)** You run the whole local macOS gate (Question 4) in your own Terminal before each PR and each upload, and paste its summary. AI sessions run only the steps that build no app: `melos run analyze`, `melos run test`, GUARD-01 and its tests. They never run `flutter test integration_test ... -d macos`, `flutter run -d macos` or `flutter build macos`. This keeps Q1 A as confirmed on 2026-12-13 (finding 3).
B) Allow AI sessions to run the ad-hoc-signed **Debug** build used by the integration test. A signed Release build stays yours. This amends P-03 and reverses the Q1 B decision, so the change would be recorded in `nfr-requirements.md`.
C) Other (please describe after [Answer]: tag below)

[Answer]: B - we only require a manual run of the local macOS gate during the release process, during development an ad-hoc-signed debug build from the integration test is acceptable.

## Question 4 (the local macOS gate, P-08)
A) **(Recommended)** A `macos` mode of `tool/prerelease_tests.sh`. The existing `android` and `ios` modes are unchanged; the macOS mode skips the `patrol_cli` pin (not used on macOS). Steps, stopping at the first failure:
1. no modified tracked files, and Flutter equal to the CI pin;
2. `melos run analyze` and `melos run test`;
3. GUARD-01 and the guard tests (Question 2);
4. `flutter test integration_test/app_test.dart -d macos` in `packages/zip_broadcast`.

It prints a summary for the PR description and the release-log Gates column. It never runs `flutter build macos` and never signs with an identity.
B) A sibling script, `tool/prerelease_tests_macos.sh`, with the same steps, so the mobile script stays untouched.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 5 (where the team is set, and how it is written)
SIGN-02 commits `DEVELOPMENT_TEAM` for the Runner target. Which configurations it covers decides what CI and other contributors' Debug builds do.

A) **(Recommended)** **Release only.** You set the Team in Xcode, Runner target > Signing & Capabilities, for the **Release** configuration only, with "Automatically manage signing" on (Flutter's documented step, P11). That is one manual step from the checklist, and Xcode writes the settings it needs. In Code Generation I read the diff, change nothing in it, and GUARD-01 then requires what Xcode wrote: a team and a non-ad-hoc identity in Release.
- Debug and Profile keep no team and the `-` identity, so the integration test (local and CI) and contributors' Debug builds need no Apple account, as today.
- The settings Xcode writes are its own, so no value is written from memory (P-01).

B) Release only, but the setting lines are written into `project.pbxproj` in Code Generation, not by Xcode. This needs a documented source for the exact identity setting, which was not found (P10).
C) All three configurations, as the iOS app did (Unit 11). Every Debug build, including the integration test on CI, would then look for your team's development identity.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 6 (CI once the team is committed, SIGN-04)
With Question 5 A, only the Release configuration names a team. `build-verify.yml` builds Release on a runner with no Apple account, which is expected to fail (P10: a missing certificate is a build error). `desktop-tests.yml` builds Debug and is unaffected.

A) **(Recommended)** `build-verify.yml` `build-macos` changes to `flutter build macos --debug`. It still compiles the whole app and every plugin on `macos-26`, with no team, no account and no secrets. `desktop-tests.yml` is unchanged. Both stay advisory (P-08). The Release-only parts (AOT, the Release entitlements and the signing settings) are covered by GUARD-01 in the local gate and the release build on the build Mac.
B) Leave `flutter build macos` (Release) and mark the step `continue-on-error: true` with a note that a red result is expected. This reports noise on every PR.
C) Remove the `build-macos` job; `desktop-tests.yml` already compiles a macOS Debug app.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 7 (which signed app GUARD-02 reads, and the distribution path)
Apple does not document how the archive is signed, or that distribution re-signs it (P9). A development-signed archive can carry `get-task-allow`, which must not ship (ENT-02).

A) **(Recommended)** Validate and export first, upload second, from the same archive:
1. After Product > Archive, **Validate App** in the Organizer.
2. **Distribute App > TestFlight Internal Only > Export**, to a folder under `build/` (P9). "Internal Only" means the build can only reach internal groups (P5, P-04).
3. Run GUARD-02 on the exported, distribution-signed app. If the export is an installer package, expand it with `pkgutil --expand-full` into `build/` first. This is a read-only step that you run.
4. Only if GUARD-02 passes: **Distribute App > TestFlight Internal Only > Upload** from the same archive.

The upload is a second signing of the same archive with the same identity and profile. It is not the exported file itself; that gap is recorded in the runbook.

B) Export, run GUARD-02, then upload that exact exported package with Transporter. This closes the gap but reverses the tech-stack decision that rejected Transporter, so it needs your approval.
C) Run GUARD-02 on the archive's app (`Products/Applications/`), allowing `get-task-allow` there. That weakens ENT-02 to "not in the archive's source entitlements".
D) Other (please describe after [Answer]: tag below)

[Answer]: A and gitignore artifacts from the process

## Question 8 (the App Store Connect record, finding 1)
Zip Broadcast needs a new app record with the macOS platform (P1). Testers see the record's name in TestFlight.

A) **(Recommended)** Name the record "Zip Broadcast", with bundle ID `app.zipcaptions.broadcast` and an SKU of your choosing. The SKU is not recorded in the repository. The tester-visible `PRODUCT_NAME` (`zip_broadcast`) stays out of scope (#56).
B) Another name (please give it after [Answer]: tag below)
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 9 (SIGN-06, finding 4)
A) **(Recommended)** Record SIGN-06 as confirmed for the Mac App Store path (P8). For TestFlight specifically, the confirmation is by inference, because TestFlight builds go through the same App Store Connect upload. **Validate App** is the check: if it or App Store Connect asks for the Hardened Runtime or notarisation, the runbook stops and asks you. The Hardened Runtime is not enabled.
B) Enable the Hardened Runtime for Release anyway (`ENABLE_HARDENED_RUNTIME`). That is harmless for the Mac App Store but untested with the WebRTC and sherpa native libraries in the sandbox, and it adds a variable to the signed-build audit.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

---

## Revision of 2026-12-13 (after the adversarial review)

The review's blocking finding F1 was verified against P14: the "TestFlight Internal Only" preset uploads, so the first runbook could not stop an upload on a GUARD-02 failure. The owner asked for the revision ("yes, make the revision"). What changed, by finding:

| Finding | Change |
|---|---|
| F1 (blocking) | Export without upload through **Custom > App Store Connect > export** (P14); GUARD-02 on the export; then Validate; then Upload. Question 7 asked again below. |
| F2 | "Manage version and build number" off at Export and Upload (P14, P15); the build number App Store Connect shows is checked against N. |
| F3 | GUARD-01 follows Apple's five-level precedence (P16): signing settings are forbidden in every xcconfig, the `#include` set is fixed, conditional keys fail closed, and Debug and Profile are checked to be team-free (new S13, S14). |
| F4 | GUARD-02 A1 requires the leaf authority to be an Apple Distribution identity (P7) and the team identifier to equal the committed team (R14). |
| F5, F19 | NFR Amendment 2: GUARD-02 runs on the exported copy, still before Validate App; SIGN-02's identity wording; a new App Store Connect record. |
| F6 | The team is set through the **Build Settings** tab's per-configuration values (P16), not an uncited "Release tab"; Xcode's resulting lines are recorded at the trial export. |
| F7 | The command-line Release build with automatic signing is observed at the trial export and recorded; a failure stops the release. |
| F8 | One exact pass line per guard; the gate refuses any `ZB_GUARD_*` variable; the guards mark any seam use. |
| F9 | The gate session runs in a macOS user account that has never run Zip Broadcast (REL-02). |
| F10 | A trial export (no upload) in Code Generation, before the PR merges, records the real key set; A2 also requires the four ENT-01 keys to be `true`. |
| F11 | A9 handles both load commands, compares numerically and fails on a slice with neither; A8 checks every Mach-O file. |
| F12 | Precondition: the EXP determination exists before the first upload. |
| F13 | `git status` again after the build, before Archive. |
| F14 | The team ID is compared with the committed value in the policy file, not a format. |
| F15 | Ignore patterns limited to what is missing; the export's shape (`.pkg` or `.app`) and its installer signature are recorded at the trial export, not assumed. |
| F16 | Release-log title, header and an App column specified. |
| F17 | Traceability: OBS-01 and REL-03 to N/A with reasons; SIGN-06 marked as partly by inference; REL-02 now OK. |
| F18 | Deviations from the Q1 A wording listed below for approval. |
| F20 | Every tool's stderr is captured to a private temporary file and never echoed. |

**Deviations from the approved Q1 A wording** (approved with the stage, or changed on request):
1. Each guard runs every check and lists every failure, then exits 1. Q1 A said "exits non-zero on the first class of failure, after listing every offending key of that class".
2. GUARD-01 reads the committed xcconfig files, the scheme and the `Podfile` as well as the four files Q1 A named, because precedence (P16) and PLIST-04 need them.
3. GUARD-02 also reads `codesign -dvv` and `lipo -archs`, and tests whether the profile file exists (never opening it).
4. Both guards compare the team with the committed team ID (P-03: a public identifier), held in the policy file.

## Question 7, revised (which signed app GUARD-02 reads, and the upload)
The first answer rested on a wrong fact (P9, corrected). Apple documents an export without upload only for the **Custom** method (P14).

A) **(Recommended)** **Xcode only**, from one archive:
1. Distribute App > **Custom** > App Store Connect > **Export**, with "TestFlight internal testing only" on, "Manage version and build number" off and automatic signing, into `packages/zip_broadcast/build/macos-export/N/`.
2. GUARD-02 on the exported app.
3. **Validate App** (so GUARD-02 still runs before Validate, as NFR GUARD-02 says).
4. Distribute App > **Custom** > App Store Connect > **Upload**, with the same options.

The remaining gap: the upload is signed again from the same archive with the same options, so it is not byte-for-byte the file GUARD-02 read. Processing in App Store Connect (P4) and the build number check are the checks after it.

B) As A for steps 1 to 3, but step 4 uploads **the exported package itself** with **Transporter** (P17), so the uploaded file is exactly the one GUARD-02 read. Transporter is a new tool (an Apple app from the Mac App Store, signed in to your account), so this needs your approval under P-05 and reverses the tech-stack decision that rejected it.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

---

## Draft outline of the Apple setup checklist (for Step 5; given one step at a time, no values)

Shown so the questions can be answered in context; written in full only after approval. Each step cites its source. **Both draft outlines are superseded by the revised artifacts** (team step 3 and the Export, GUARD-02 and Upload order were wrong); kept as written for the record.
1. Register the explicit App ID `app.zipcaptions.broadcast`, with no capabilities beyond the defaults (P2).
2. App Store Connect: **New App**, platform macOS, that bundle ID, the name from Question 8 and an SKU (P1).
3. Xcode, Runner target > Signing & Capabilities: Team for the configurations Question 5 chooses, "Automatically manage signing" on (P11). Xcode creates the certificate and profile when needed (P10). The Apple Distribution identity is used at distribution (P7). No certificate or profile is exported, read or pasted anywhere.
4. App Store Connect, TestFlight: an internal group for the Mac app, and yourself added to it (P5).
5. On the gate Mac: the TestFlight app from the Mac App Store (P3).

## Draft outline of the build Mac runbook (for Step 5)

Commit state; Flutter pin (3.47.9); Dependabot alerts and the Flutter and Dart advisories (SUP-01); the local macOS gate (Question 4); N = the last Zip Broadcast row plus 1, starting at 1 (SIGN-03). Then:
- `flutter build macos --build-name 0.1.0 --build-number N` in `packages/zip_broadcast`;
- Product > Archive;
- Validate App;
- Export, GUARD-02 and Upload (Question 7);
- confirm in App Store Connect that there is no "Missing Compliance" or "Not Available for Testing" (P4);
- add the build to the internal group;
- a release-log row with "Zip Broadcast (macOS)" named in it.

Stop at the first failure.

## Security Baseline (this plan)

No blocking finding. SECURITY-06, 09, 10, 12, 13 and 15 are served by the guards, the custody rules and CI without secrets. The questions above only choose between options that keep every rule, except where an option is marked as reversing an earlier decision (Q3 B, Q7 B), and those need your approval.
