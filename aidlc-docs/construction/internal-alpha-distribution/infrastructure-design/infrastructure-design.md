# Infrastructure Design: Unit 11, Internal Alpha Distribution

**Date**: 2026-10-31.
**Inputs**:
- `plans/internal-alpha-distribution-infrastructure-design-plan.md`: facts I1-I16 and the answers;
- `nfr-requirements/nfr-requirements.md`, including **Amendment 1** (local build and manual upload for Alpha 1).

**Order**: Android first; the iOS work at the end of the unit.

## 1. Summary

Alpha 1 has no build server. James Petersen's Mac builds, signs and uploads each release by hand, following `release-setup-checklist.md`. The stores' internal tracks deliver it to testers. The repository gets four kinds of change:
- Gradle signing and manifest guards;
- one Settings link;
- the CI toolchain pin;
- a Dependabot configuration.

Release CI/CD is a Backlog item for when there are users (Amendment 1).

## 2. Component mapping

| Logical component | Infrastructure for Alpha 1 | Source |
|---|---|---|
| Build host | James Petersen's Mac: Flutter at the pinned version (section 6), the Android SDK, and, for the iOS step, Xcode 26 or later | NFR-U11-REL-05, IOS-02; I13 |
| Upload key store | One keystore file and one properties file **outside the repository working tree**, created and held by James Petersen. Only he can read them (`chmod 600`), and he keeps an offline backup. The repository holds only the name of the environment variable that points to the properties file. | Amendment 1, P-03 and AND-03; I12 |
| App-signing key | Play App Signing: Google generates and holds the key that signs the APKs testers install | NFR-U11-AND-02 |
| Android distribution | Play Console app `app.zipcaptions.captions`, **Internal testing** track. Testers come from one email list (up to 100), and each opts in with the shareable link. | I14; NFR-U11-P-04 |
| iOS distribution (end of unit) | App Store Connect record for `app.zipcaptions.captions` and a TestFlight internal group | NFR-U11-IOS-01 to IOS-05 (amended) |
| Release record | `infrastructure-design/release-log.md`, a committed log with one row per upload. It holds commit, branch, version, build number, store, Flutter version, and the gates and advisory results. It holds no tester identities and no transcript text. | Amendment 1, REL-04 |
| Supply-chain monitoring | The GitHub dependency graph and Dependabot alerts, plus `.github/dependabot.yml` for `github-actions` version updates. The runbook checks advisories before each build. | Amendment 1, REL-08; I7, I15 |
| Continuous integration | The existing `ci.yml` and `build-verify.yml`, moved to the Flutter pin and explicit labels: `ubuntu-24.04`, `macos-26` and `windows-2025` | Q3 A; I1, I16 |

## 3. Category review

| Category | Design |
|---|---|
| Deployment environment | One environment: the stores' internal tracks. No staging or production. Nothing is deployed from GitHub. |
| Compute | The Mac for release builds. GitHub-hosted runners only for the existing CI, which builds unsigned or debug outputs. |
| Storage | The signed `.aab` and `.ipa` stay in the gitignored `build/` folders on the Mac, and James Petersen may delete them once the store shows the build. Nothing signed is stored anywhere else (P-02). The keys are on the Mac, outside the repository, with James Petersen's offline backup. |
| Messaging | N/A. The stores send processing emails. |
| Networking | The Mac makes outbound HTTPS to Play Console and App Store Connect. The app gains no network path: the Android release manifest still declares no `INTERNET` (AND-04), and the Settings link hands the URL to the system browser. |
| Monitoring | Play Console's release status and pre-launch report, if Play produces one for internal tests; TestFlight's processing status; Dependabot alerts; the release log. There is no runtime telemetry (privacy constraints, Unit 10). |
| Shared infrastructure | N/A for this unit. No Google Cloud project, no GitHub Environment and no secrets are created for Alpha 1. Those belong to the Backlog item "Release CI/CD". |

## 4. Repository changes (for Code Generation)

### 4.1 Android (`packages/zip_captions/android/app/build.gradle.kts`)

1. **`minSdk = 33`** (AND-01).
2. **Release signing** (AND-03, amended):
   - Load the properties file from the absolute path in `ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES`. It uses Flutter's documented keys (`storePassword`, `keyPassword`, `keyAlias`, `storeFile`).
   - The release build type uses only that `signingConfig`, and the debug-key line is removed.
   - **Fail closed**: when the task graph contains a release-variant packaging task (bundle or assemble), the build fails before packaging if any of these is true:
     - the variable is unset;
     - the file is missing;
     - one of the four keys is missing or empty;
     - the `storeFile` doesn't exist.
   - The message names the variable or the key, never a value. Debug and profile builds, and so the existing CI, are unaffected.
3. **Manifest guard** (AND-04, amended): a check that runs after the release variant's manifest merge. It reads the merged manifest, collects every `uses-permission` and `uses-permission-sdk-23`, and fails the build if any name is outside the allow-list:
   - `RECORD_AUDIO`
   - `USE_BIOMETRIC`
   - `USE_FINGERPRINT`
   - `MODIFY_AUDIO_SETTINGS`
   - `BLUETOOTH`
   - `app.zipcaptions.captions.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`

   The error names each extra permission. Code Generation confirms, from the Android Gradle Plugin documentation for the version in this repository, how to get the merged manifest. That is the variant API's artifact for the merged manifest, rather than a guessed intermediate path.
4. **No obfuscation flags.** R8 stays at Flutter's default (AND-06).

### 4.2 The Settings privacy link (PRV-01; Q2 A)
- `url_launcher: 6.3.2` (the locked version) is added to `packages/zip_captions/pubspec.yaml`. Record a SECURITY-10 note: Flutter-team package, already in the lock file, approved by James Petersen on 2026-10-31.
- One Settings row, "Privacy policy", opens `https://www.zipsolutions.org/privacy` in the **external** browser (an external-application launch mode, not an in-app web view).
  - The string goes in `l10n/arb/app_en.arb`, in British English, with a `ZcStrings` getter.
  - If the browser can't be opened, Settings tells the user, using the pattern Settings already uses for errors (Code Generation finds it). Nothing about the failure is logged beyond the fact.
  - Code Generation confirms, in the `url_launcher` 6.3.2 README, any Android `<queries>` or iOS `LSApplicationQueriesSchemes` requirement for the call it uses. It then re-runs the manifest guard, because the plugin's own manifest must not add a permission.
- Example-based widget tests: the row renders, and tapping it calls the launcher with the policy URL, through an injected launcher seam.

### 4.3 Continuous integration (Q3 A)
- `ci.yml` and `build-verify.yml`:
  - `FLUTTER_VERSION` becomes the pin from section 6;
  - `ubuntu-latest` becomes `ubuntu-24.04`, `macos-latest` becomes `macos-26`, and `windows-latest` becomes `windows-2025` (I16).
- No other change. The action tags stay as they are, and Dependabot updates them (4.4).
- The tests running green in CI on the pinned toolchain is the evidence that the user asked for before the release workflow gets its own test gate (Q5).

### 4.4 Dependabot (Q4 A)
- `.github/dependabot.yml`: `version: 2`; one entry with `package-ecosystem: "github-actions"`, `directory: "/"`, `schedule.interval: "weekly"`, and `target-branch: "develop"` (gitflow). Code Generation re-checks `target-branch` in the options reference (I15).
- Settings that James Petersen switches on: the dependency graph and Dependabot alerts. **Dependabot security updates**, the automatic fix PRs, are left **off**, because their PRs always target `main` (I15), which gitflow reserves for `release/*` and `hotfix/*`. Alerts still notify, and fixes go through a normal `feature/*` PR. This is reversible in Settings at any time.

### 4.5 iOS (end of unit)
- Automatic signing with James Petersen's team on his Mac (I13). Before the iOS step, a short question picks how the team ID is supplied. The options are committing `DEVELOPMENT_TEAM`, which isn't a secret, or a local, untracked build setting.
- `ITSAppUsesNonExemptEncryption` is added only after James Petersen's export-compliance determination (IOS-04).
- Upload from Xcode's Organizer (Validate App, then Distribute App), or with Transporter (I13).

## 5. Security design

| Threat | Control |
|---|---|
| The upload key or its passwords leak through the repository | Both files stay outside the working tree. The template's `.gitignore` entries (`key.properties`, `*.jks`, `*.keystore`) stay as a second barrier. |
| They leak through an AI session or a log | No session reads, prints or edits either file, or asks for their contents. The Gradle errors name only variables and keys. The DeepSeek build prompt says so explicitly. |
| A release is signed with the debug key | The debug fallback is removed; the signing guard fails closed. Play also rejects a bundle signed by a key other than the registered upload key, after the first upload. |
| A permission creeps in through a plugin, such as `INTERNET` | The manifest guard fails the release build |
| A signed build is distributed outside the store | It stays in `build/` on the Mac (P-02), and the runbook never attaches or shares it |
| A vulnerable dependency or toolchain ships | The Dependabot alerts check and the Flutter and Dart advisory check before each build. The pinned Flutter is checked with `flutter --version`. The open advisory is in section 6. |
| The upload key is lost | James Petersen's offline backup. Otherwise Play's upload-key reset, which is possible because Google holds the app-signing key (P4). |

Separation of duties (SECURITY-13): the Gradle, CI and Dependabot changes go through the Unit 11 PR to `develop`. The release itself is a one-person act, recorded in the release log, under the one-maintainer exception (REL-09).

## 6. The Flutter pin (I10): decided B, 2026-10-31

**Decision** (James Petersen, verbatim): "B, we have to include the security patch."

- **The pin is Flutter `3.47.9`.** That is the newest `3.47.x` tag in `flutter/flutter` on 2026-10-31 (`git ls-remote`: 3.47.8 and 3.47.9 exist; 3.48 and later are only `-pre`). It comes after the patched 3.47.8 on the same stable line. Code Generation confirms in the Flutter SDK archive that 3.47.9 is a stable release, and records its Dart version.
- **It applies everywhere:**
  - the local release builds;
  - `ci.yml` and `build-verify.yml`;
  - all three packages, because the monorepo shares one toolchain;
  - zip_broadcast's desktop builds, which were affected on Windows and Linux.
- **Code Generation starts with the upgrade, as its own step group, before any Unit 11 feature work:**
  1. Read the breaking changes for 3.44 and 3.47. Those are the releases between 3.41 and 3.47 that have entries, now indexed in docs-mcp as `flutter-breaking-changes` and `flutter-release-notes`. Apply what applies to each package. The 3.44 item "Migrating Flutter Android projects to built-in Kotlin" is checked against this repository's AGP `8.11.1`, Kotlin `2.2.20` and Gradle `8.14`.
  2. Update the SDK constraints and the lock file only as far as the upgrade needs. Every changed package version is listed in the step's report (SECURITY-10).
  3. Run all gates in all three packages.
- **Device QA is repeated.** The Unit 10 Android device passes are repeated on a 3.47.9 build, through the app's own flows on the Pixel 6, in Unit 11's Build and Test, before the first Play upload. The Alpha 1 gate session then runs on the store-installed 3.47.9 build.
- **Who changes the SDK:** the local Flutter SDK checkout is outside the repository. James Petersen switches it, with `git checkout 3.47.9` in the SDK directory (Flutter's upgrade guide), or he approves it being done.

The original options are kept below for the record.

### Options as presented

The advisory GHSA-frr6-h895-5pxp (High) affects Flutter stable before 3.47.8. A `dart:io` TLS connection on Android, Windows or Linux can be intercepted by someone holding a certificate forged with one of the compromised eMudhra intermediate CAs. iOS and macOS are not affected. Our pin, 3.41.7, is affected.

- **A) Keep 3.41.7 for Alpha 1** (recommended):
  - Exposure needs an outbound `dart:io` TLS connection. The `zip_captions` Android release declares no `INTERNET` permission, and the manifest guard makes that a build failure if it changes. Without `INTERNET`, Android doesn't let the app open network sockets.
  - iOS is not affected, and the privacy link goes to the system browser.
  - The device QA from Unit 10 stays valid.
  - A **blocking** Backlog item goes in: move to Flutter 3.47.8 or later before any Android, Windows or Linux build with network access is given to anyone. That covers the zip_broadcast desktop alpha, Unit 12 and Unit 13.
- **B) Move to 3.47.8 in Unit 11:**
  - This jumps six minor releases.
  - It means re-running every gate and repeating the Unit 10 device passes before the first upload, which delays Alpha 1.
