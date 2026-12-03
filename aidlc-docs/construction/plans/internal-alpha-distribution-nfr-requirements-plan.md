# NFR Requirements Plan: Unit 11, Internal Alpha Distribution (S-22, Alpha 1 gate)

**Stage**: Construction, NFR Requirements (Phase 2). Started 2026-10-31. This unit has no Functional Design (Units Generation: NFR Requirements, then Infrastructure Design, then Code Generation).
**Input**: the Unit 11 definition (`inception/application-design/phase2-unit-of-work.md`); Unit 10 carry-overs (`aidlc-state.md` Backlog; `construction/mobile-platform-readiness/code/unit10-summary.md` sections 8 and 9).
**Exit (Alpha 1 gate)**: an internal tester installs from both test tracks and completes a captioning session.
**Constraints carried forward**:
- Signing keys, keystores, passwords and API keys never go in the repository, a log or a prompt. They live in GitHub Actions secrets, and James Petersen enters them himself.
- New dependencies, including gems and GitHub Actions, need James Petersen's approval. fastlane is not proposed.
- Alpha 1 is internal testers only (the release privacy gate in the G10 Backlog entry).
- Device QA goes through the app's own flows only.
- The screen stays on during captioning.

## Plan checklist

- [x] Step 1. Read the unit definition, the Unit 10 carry-overs and the current release configuration
- [x] Step 2. Check the platform claims against the official documentation (docs-mcp `fetch_url`; none of the store platforms is indexed in docs-mcp)
- [x] Step 3. Build a release APK and read its merged manifest (no tracked file changed)
- [x] Step 4. Create this plan, with questions
- [x] Step 5. Answers recorded 2026-10-31. Three follow-ups (`internal-alpha-distribution-nfr-requirements-clarification-questions.md`) were answered the same day.
- [x] Step 6. Generate `nfr-requirements.md` and `tech-stack-decisions.md` in `aidlc-docs/construction/internal-alpha-distribution/nfr-requirements/` (security, reliability, maintainability, usability; Security Baseline compliance)
- [x] Step 7. Write `nfr-requirements/handoff-summary.md`
- [x] Step 8. Present the completion message and stop at the approval gate. Infrastructure Design does not start.
- [x] Step 9. After approval only: log it in `audit.md` and tick NFR Requirements in `aidlc-state.md` (approved 2026-10-31)

## Facts from the repository (2026-10-31, `develop` at `008fd8a`)

| # | Fact | Evidence |
|---|---|---|
| R1 | Android release builds are still signed with the **debug keys** (the Flutter template TODO). `applicationId` and `namespace` are `app.zipcaptions.captions`. `minSdk = flutter.minSdkVersion`, `targetSdk = flutter.targetSdkVersion`. | `android/app/build.gradle.kts:22-39` |
| R2 | iOS: the Runner bundle ID is `app.zipcaptions.captions`, with `CODE_SIGN_STYLE = Automatic`, no `DEVELOPMENT_TEAM`, and a deployment target of 13.0. `RunnerTests` still carries the scaffold ID `com.zipcaptions.zipCaptions.RunnerTests`; it doesn't ship. `Info.plist` has no `ITSAppUsesNonExemptEncryption` key. | `ios/Runner.xcodeproj/project.pbxproj`; `ios/Runner/Info.plist` |
| R3 | `pubspec.yaml` has `version: 0.1.0` with no build number. Each store upload needs a new build number. | `pubspec.yaml:4` |
| R4 | CI has no release lane. `build-verify.yml` runs `flutter build apk --debug` and `flutter build ios --no-codesign`, and no workflow reads a secret. The actions already in use are `actions/checkout`, `actions/setup-java`, `subosito/flutter-action`, `actions/cache` and `actions/upload-artifact`. | `.github/workflows/build-verify.yml`, `ci.yml` |
| R5 | **Release merged manifest, checked 2026-10-31** (`flutter build apk --release` succeeded, 193.5 MB fat APK, debug-signed; `build/app/intermediates/merged_manifests/release/processReleaseManifest/AndroidManifest.xml`): `minSdkVersion 24`, `targetSdkVersion 36`. Permissions: `RECORD_AUDIO` (our source manifest); `USE_BIOMETRIC` and `USE_FINGERPRINT`; `BLUETOOTH` with `maxSdkVersion 30`; `MODIFY_AUDIO_SETTINGS`; and the signature-level `app.zipcaptions.captions.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`. These all come from dependencies except `RECORD_AUDIO`. `<queries>`: `PROCESS_TEXT` and `android.speech.RecognitionService`. **No `INTERNET` in release.** It appears only in the debug merged manifest, from `src/debug/AndroidManifest.xml`, so it is debug-only. **No `ACCESS_LOCAL_NETWORK`** in either manifest. The "Nearby devices" grant seen on the Pixel 6 (Android 17) came from a debug build, and the release behaviour is not yet observed. | build output, this session |
| R6 | `zip_captions/lib` has no sign-in code: no `signInWithOAuth`, `OAuthProvider`, `google_sign_in` or `sign_in_with_apple`. OAuth exists only in `zip_core`'s `SupabaseAuthService` (broadcaster auth). | `grep` over `zip_captions/lib` and `zip_core/lib` |
| R7 | Encryption-related code in the dependency tree: `crypto` (hashing) and `flutter_secure_storage` in `zip_core`, and HTTPS through `supabase_flutter`. The AES-256-GCM transcript encryption (ADR-006) is specified. | `zip_core/pubspec.yaml` |

## Facts from the platform documentation (fetched 2026-10-31)

| # | Fact | Source |
|---|---|---|
| P1 | Play internal testing: up to 100 testers per app, chosen by email list. "You can start an internal test before completing app setup." First-time uploads are "available immediately to internal testers, displaying temporary name and store listing information for up to 48 hours". "Internal tests might not be subject to standard Play policy or security reviews." Device exclusion rules don't apply to internal testers. "Once you upload an artifact, the package name for that app is fixed and cannot be changed." | support.google.com/googleplay/android-developer/answer/9845334 |
| P2 | **Data safety: not needed for Alpha 1.** "Apps that are active on internal testing tracks are exempt from inclusion in the data safety section. Apps that are exclusively active on this track do not need to complete the Data safety form." | answer/10787469 and answer/9845334 |
| P3 | **Privacy policy: Play gives no internal-testing exemption.** "You must link to a privacy policy on your store listing and within your app, even if your app doesn't access personal or sensitive user data or target children." Requirements: a public HTTPS page, not a PDF, without login or geofencing, specific to the app. | answer/9859455 ("Prepare your app for review") |
| P4 | Play App Signing: new apps are enrolled automatically, with Google-generated keys. On Android 17+ that is a quantum-ready hybrid signature, plus a separate classical key for Android 16 and lower. The upload key is ours: an RSA key of 2048 bits or more in a `.jks` keystore, which Google can reset if it's lost. The app-signing key "cannot be reset if you manage it yourself and lose it". APIs that authenticate by certificate (for example Google OAuth) must register the **Play app-signing** fingerprints, which for hybrid signing means three keys, not only the upload key. | answer/9842756; docs.flutter.dev/deployment/android |
| P5 | Flutter Android signing: `key.properties` outside source control, a `release` `signingConfig` in `build.gradle.kts`, and `flutter build appbundle`. R8 shrinking is on by default for release builds. `--build-name`/`--build-number` override `versionName`/`versionCode`. | docs.flutter.dev/deployment/android |
| P6 | TestFlight internal testing: up to 100 App Store Connect users with access to the app. Internal testers can test each build for 90 days. Apple's text ties App Review of a beta build to **external** testers. The Beta App Description and feedback email are required "when you distribute your app to external testers". | developer.apple.com/help/app-store-connect: TestFlight overview, Add internal testers, Provide test information |
| P7 | **Export compliance applies to TestFlight builds.** A build without an encryption answer is marked "Missing Compliance". The answer can be given per build in App Store Connect, or once with the `Info.plist` encryption key. Apple says the determination, and any claimed exemption, is the developer's responsibility. | Overview of export compliance; Provide export compliance information for beta builds |
| P8 | App Store Connect privacy: "A privacy policy URL is required for all apps." The App Privacy data-collection answers are required "if you're distributing your app on the App Store". | Manage app privacy |
| P9 | App Store Connect API: the Account Holder must first request API access, and it is approved case by case. Team keys (Account Holder or Admin) apply to all apps and can't be limited to one app. Individual keys allow one per user. A key "can only be downloaded once". | App Store Connect API (Get started) |
| P10 | Flutter iOS: `flutter build ipa` produces the archive and `.ipa`, with `--export-options-plist` for manual profiles. Upload is through Transporter, Xcode, or `xcrun altool --upload-app --type ios -f <ipa> --apiKey <id> --apiIssuer <issuer>`. "Each upload requires a unique build number." | docs.flutter.dev/deployment/ios |
| P11 | GitHub Actions iOS signing without a third-party action: secrets for the base64 `.p12` certificate, its password, the base64 `.mobileprovision` and a keychain password; a temporary keychain made with `security`; and the profile copied into `~/Library/MobileDevice/Provisioning Profiles`. Hosted runners are destroyed after the job. | docs.github.com: Installing an Apple certificate on macOS runners for Xcode development |

## Context from James Petersen (2026-10-31)

- He will have access to the Apple Developer and Google Play developer accounts associated with the app listings, as owner.
- V2 is a new version of an existing platform. V1's privacy policy and terms of service are published, and V1 has a Google OAuth registration.
- Store listings may already exist for V1's packaged PWA. Their package name and bundle ID are not in this repository. Unit 10's Q4 chose `app.zipcaptions.captions` on the basis that the `com.zipcaptions.*` scaffold IDs were never uploaded; it didn't consider V1's listings.

---

## Questions

Please fill in the letter after each `[Answer]:` tag. My recommendation is marked on each question. Opus is recommended for reviewing the answers to Questions 3 to 6 and 10 to 12 (signing, secrets, privacy, encryption).

## Question 1 (store identity; decide first)
Which store listings does Alpha 1 ship to?

A) New listings for `app.zipcaptions.captions` on both stores, kept separate from any V1 PWA listing. Internal-only V2 builds never reach V1 users. Whether V2 later replaces V1's listings (which would mean reusing V1's IDs, and on Play V1's app-signing key) is recorded as a Backlog decision for the public release. (Recommended)
B) The existing V1 PWA listings. V2 takes V1's package name and bundle ID, which reverses Unit 10's Q4 ID decision and changes `applicationId`, `namespace`, the Kotlin package path and the iOS bundle ID. Android builds must be signed so that Play accepts them as updates to V1. Also, the Data safety exemption (P2) covers only apps that are exclusively on the internal track, and V1's listing would already be in production.
C) Other (please describe after [Answer]: tag below)

If you know V1's IDs, please add them after the answer.

[Answer]: A

## Question 2 (human prerequisites)
For the listing chosen in Question 1, which of these exist today? List each one that does.

- (a) The bundle ID registered in the Apple Developer account (Certificates, Identifiers and Profiles)
- (b) An App Store Connect app record using it
- (c) A Play Console app with that package name (P1: the package name is fixed at the first upload)
- (d) An Android upload keystore you hold yourself, outside the repository
- (e) App Store Connect API access granted to the account (P9; needed only if Question 5 is A)

[Answer]: none as far as I'm aware

## Question 3 (Android signing)
A) Play App Signing with the Google-generated app-signing key (the default for a new app, P4). The upload key is a separate RSA 2048+ keystore that you generate and hold. CI receives it as GitHub Actions secrets: the base64 keystore, the store password, the key password and the alias. The keystore is written to `$RUNNER_TEMP` during the job and never committed (`key.properties` and `*.jks` are already gitignored). (Recommended)
B) Self-managed app-signing key uploaded to Play. Google can't reset it if it's lost (P4).
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 4 (iOS signing in CI)
A) Manual signing on a GitHub-hosted macOS runner, as in GitHub's guide (P11): an Apple Distribution certificate (`.p12`) and an App Store provisioning profile for the bundle ID as secrets, a temporary keychain, and `flutter build ipa --export-options-plist`. No third-party action. (Recommended)
B) Build and sign on your Mac with Xcode automatic signing for Alpha 1, with no iOS signing in CI. CI keeps `--no-codesign` until a later unit.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 5 (upload)
A) iOS: CI uploads with `xcrun altool` and an App Store Connect **team API key** with the App Manager role (P9, P10). The key's `.p8`, key ID and issuer ID are secrets. Android: CI produces the signed `.aab` as a workflow artifact, and you upload it in Play Console. This needs no new dependency. (Recommended)
B) Both by hand: CI produces the signed `.ipa` and `.aab` as artifacts; you upload the `.ipa` with Transporter and the `.aab` in Play Console. No API key.
C) Automate the Play upload too. That needs a new GitHub Action or fastlane `supply`, so a dependency approval, and a Play Developer API service account.
D) Other (please describe after [Answer]: tag below)

[Answer]: B

## Question 6 (when a release build runs, and who can reach the secrets)
A) A separate `release.yml`, triggered only by `workflow_dispatch`. Its jobs use a GitHub **Environment** named `alpha` that requires your approval and is limited to `develop` and `release/*`, and the signing secrets are stored on that Environment, not the repository. It never runs on `pull_request`, so fork PRs can't reach the secrets. (Recommended)
B) The same, triggered by pushing a tag
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 7 (versioning)
A) `versionName`/`CFBundleShortVersionString` from `pubspec.yaml` (`0.1.0`), and the build number from `github.run_number` through `--build-number`, so every upload is unique and increasing on both stores (P5, P10). (Recommended)
B) You set the build number by hand in `pubspec.yaml` before each release
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 8 (Android install floor, API 24, against the captioning floor, API 33)
A) Raise `zip_captions`' Android `minSdk` to 33. Below Android 13 the app can only show the "on-device captions aren't available" panel (Amendment 03 D-1), so the stores shouldn't offer it there. Revisit if a prompt-free on-device engine (the parked Sherpa-ONNX unit) lowers the floor. `docs/PLATFORM_SETUP.md` states the floor. (Recommended)
B) Keep API 24 and state the captioning floor in `docs/PLATFORM_SETUP.md` and the store text
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 9 (release manifest, R5)
A) Accept the release merged manifest as it is: `RECORD_AUDIO`; the biometric permissions for the device-security check; `MODIFY_AUDIO_SETTINGS`; `BLUETOOTH` capped at API 30 (with Question 8 A, no supported device grants it); and the signature-level receiver permission. Add an automated check to the release lane that fails if the merged release manifest gains any permission outside this list, `INTERNET` included. Observe the "Nearby devices" (`ACCESS_LOCAL_NETWORK`) behaviour on the Pixel 6 with the first Play-installed build, through the app and Settings only. (Recommended)
B) Also strip `BLUETOOTH` with `tools:node="remove"`, and decide which plugin supplies it first
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 10 (privacy policy, P3 and P8)
Both stores ask for a privacy policy URL, and Play also asks for a link "within your app". Play gives no internal-testing exemption.

A) Use V1's published privacy policy URL in both stores' fields for Alpha 1. Add a "Privacy policy" link in `zip_captions` Settings (an `app_en.arb` string and a `ZcStrings` getter) that opens it. Before a release beyond internal testers, you review the policy against V2's behaviour (on-device recognition by Apple or Google, local transcripts), as part of the release privacy gate. Please give the URL. (Recommended)
B) Fill in the store fields only, and move the in-app link to the release gate
C) Other (please describe after [Answer]: tag below)

[Answer]: A, privacy policy url is https://www.zipsolutions.org/privacy and terms and conditions is https://zipcaptions.app/terms

## Question 11 (iOS export compliance, P7 and R7)
A) You answer the encryption questions in App Store Connect for each Alpha 1 build. The `Info.plist` key is added only after you have made the determination, because it is yours to make and I won't claim an exemption. (Recommended)
B) You make the determination now and I add the matching `ITSAppUsesNonExemptEncryption` value. Please state it.
C) Other (please describe after [Answer]: tag below)

[Answer]: A, and we must ensure that our build process follows the requirements of each target platform.

## Question 12 (V1 Google OAuth registration, R6 and P4)
A) Alpha 1 makes no sign-in call from `zip_captions`, so Unit 11 doesn't touch the V1 OAuth registration. A Backlog note records that any future Android Google sign-in for this package must register Play's app-signing fingerprints (three keys with hybrid signing), not only the upload key. (Recommended)
B) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 13 (scope of the release privacy gate)
A) Unit 11 uses only Play Internal Testing and TestFlight internal testing: no closed, open or production track and no external TestFlight testers. Play's Data safety form (P2) and Apple's App Privacy answers (P8) stay with the release gate, prepared from Apple's speech-recognition prompt wording and Unit 10's design. (Recommended)
B) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 14 (the Alpha 1 gate on iOS, and G1)
You have no iPhone at the moment, and the gate needs an internal tester to install from TestFlight and complete a session. The TestFlight build is the first chance to run the physical-iPhone checks in `unit10-summary.md` section 9.

A) An internal tester with an iPhone running iOS 26, added as an App Store Connect user, runs the gate session and the section 9 checklist (a short tester script that I write, using the app's own flows and no transcript text in reports), and you record the results. G1 closes only on that run. (Recommended)
B) The Alpha 1 gate passes on Android only, and iOS is recorded as installed but not verified. G1 stays open.
C) Other (please describe after [Answer]: tag below)

If A, who is the tester, and which iPhone?

[Answer]: A, but I do not have the device yet

## Question 15 (release build settings)
A) No Dart obfuscation for Alpha 1 (there's no crash reporting to symbolicate, and obfuscation adds files to keep). R8 stays on, as Flutter's default. Because R8 can strip classes a plugin reaches by reflection, the gate session must run on the **store-installed** build, not a debug build. (Recommended)
B) Obfuscate with `--obfuscate --split-debug-info`, keeping the symbol files as private workflow artifacts
C) Other (please describe after [Answer]: tag below)

[Answer]: A - we don't have to worry about obfuscation since the repo is public and the project is FOSS

## Question 16 (tooling)
A) No new dependencies: no fastlane, no gems, no new GitHub Actions. The release lane uses `flutter`, `security`, `xcrun` and the actions already in use (R4). (Recommended)
B) Other (please describe after [Answer]: tag below)

[Answer]:A
