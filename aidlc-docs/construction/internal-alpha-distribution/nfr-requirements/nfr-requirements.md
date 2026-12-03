# NFR Requirements: Unit 11, Internal Alpha Distribution (S-22, Alpha 1 gate)

**Date**: 2026-10-31.
**Inputs**:
- `plans/internal-alpha-distribution-nfr-requirements-plan.md`: 16 answers, with facts R1-R7 and P1-P11;
- `plans/internal-alpha-distribution-nfr-requirements-clarification-questions.md`: 3 answers;
- the Unit 10 carry-overs (`aidlc-state.md` Backlog; `mobile-platform-readiness/code/unit10-summary.md` sections 8 and 9).

**Scope**: `zip_captions` on Android and iOS, internal test tracks only. No product behaviour changes, apart from the minimum SDK and one Settings link.
**Order** (James Petersen, 2026-10-31): Android first; the iOS work at the end of the unit.

## 1. Binding principles

| ID | Requirement | Source |
|---|---|---|
| NFR-U11-P-01 | **Follow each platform's documented requirements.** Every step of the release lane (signing, building, uploading, store declarations) is checked against that platform's current documentation (Apple, Google Play, Flutter, GitHub) at Infrastructure Design and again at Code Generation, and the design cites the source for each step. Nothing is written from memory. | Q11 (James Petersen: "we must ensure that our build process follows the requirements of each target platform") |
| NFR-U11-P-02 | **No signed build is ever public.** No signed `.ipa` or `.aab` is a workflow artifact, a release asset or a committed file. Both are uploaded to their store from the job that built them, and they are destroyed with the hosted runner. Reason: Apple's Developer Program License Agreement, section 7.6, prohibits other distribution methods "or to enable or permit others to do so". Public workflow artifacts can be downloaded by anyone signed in to GitHub. Android follows the same rule for consistency. | Clarification 1 |
| NFR-U11-P-03 | **No secret in the repository, a log, a prompt or an artifact.** Signing keys, keystores, certificates, passwords and API keys exist only as GitHub Environment secrets that James Petersen enters, and as temporary files in `$RUNNER_TEMP` or a temporary keychain during a job. | Unit brief; Q3, Q4, Q6 |
| NFR-U11-P-04 | **Internal testers only.** Only Play Internal Testing and TestFlight internal testing are used: no closed, open or production track, and no external TestFlight testers. | Q13 |
| NFR-U11-P-05 | **No new dependencies.** No fastlane, gems or new GitHub Actions. The lane uses `flutter`, `security`, `xcrun`, `curl`, `openssl`, `gh` and the actions already in CI. | Q16 |

## 2. App identity and listings

- **New listings** for `app.zipcaptions.captions` on both stores, separate from any V1 PWA listing (Q1 A). Whether V2 later replaces the V1 listings is a Backlog decision for the public release.
- **Nothing exists yet** (Q2): the bundle ID registration, the App Store Connect record, the Play Console app and the upload keystore. Infrastructure Design writes the setup checklist that James Petersen follows. No key or password appears in the checklist, the repository or a prompt.
- The package name is fixed at the first Play upload, and the bundle ID at the App Store Connect record (P1).

## 3. Android requirements (built first)

| ID | Requirement | Source |
|---|---|---|
| NFR-U11-AND-01 | `minSdk = 33` for `zip_captions` (Android 13, the captioning floor, Amendment 03 D-1). `docs/PLATFORM_SETUP.md` states the floor at Documentation Refinement. Revisit if a prompt-free on-device engine lowers it. | Q8 A |
| NFR-U11-AND-02 | **Play App Signing** with the Google-generated app-signing key (new apps are enrolled automatically, with quantum-ready hybrid signing on Android 17 and later). The upload key is a separate RSA key of 2048 bits or more, in a keystore that James Petersen generates and holds. | Q3 A; P4 |
| NFR-U11-AND-03 | Release `signingConfig` in `build.gradle.kts`, read from a properties file that CI writes to `$RUNNER_TEMP` from the Environment secrets: the base64 keystore, the store password, the key password and the alias. The debug-key fallback is removed from the release build type. A release build without the signing inputs **fails**; it never signs with the debug key. | P5; SECURITY-15 (fail closed) |
| NFR-U11-AND-04 | **Release manifest allow-list** (Q9 A): `RECORD_AUDIO`, `USE_BIOMETRIC`, `USE_FINGERPRINT`, `MODIFY_AUDIO_SETTINGS`, `BLUETOOTH` (maxSdk 30), and `app.zipcaptions.captions.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`. The lane reads the merged release manifest and fails if any other permission appears, `INTERNET` included. | R5; Q9 A |
| NFR-U11-AND-05 | "Nearby devices" (`ACCESS_LOCAL_NETWORK`) is observed on the Pixel 6 with the first Play-installed build, through the app and Settings only. It is in neither manifest (R5). | Q9 A |
| NFR-U11-AND-06 | `flutter build appbundle`, with R8 on (Flutter's default) and no Dart obfuscation. The source is public (FOSS). | Q15 A; P5 |

## 4. iOS requirements (at the end of the unit)

| ID | Requirement | Source |
|---|---|---|
| NFR-U11-IOS-01 | Manual signing on a GitHub-hosted macOS runner. The secrets are an Apple Distribution certificate (`.p12`), its password, an App Store provisioning profile for `app.zipcaptions.captions` and a keychain password. The lane uses a temporary keychain and `flutter build ipa --export-options-plist`. | Q4 A; P10, P11 |
| NFR-U11-IOS-02 | Built with **Xcode 26 or later**, which App Store Connect requires for iOS apps ("Upload builds", Supported Xcode Versions). Infrastructure Design picks a runner image that has it, by an explicit label. | Apple, "Upload builds" |
| NFR-U11-IOS-03 | Upload from the job with `xcrun altool --upload-app` and an App Store Connect **team API key with the Developer role**. That is the lowest role that can upload ("Upload builds": Account Holder, Admin, App Manager or Developer). The Account Holder first requests API access, which Apple approves case by case (P9). | Clarification 1; SECURITY-06 |
| NFR-U11-IOS-04 | **Export compliance**: James Petersen answers the encryption questions in App Store Connect for each build, and the `Info.plist` key is added only after his determination. A build is "Missing Compliance" until it has an answer (P7). | Q11 A |
| NFR-U11-IOS-05 | The gate session and the section 9 checks run on a physical iPhone, with James Petersen as the tester. If no device is available by the end of the unit, the iOS session is recorded as **pending**, the unit closes, and Alpha 1 is declared only when the iOS session passes. G1 stays open until then. | Q14 A; Clarification 3 |

## 5. Release lane: security and reliability

| ID | Requirement | Source |
|---|---|---|
| NFR-U11-REL-01 | A separate `release.yml`, triggered **only** by `workflow_dispatch`, never by `pull_request` or `pull_request_target`. Its jobs use a GitHub Environment `alpha` that requires James Petersen's approval and is limited to `develop` and `release/*`. All signing and upload secrets are Environment secrets, not repository secrets. | Q6 A |
| NFR-U11-REL-02 | **Android upload from the job** through the Play Developer API: create an edit, `edits.bundles.upload`, set the internal track, commit. Use `curl`; no new dependency. The service account is invited in Play Console with permissions limited to this app and to releasing to testing tracks (SECURITY-06). Infrastructure Design prefers authentication without a long-lived key if the documentation and the tools on the hosted runner allow it. Otherwise the service-account key is an `alpha` Environment secret. | Clarification 1; SECURITY-06, 12 |
| NFR-U11-REL-03 | **The first Android upload is manual, once.** The API works only after at least one bundle has been uploaded through Play Console (Edits overview). To keep NFR-U11-P-02, the first bundle is built on James Petersen's Mac with his upload keystore and uploaded by him in Play Console. Infrastructure Design writes the commands, with no key or password in them. Every later upload goes through the lane. **To confirm at approval** (the alternative is an encrypted artifact, which adds a key to manage). | Edits overview; NFR-U11-P-02 |
| NFR-U11-REL-04 | **Versioning**: the version name comes from `pubspec.yaml` (`0.1.0`), and the build number from `github.run_number` through `--build-number`. So each upload is unique and increasing on both stores. | Q7 A; P5, P10 |
| NFR-U11-REL-05 | **Pinned toolchain** (SECURITY-10): explicit runner image labels, not `*-latest`, and every action in `release.yml` pinned by full commit SHA with the version as a comment. Flutter is pinned to the version that passed device QA. **Finding:** CI's `FLUTTER_VERSION` is `3.38.7` (`build-verify.yml:27`), while development and the Unit 10 device passes used `3.41.7` (`flutter --version`, 2026-10-31). The release lane uses `3.41.7`. Whether the existing CI moves too is decided at Infrastructure Design. | SECURITY-10; this session |
| NFR-U11-REL-06 | **Fail closed** (SECURITY-15): the job fails, and uploads nothing, on any of: a missing secret, a failed signature check, a manifest outside the allow-list (AND-04), a build-number collision, or a failed upload. The keychain and the temporary files are removed in an `always()` step. | SECURITY-15 |
| NFR-U11-REL-07 | **Logs** (SECURITY-03): no secret value is printed. GitHub masks registered secrets, and the lane never echoes decoded files or derived values. The lane doesn't run the app, so no transcript text can occur. | SECURITY-03 |
| NFR-U11-REL-08 | **Supply chain** (SECURITY-10): Dependabot alerts are switched on for the repository, a GitHub setting that James Petersen enables. Dependabot supports the `pub` and `github-actions` ecosystems (GitHub, "Dependabot supported ecosystems"). Each release run requests the dependency graph's SPDX SBOM through the REST API and keeps it with the run. An SBOM lists public open-source dependencies and is not a signed build, so NFR-U11-P-02 doesn't apply to it. | SECURITY-10; GitHub SBOM export |
| NFR-U11-REL-09 | **Separation of duties** (SECURITY-13): changes to `release.yml` go through a PR to `develop`, and a release run needs Environment approval. James Petersen is both the author and the approver. On a one-maintainer project that is a **documented exception**, made up for by the PR review record and the audit log. | SECURITY-13 |

## 6. Store declarations and privacy

| ID | Requirement | Source |
|---|---|---|
| NFR-U11-PRV-01 | The privacy policy URL is `https://www.zipsolutions.org/privacy`, used in both stores' fields. `zip_captions` Settings gets one "Privacy policy" link that opens it in the system browser: an `app_en.arb` string with a `ZcStrings` getter, in British English. **No terms link**, because neither store requires one. | Q10 A; Clarification 2 |
| NFR-U11-PRV-02 | The Play Data safety form isn't needed while the app is only on the internal track (P2). Apple's App Privacy answers are required for App Store distribution (P8). Both stay with the release privacy gate. | Q13 A |
| NFR-U11-PRV-03 | **For the release privacy gate**: the policy's V1-specific statements are listed in the clarification file. They cover browser storage, internal analytics, third-party advertising trackers, Facebook and X logins, and the absence of Apple or Google speech recognition. They are reviewed before any release beyond internal testers. | Clarifications, Q10 |
| NFR-U11-PRV-04 | No sign-in in Alpha 1, so the V1 Google OAuth registration isn't touched. Backlog: any future Android Google sign-in registers Play's app-signing fingerprints (three keys with hybrid signing), not only the upload key. | Q12 A; P4 |

## 7. Usability and maintainability

- The Alpha 1 gate session runs on the **store-installed** build, Play Internal Testing first, then TestFlight. R8 can strip classes that a plugin reaches by reflection, and only the store build shows it. It passes the Unit 10 rules: recognised text on screen, `segmentCount` > 0, the expected locale, and no SnackBar or toast. QA goes through the app's own flows only.
- The Android gate runs on the Pixel 6 (`25071FDF600953`). It also covers the open Android items from `unit10-summary.md` section 9 where a store build allows them: NFR-1.1 latency, the language-pack download on a phone, and an unsupported locale refused.
- Infrastructure Design writes the human setup checklist and a short tester script (the app's own flows, and no transcript text in any report).
- Performance and scalability: not applicable beyond the lane completing on hosted runners. NFR Design is skipped for this unit (Units Generation).

## 8. Compliance summary for this stage

| Rule | Result |
|---|---|
| SECURITY-01 (encryption at rest and in transit) | N/A: no new data store or network path in the app. The lane uses HTTPS to the stores. |
| SECURITY-02, 04, 07, 08 | N/A: no network intermediary, web app, network configuration or API endpoint in this unit |
| SECURITY-03 (logging) | Compliant by requirement: REL-07 |
| SECURITY-05 | N/A: no API parameters |
| SECURITY-06 (least privilege) | Compliant by requirement: the Developer-role API key (IOS-03), and a service account limited to this app's testing tracks (REL-02). One documented exception: a team API key can't be limited to one app (P9). |
| SECURITY-09 (hardening) | Compliant by requirement: no debug-key fallback in release (AND-03), and the manifest allow-list (AND-04) |
| SECURITY-10 (supply chain) | Compliant by requirement: REL-05 and REL-08. The existing CI's `*-latest` labels and the Flutter mismatch are recorded for Infrastructure Design. |
| SECURITY-11 (secure design) | Compliant: the misuse cases considered are a public signed build (P-02), a fork PR reaching secrets (REL-01), and debug signing in release (AND-03) |
| SECURITY-12 (credentials) | Compliant by requirement: P-03 and REL-02 |
| SECURITY-13 (integrity) | Compliant with the documented exception in REL-09 |
| SECURITY-14 | N/A: no runtime service. Store and GitHub audit logs are platform-provided. |
| SECURITY-15 (fail closed) | Compliant by requirement: AND-03 and REL-06 |
| Property-based testing | N/A for the release configuration. The one app change (the Settings link) gets example-based widget tests. |

No blocking findings.

## Amendment 1 (2026-10-31, at Infrastructure Design): local build and manual upload for Alpha 1

**Decision** (James Petersen, verbatim in `plans/internal-alpha-distribution-infrastructure-design-plan.md`): "For initial alpha, I would actually be fine with an entirely local build and package process, so that we can get an alpha release out as soon as is feasible, then implement the CI/CD once we've got actual users."

Alpha 1 is built, signed and uploaded on James Petersen's Mac. Release CI/CD is a Backlog item. The requirements above change as follows; anything not listed still applies as written.

| ID | Change for Unit 11 |
|---|---|
| P-02 | **Still applies.** The signed `.aab` and `.ipa` stay on James Petersen's Mac, in the gitignored `build/` folder. They reach testers only through the store: never committed, never attached to a GitHub release or issue, and never sent anywhere else. |
| P-03 | **Changed.** The upload keystore and its properties file live on James Petersen's Mac, **outside the repository working tree**, and only he creates them. No AI session (Claude, DeepSeek or Qwen) reads, prints or edits either file, or asks for their contents. No GitHub secrets exist for Alpha 1. |
| P-05 | **Changed.** `url_launcher` is approved as a direct dependency (Q2). `google-github-actions/auth` is the preferred authentication for the later CI lane (Q1 B); it isn't added in Unit 11. Any other new dependency still needs approval. |
| AND-03 | **Changed.** The release `signingConfig` reads a properties file whose absolute path is in the environment variable `ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES`. It uses Flutter's documented keys (`storePassword`, `keyPassword`, `keyAlias`, `storeFile`). Fail-closed and no debug fallback are unchanged: a release build fails, naming the variable or the missing key but never a value, if the variable is unset, the file is missing, or a key is missing. Debug and profile builds don't need the file. Reason for leaving Flutter's `android/key.properties` location: AI sessions read the working tree, and P-03 forbids secrets in a prompt. |
| AND-04 | **Changed (mechanism).** A Gradle check that runs after the release variant's manifest merge, and fails the build if the merged manifest declares a permission outside the allow-list. So every local release build enforces it. |
| IOS-01 | **Changed.** Automatic signing in Xcode on James Petersen's Mac, signed in with his Apple account (Flutter iOS guide). How the team ID is supplied is decided at the iOS step. |
| IOS-03 | **Changed.** Upload from Xcode (Validate App, then Distribute App on the archive) or with Transporter (Flutter iOS guide). No App Store Connect API key is created for Alpha 1. |
| REL-01, REL-02, REL-06 (the `always()` cleanup), REL-07 (CI logs), REL-09 | **Deferred** to the Backlog item "Release CI/CD". Its trigger is actual alpha users, with the tests seen working in CI. |
| REL-03 | **Superseded.** Every Alpha 1 Android upload is manual, not only the first. |
| REL-04 | **Changed.** `--build-name` comes from `pubspec.yaml`. `--build-number` is passed by hand: the last number in `infrastructure-design/release-log.md`, plus 1, shared by both stores. The later CI lane must start above the last local number. |
| REL-05 | **Changed.** The pin moves from `3.41.7` to **`3.47.9`** (Infrastructure Design I10, decision B: advisory GHSA-frr6-h895-5pxp), and the Unit 10 Android device passes are repeated on it. The local build checks `flutter --version` against the pin before building. The existing CI moves to the same pin and explicit runner labels (Q3 A). SHA-pinning applies to the future `release.yml`. |
| REL-06 | **Partly applies.** The signing guard (AND-03) and the manifest guard (AND-04) fail the build. The runbook stops on any failed gate or failed upload. |
| REL-08 | **Changed.** James Petersen switches on the dependency graph and Dependabot alerts. `.github/dependabot.yml` adds weekly `github-actions` version updates to `develop`. The runbook checks open Dependabot alerts and the Flutter and Dart security advisories before each build (SECURITY-10: "documented in build instructions"). The bill of materials for an internal build is the committed `pubspec.lock` at the logged commit. The SPDX SBOM export moves to the CI lane, and is required before any production release (SECURITY-10 applies it to "production deployments"). |

**Code Generation finding (2026-10-31): speech_to_text 7.3.0 to 7.5.0.** This replaces Unit 10's NFR decision to "stay on `speech_to_text` 7.3.0 for Alpha 1".
- Under Flutter 3.47.9, SwiftPM builds 7.3.0 with its `Package.swift` floor of macOS 10.14, and both macOS apps fail on `SFTranscription`, which needs 10.15. 7.5.0 declares 10.15. CocoaPods can't be relied on, because Flutter's guide says disabling SwiftPM "won't be allowed in the future".
- James Petersen approved the upgrade on 2026-10-31 (plan Step A7a).
- The upstream issues #673 and #678 are still fixed only in the 7.6.0 betas.
- The repeated Unit 10 Android device passes in Build and Test cover the new version.

**Backlog item "Release CI/CD"** (from this amendment): `release.yml`, triggered by `workflow_dispatch` only, in Environment `alpha` with approval, with the test gate (Q5), the shape in Q6 A, and the team ID as an Environment variable (Q7 A). It authenticates to Play with `google-github-actions/auth` through a service account limited to "Release apps to testing tracks", and uploads iOS with a Developer-role API key. It has the SPDX SBOM per run, actions pinned by SHA, and build numbers that continue from the release log.

**Compliance after Amendment 1**: SECURITY-12 is met by the keys staying outside the repository and away from AI sessions. SECURITY-10 is met by Dependabot, the advisory check in the runbook, the lock file and the patched pinned toolchain (`3.47.9`). SECURITY-13 relies on the PR record for the Gradle and CI changes, and on Play App Signing. SECURITY-15 is met by the signing and manifest guards. No blocking findings.

## Amendment 2 (2026-11-01, at Code Generation): code-generation toolchain on Dart 3.13

**Finding.** On Flutter 3.47.9 (Dart 3.13.7), `riverpod_generator` 2.6.4 on analyzer 7.6.0 fails with `Missing implementation of visitDotShorthandPropertyAccess` and hangs. The same versions generated code for Unit 10 on Flutter 3.41.7, so Amendment 1's SDK pin caused it. No riverpod 2 release supports a newer analyzer, and `freezed` 2.5.8, `json_serializable` 6.9.5 and `drift_dev` 2.28.0 share the same analyzer, so the stack moves together to the analyzer 14 line.

**Decision (James Petersen, 2026-11-01): migrate inside Unit 11**, before the privacy link (plan Group R). Rejected: shipping Alpha 1 with the generator broken and migrating in a later unit; a hand-written provider as an exception to `docs/RIVERPOD_CONVENTIONS.md`.

| Item | Change |
|---|---|
| P-05 (no new dependencies) | **Changed.** Major upgrades: `flutter_riverpod` 3, `riverpod_annotation` 4, `riverpod_generator` 4, `freezed` 4, `freezed_annotation` 3; minor upgrades: `json_annotation`, `json_serializable`, `build_runner`, `drift`, `drift_dev`; `sqlite3` 2 to 3. Removed: `sqlite3_flutter_libs` (replaced by `sqlite3` 3's build hooks) and `drift_flutter` (unused). New transitive packages: `hooks`, `code_assets`, `native_toolchain_c`. Versions are in the plan's Group R table. |
| Behaviour | Kept as Riverpod 2: no automatic provider retry (B-R1), the same provider names (B-R3), no pre-emptive `updateShouldNotify` override (B-R4). Riverpod 3's pausing of out-of-view listeners has no global switch; it is audited (B-R2) and covered by a device check. |
| REL-05 | **Extended.** The repeated Unit 10 Android device passes also cover Riverpod 3 and `sqlite3` 3, plus three Group R checks (transcript save, reopen and search; Settings during a session; microphone denial) and a smoke run of Zip Broadcast on macOS (corrected 2026-11-01: Zip Captions is iOS and Android only). |
| Supply chain | `sqlite3` 3 downloads a prebuilt SQLite during the build. The package says the binaries are built on GitHub Actions, published through immutable releases, checked against sha256 hashes shipped in the pub.dev package, and carry SLSA level 3 attestations from 3.5.2. The first build on a machine needs network access. |

**Compliance after Amendment 2**: SECURITY-10 is met by the approval, the lock file, the R7 publisher notes and `sqlite3`'s hash-checked downloads. No blocking findings. `docs/RIVERPOD_CONVENTIONS.md` gets the Riverpod 3 notes (retry, naming) at Documentation Refinement.
