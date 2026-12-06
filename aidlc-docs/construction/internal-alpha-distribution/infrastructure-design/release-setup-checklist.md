# Release Setup Checklist and Local Release Runbook: Unit 11

**For**: James Petersen. **Date**: 2026-10-31.
**Rule**: this file names files, variables and settings, and never their values. Nobody types a password, a key or a keystore path that reveals a secret into an AI session, a commit, an issue or a log.

At Documentation Refinement a cleaned copy moves to `docs/` (for example `docs/RELEASING.md`), with per-change approval.

---

## Part 1. One-time setup

### 1A. GitHub (any time before the Unit 11 PR)
- [x] In the repository settings (Settings > Security and quality > Advanced Security), switch on the **dependency graph** and **Dependabot alerts**. James Petersen confirmed on 2026-10-31 that both were already on, and the REST check for vulnerability alerts returns 204.
- [x] Done 2026-10-31. The REST check shows `secret_scanning` and `secret_scanning_push_protection` enabled. Recommended (it backs up NFR-U11-P-03): on the same page, to the right of **Secret Protection**, click **Enable**, then **Enable Secret Protection**. Then, in the Secret Protection section, enable **Push protection**. This blocks a push that contains a recognised secret. The docs say secret scanning "can be enabled on any free public repository". Whether push protection is free isn't stated on those pages, so check what the settings page shows before you enable it. On 2026-10-31 the repository's Security overview showed secret scanning alerts as Disabled.
- [ ] Leave **Dependabot security updates** off. Their PRs always target `main` (`infrastructure-design.md` 4.4). Alerts still notify you.

### 1B. Upload key (before the first Android build)
Follow Flutter's "Build and release an Android app", section "Sign the app" (docs.flutter.dev/deployment/android).
- [x] Done 2026-11-01. Pick a folder **outside** the repository working tree for the keystore and its properties file, and only you can read it.
- [x] Done 2026-11-01 (JKS, as Flutter's command sets; keytool's "migrate to PKCS12" warning is advisory and was not acted on). Generate the upload keystore with the guide's `keytool -genkey ... -keyalg RSA -keysize 2048 -validity 10000 -alias upload` command, with `-keystore` pointing into that folder. `keytool` prompts for the passwords; type them only at its prompt.
- [x] Done 2026-11-01 (both files `-rw-------`). Create the properties file in the same folder with the guide's four keys: `storePassword`, `keyPassword`, `keyAlias`, `storeFile` (the keystore's absolute path). Then restrict it to your user (`chmod 600`).
- [x] Done 2026-11-01. Make an offline backup of the keystore and the passwords.
- [x] Checked 2026-11-01: not in `~/.zshrc`, `~/.zprofile` or `~/.zshenv`. In the shell you build from, set `ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES` to the properties file's absolute path, in that Terminal window only. Never put it in a file inside the repository, and never in a shell profile: AI sessions start their shells from the profile.

### 1C. Play Console (before the first Android upload)
- [x] Done 2026-11-01. Create the app in Play Console. The package name `app.zipcaptions.captions` is fixed by the first upload (I14), so check that it matches `applicationId`.
- [x] Done 2026-11-01, at the first upload. Keep Play App Signing at its default for new apps (Google-generated app-signing key; NFR-U11-AND-02).
- [x] Done 2026-11-01. Set the privacy policy URL to `https://www.zipsolutions.org/privacy`.
- [x] Done 2026-11-01. Under Test and release > Testing > Internal testing > Testers, create one email list of internal testers (up to 100) and copy the shareable opt-in link.
- [x] Done 2026-11-01. Add the Google account used on the Pixel 6 (`25071FDF600953`) to the list.

### 1D. Apple (at the iOS step, end of the unit)

**Pre-staged by the Unit 11 M-D run on 2026-12-03** (builder evidence: `../evidence/group-f-ios-prep.md`; nothing below pre-staged means a signing or store step was run — none was, per P-03):
- [x] `DEVELOPMENT_TEAM` is committed in `packages/zip_captions/ios/Runner.xcodeproj/project.pbxproj` for the `Runner` target's `Debug` and `Release` build configurations only (owner-provided team ID of 2026-12-03 — value lives in the run config `.agent/u11-completion-run-config.md`, never duplicated here; this file names settings, never values). `xcodebuild -list` parses; `flutter build ios --no-codesign` passes.
- [x] `ITSAppUsesNonExemptEncryption = false` is committed in `packages/zip_captions/ios/Runner/Info.plist` with a comment citing NFR-U11-IOS-04 and owner decision 2 — the export-compliance determination was made and every linked crypto-family dependency audited exempt (table in the evidence file). With the key in the build, TestFlight should not ask the per-build encryption question.
- [x] `UIScene` adoption verified (no change was needed): `UIApplicationSceneManifest` present with the engine's `FlutterSceneDelegate`, and `Runner/AppDelegate.swift` conforms to `FlutterImplicitEngineDelegate` — the migrated shape in Flutter's UIScene breaking-change doc. A debug `flutter run` on the iPhone 17 Simulator rendered the Home screen.

Remaining 1D rows are yours:
- [x] Done 2026-12-03. Register the explicit bundle ID `app.zipcaptions.captions` (Certificates, Identifiers and Profiles).
- [x] Done 2026-12-03. Create the App Store Connect app record and select that bundle ID. (A prior App Store Connect record held the name "Zip Captions" and could not be deleted — it had a build and a cancelled-in-review submission; it was renamed "Zip Captions (retired 2026-12)" to free the name. The new record's General information shows the bundle ID `app.zipcaptions.captions`.)
- [x] Done 2026-12-03. Create a TestFlight internal testing group and add yourself. (Group "Internal Alpha", two testers.)
- [x] Done 2026-12-03. In Xcode on your Mac, sign in with your Apple account so Automatic signing can use your team. (Confirmed in Xcode > Settings > Accounts: "Solutions Zip" team shows with no warning; the Apple Development certificate is created by Xcode on demand at first archive, do not hunt for one.)
- [x] Done 2026-12-06, verified on TestFlight build `0.1.0 (3)`: no "Missing Compliance" badge and no warnings of any kind (owner report, recorded in `../evidence/alpha1-ios-gate.md`). Confirm the export-compliance answer took: at the first upload, the build must not show "Missing Compliance" in TestFlight (the key above should make this automatic; the determination was made per NFR-U11-IOS-04 on 2026-12-03 and the gotrue JWT exemption RATIFIED by James Petersen on 2026-12-03 — see `../evidence/group-f-ios-prep.md`).

---

## Part 2. Per-release runbook (Android)

Run from the repository root unless a step says otherwise. Stop at the first failure; nothing is uploaded after a failed step.

1. **Commit state**: `git status` shows no modified tracked files, apart from `opencode.json` (a local tool setting that is never committed and isn't part of the build). Write down the branch and `git rev-parse HEAD`.
2. **Toolchain**: `flutter --version` reports the pin in `infrastructure-design.md` section 6.
3. **Advisories**:
   - The repository's Security tab shows no open Dependabot alert that affects `zip_captions`, or you assess each open alert in the release log row.
   - Check github.com/flutter/flutter/security/advisories and github.com/dart-lang/sdk/security/advisories for anything newer than the last log row.
4. **Gates**: `melos run analyze`, then `melos run test`. Both pass.
5. **Build number**: N is the last build number in `release-log.md` plus 1, or 1 for the first build.
6. **Build**: in `packages/zip_captions`, with `ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES` set:
   `flutter build appbundle --release --build-name 0.1.0 --build-number N`
   - The signing guard or the manifest guard may fail the build. Read the message; it names a variable, a key or a permission, never a value.
   - The bundle is in `build/app/outputs/bundle/release/`. It stays on this Mac.
7. **Upload**: Play Console > Test and release > Testing > Internal testing > create a release, upload the bundle, add short release notes, then review and roll out (Play Console Help, answer 9859348).
8. **Log**: add a row to `release-log.md`.
9. **Clean-up** (optional): once Play shows the release, you may delete the local bundle.

## Part 3. Per-release runbook (iOS, end of the unit)

Pre-staged for this runbook by the M-D run on 2026-12-03 (see 1D): `DEVELOPMENT_TEAM` is set for `Runner` Debug+Release, so Automatic signing has a team; the compliance key ships in `Info.plist`; `UIScene` is adopted. Steps 6 to 9 remain yours — the run built nothing signed (`flutter build ipa`, Validate and Distribute were never run).

Steps 1 to 5 as above. Then:

6. In `packages/zip_captions`: `flutter build ipa --release --build-name 0.1.0 --build-number N`.
7. Open the archive from `build/ios/archive/` in Xcode, choose **Validate App**, then **Distribute App** to App Store Connect. Or drag the `.ipa` from `build/ios/ipa/` into Transporter.
8. In App Store Connect, answer export compliance for the build (pre-staged: with `ITSAppUsesNonExemptEncryption` in the build this should already be answered — verify rather than answer), then add it to the internal group.
9. Add a row to `release-log.md`.

**Status 2026-12-06 (owner-interactive session):** steps 6–9 executed for `0.1.0 (3)`. Build 2 was rejected at delivery (ITMS-90683, missing camera purpose string — fixed by `NSCameraUsageDescription` in `510538f`); build 3 delivered with only the iOS 26 SDK FYI (issue #54). The owner ran the archive and Distribute personally (P-03 honoured — no signing in agent shells). Step 9 done (`release-log.md` row). Step 8 VERIFIED 2026-12-06: build visible to "Internal Alpha", no "Missing Compliance" badge. The physical-iPhone **IOS-05 gate session PASSED** on 2026-12-06 (owner, iPhone 11 Pro, iOS 16.3.1 — `../evidence/alpha1-ios-gate.md`); **Alpha 1 is declared for both platforms.** Part 3 is complete end to end.

## Part 4. Tester script (both platforms)

The tester installs from the store's tester link only and uses only the app's own screens. They report:
- the device model and OS version;
- the build number shown by Play or TestFlight;
- whether captions appeared;
- whether a recognised-text session ran in the chosen locale;
- any error message seen.

They never paste or quote recognised text, and send no screenshots that show transcript text.
