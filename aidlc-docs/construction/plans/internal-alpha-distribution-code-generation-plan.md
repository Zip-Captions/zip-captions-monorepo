# Code Generation Plan: Unit 11, Internal Alpha Distribution

**Stage**: Construction, Code Generation Part 1 (planning). Infrastructure Design approved 2026-10-31.
**This plan is the single source of truth for Code Generation Part 2.** Execute the steps in order, tick each one when it's done, and don't add work that isn't written here.
**Builder**: a DeepSeek opencode session (James Petersen's decision), started with the prompt that follows plan approval.
**Workspace root**: `/Users/oblivious/Documents/zip-captions-monorepo` (brownfield Flutter monorepo, melos workspace). Application code goes under `packages/`, CI under `.github/`, and the records under `aidlc-docs/construction/internal-alpha-distribution/code/`. Never put application code in `aidlc-docs/`.

## 1. Unit context

- **Story**: S-22, Mobile Captioning Alpha (`inception/user-stories/phase2-stories.md`). This unit delivers:
  - the signed store build;
  - the Alpha 1 gate criterion: "every criterion above holds on that build";
  - "no transcript content appears in the logs".

  Unit 10 delivered the behaviour.
- **Inputs**:
  - `construction/internal-alpha-distribution/nfr-requirements/nfr-requirements.md`, including Amendment 1;
  - `infrastructure-design/infrastructure-design.md`, sections 4 to 6;
  - `infrastructure-design/handoff-summary.md`.
- **Order**:
  - Group A: the Flutter 3.47.9 upgrade, first, because of advisory GHSA-frr6-h895-5pxp.
  - Group B: CI and Dependabot.
  - Group C: the Android release configuration.
  - Group R: the code-generation toolchain on Dart 3.13 (added 2026-11-01). It runs before D3, which needs a working generator.
  - Group D: the Settings privacy link.
  - Group E: the records.
  - Group F (iOS) is **not** run in this pass. It comes at the end of the unit, after one question.
- **Dependencies**: Unit 10 is merged (`008fd8a`). There is no backend, database or API in this unit.
- **Package boundaries**:
  - `zip_captions`: the Android Gradle files, Settings, the ARB file and `ZcStrings`.
  - Both apps: the pubspec Flutter constraint, and the macOS and iOS deployment targets if 3.47 requires them.
  - `zip_core`: only what the upgrade needs (analyzer fixes).
  - `zip_broadcast` has no tracked `android/` folder. Its untracked `packages/zip_broadcast/android/.gradle/` cache is not touched and is never staged.

## 2. Rules for the build session

1. **Signing material.** Never read, print, open, search for, create or edit an upload keystore, a `.jks` or `.keystore` file, or a key properties file. Never ask for their location or contents. The only properties file the session may create is the throwaway guard-test file in C4, which holds no password and no key.
2. **Builds.** No signed release build for upload. The session runs release builds only to prove the guards fail (C4).
3. **Git.** Never `git commit`, `stash`, `push`, `reset`, `checkout -- <file>` or `clean`, and don't create branches or worktrees. James Petersen commits before the PR. The one exception is the temporary manifest edit in C4, which is reverted by hand and checked with `git diff`.
4. **Dependencies.** No new dependencies, apart from `url_launcher` (approved). No `flutter pub upgrade` and no `dart pub upgrade`. Lock-file changes are limited to what the SDK change forces (A4). Exceptions: the targeted `speech_to_text` upgrade (A7a), and the constraint changes and removals listed in R2, which are the only dependency changes Group R may make.
5. **Scope.** Don't edit `docs/`, `aidlc-docs/audit.md` or `aidlc-docs/aidlc-state.md`. Records go only in `aidlc-docs/construction/internal-alpha-distribution/code/`.
6. **The Flutter SDK checkout** is outside the repository. Don't change it. If `flutter --version` isn't 3.47.9, stop and report.
7. **Documentation.** Check every platform or package claim with docs-mcp (`search_docs`) before acting on it. The libraries are listed in `infrastructure-design/handoff-summary.md`. Don't rely on memory.
8. **On failure.** Fix only what's needed, and don't change any product behaviour. If a fix would change behaviour, or needs a new dependency, stop and report.
9. **Tools.** Use `python3`, not `python`. No emojis in any file.
10. **The manifest allow-list** (NFR-U11-AND-04):
    - `android.permission.RECORD_AUDIO`
    - `android.permission.USE_BIOMETRIC`
    - `android.permission.USE_FINGERPRINT`
    - `android.permission.MODIFY_AUDIO_SETTINGS`
    - `android.permission.BLUETOOTH`
    - `app.zipcaptions.captions.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`

## 3. Steps

### Group A: Flutter 3.47.9 upgrade

- [x] **Step A0 (James Petersen, before the session).** Done 2026-10-31: `flutter --version` reports Flutter 3.47.9, framework revision `c197ca5199` (the same commit as the `3.47.9` tag), Dart 3.13.7. Switch the local Flutter SDK to `3.47.9` (Flutter's upgrade guide: `git checkout 3.47.9` in the SDK directory), then run `flutter --version`.
- [x] **Step A1. Confirm the toolchain.**
  - Run `flutter --version` and `dart --version`.
  - Record the Flutter version, the Dart version and the engine revision in the summary (E1).
  - Confirm through docs-mcp or the Flutter SDK archive that 3.47.9 is a stable release at or after 3.47.8.
  - Stop if anything differs.
- [x] **Step A2. Breaking-change review.**
  - From docs-mcp `flutter-breaking-changes` and `flutter-release-notes`, list every item for 3.42 to 3.47 in a table in the summary, with an "applies to this repo?" column backed by a `git grep` result.
  - Pre-check, 2026-10-31: no use of `describeEnum`, `onReorder`, `cacheExtent`, `TextInputConnection.setStyle`, `IconData` subclassing, page transition builders or `RawMenuAnchor`.
  - Items to check in particular:
    - **(a)** "Increase macOS minimum supported version from 10.15 to 12". Both apps' macOS targets are `11.0` (A5).
    - **(b)** "Bump flutter version from 13.0 to 15.0". Confirm whether this is the iOS minimum deployment target; `zip_captions/ios` is at `13.0` (A6).
    - **(c)** Swift Package Manager is on by default since 3.44 (A7).
    - **(d)** `isSemantics` and `matchesSemantics` are stricter in 3.47. `packages/zip_captions/test/widgets/viewer_status_region_test.dart` uses them.
    - **(e)** "Migrating Flutter Android projects to built-in Kotlin" applies only to AGP 9 and later. This repository is on AGP `8.11.1`, Kotlin `2.2.20` and Gradle `8.14`, so **no migration and no AGP upgrade** in this unit, unless the 3.47.9 build refuses these versions. In that case, stop and report the exact message.
    - **(f)** The `UIScene` migration: "apps that haven't adopted the `UIScene` lifecycle will crash on startup when built with Xcode 27". Record whether `zip_captions/ios/Runner/Info.plist` has `UIApplicationSceneManifest`. Changing it is Group F.
- [x] **Step A3. SDK floor guard.** In `packages/zip_captions/pubspec.yaml` and `packages/zip_broadcast/pubspec.yaml`, change `environment: flutter: '>=3.38.0'` to `'>=3.47.8'`. Pub then refuses to resolve with a Flutter version that has the advisory. Leave the Dart `sdk` constraints unchanged unless pub requires otherwise.
- [x] **Step A4. Resolve.**
  - Run `flutter pub get` at the repository root.
  - Compare `pubspec.lock` with `git diff` and list every changed package and version in the summary. Expect only SDK-pinned packages (for example from `flutter_test` or `flutter_localizations`).
  - If a hosted package moves for any other reason, stop and report.
- [x] **Step A5. macOS deployment target.**
  - Only if A2(a) confirms that 12.0 is the new minimum: set `MACOSX_DEPLOYMENT_TARGET = 12.0` in every build configuration of `packages/zip_captions/macos/Runner.xcodeproj/project.pbxproj` and `packages/zip_broadcast/macos/Runner.xcodeproj/project.pbxproj`, and `platform :osx, '12.0'` in both `macos/Podfile`.
  - Re-run `pod install` only through `flutter build macos`.
- [x] **Step A6. iOS deployment target.** Only if A2(b) confirms a higher iOS minimum: set `IPHONEOS_DEPLOYMENT_TARGET` to that minimum in every configuration of `packages/zip_captions/ios/Runner.xcodeproj/project.pbxproj`, and update the commented `platform :ios` line in `ios/Podfile` to match.
- [x] **Step A7a. speech_to_text 7.3.0 to 7.5.0** (added 2026-10-31, approved by James Petersen: "approved").
  - **Why:** the first A7 run failed in both macOS apps with `'SFTranscription' is only available in macOS 10.15 or newer`. speech_to_text 7.3.0's `darwin/speech_to_text/Package.swift` declares `.macOS("10.14")`, which SwiftPM uses from Flutter 3.44 on. 7.5.0 declares `.macOS("10.15")`. Turning SwiftPM off isn't an option: Flutter's SwiftPM guide says "the CocoaPods registry becomes read-only on December 2, 2026 and disabling SwiftPM won't be allowed in the future".
  - **Change:**
    - In `packages/zip_core/pubspec.yaml`, change `speech_to_text: ^7.0.0` to `speech_to_text: ^7.5.0`.
    - Run `flutter pub upgrade speech_to_text` at the repository root. This targeted upgrade is the one exception to rule 4.
    - `pubspec.lock` must move `speech_to_text` to `7.5.0`. List every other entry that moves, such as `speech_to_text_platform_interface` or `speech_to_text_windows`, with old and new versions, in the summary. If a package outside the speech_to_text family moves, stop and report.
  - **The Android check comes first:** run `flutter build apk --debug` in `packages/zip_captions` before A7. 7.5.0 "Migrates to built-in Kotlin" (its CHANGELOG), and this repository is on AGP 8.11.1 with the Kotlin Gradle Plugin 2.2.20. If the build fails, stop and report the exact error. Don't upgrade AGP or Kotlin, and don't change the plugin.
  - **Behaviour review:** compare 7.3.0 and 7.5.0 from the plugin's CHANGELOG (7.4.0: Android now respects `pauseFor`, an iOS Swift concurrency fix, Windows fixes; 7.5.0: Flutter 3.44 minimum, built-in Kotlin). Confirm with `git grep` that no package passes `pauseFor`. Record both in the summary.
  - **SECURITY-10 note in E2:** the publisher (csdcorp.com), the version change, the approval, and the reason.
- [x] **Step A7. Build the Apple targets and keep the tool's migrations.** (Second run, after A7a. The first run, before A7a, failed on speech_to_text's macOS floor. The iOS no-codesign build had passed.)
  - Run `flutter build macos` in both apps, and `flutter build ios --no-codesign` in `zip_captions`.
  - Keep any project migration that the Flutter tool writes, such as Swift Package Manager integration or `Podfile.lock` updates.
  - Check with `git diff` that no change adds or alters `DEVELOPMENT_TEAM`, `CODE_SIGN_*`, `PROVISIONING_PROFILE*` or the bundle identifiers. If one does, revert that part by hand and report it.
  - List every changed Apple project file in the summary.
- [x] **Step A8. Analyzer and test fixes.**
  - Run `melos run analyze`. It uses `--fatal-infos`, so new deprecations fail.
  - Fix each finding with the documented replacement API, with no behaviour change, and list each fix in the summary.
  - Run `melos run test`, and fix the A2(d) semantics-matcher failures the same way.
  - Compare the test counts with the Unit 10 baseline in `aidlc-docs/construction/mobile-platform-readiness/code/unit10-summary.md`. Any test removed or skipped must be justified.
- [x] **Step A9. Group A gate.** All of these must pass:
  - `melos run analyze`;
  - `melos run test`;
  - `flutter build apk --debug` in `packages/zip_captions`;
  - the A7 Apple builds.

  Linux and Windows are checked by CI after B1.

### Group B: CI and Dependabot

- [x] **Step B1. CI pin and labels.**
  - In `.github/workflows/ci.yml` and `.github/workflows/build-verify.yml`, set `FLUTTER_VERSION: "3.47.9"`.
  - Replace the labels: `runs-on: ubuntu-latest` becomes `ubuntu-24.04`, `macos-latest` becomes `macos-26`, and `windows-latest` becomes `windows-2025`.
  - Change nothing else: not the action versions, not the steps.
- [x] **Step B2. Dependabot.**
  - First check `target-branch` in docs-mcp `github-dependabot` (the options reference).
  - Then create `.github/dependabot.yml`:
    ```yaml
    version: 2
    updates:
      - package-ecosystem: "github-actions"
        directory: "/"
        schedule:
          interval: "weekly"
        target-branch: "develop"
    ```
  - If the docs show that `target-branch` behaves differently, stop and report instead of guessing.

### Group C: Android release configuration (`packages/zip_captions/android/app/build.gradle.kts`)

- [x] **Step C1. `minSdk = 33`** (NFR-U11-AND-01). It replaces `flutter.minSdkVersion`, with a one-line comment that cites the Android 13 captioning floor (Amendment 03 D-1).
- [x] **Step C2. Release signing, fail closed** (NFR-U11-AND-03, amended). Follow the Kotlin DSL in Flutter's "Sign the app" (docs-mcp `flutter-deployment`), with these differences:
  - **Properties file:**
    - Read its path from `System.getenv("ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES")`, not `rootProject.file("key.properties")`.
    - Load it only if the variable is set and the file exists.
    - Never log the path's contents or any property value.
  - **Release signing config:** `signingConfigs.create("release")` uses the four documented keys: `keyAlias`, `keyPassword`, `storeFile` and `storePassword`.
  - **Release build type:** `buildTypes.release` uses `signingConfigs.getByName("release")`. **Delete** the `signingConfigs.getByName("debug")` line and its TODO comment.
  - **The guard:** when the task graph is ready, if any scheduled task belongs to the release variant and is a packaging task, throw `GradleException` when any of these is true:
    - (a) the variable is unset or blank;
    - (b) the file doesn't exist;
    - (c) any of the four keys is missing or blank;
    - (d) `storeFile` doesn't exist.

    The packaging tasks are `bundleRelease`, `assembleRelease`, and any `package*Release` or `sign*Release` task. Check the exact task names for AGP 8.11 in docs-mcp `android-gradle-plugin-extend` or the AGP task list.
  - **The messages** name only the variable or the missing key names. Use these texts:
    - (a) "Release signing: set ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES to the absolute path of the upload-key properties file."
    - (b) "Release signing: the file named by ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES does not exist."
    - (c) "Release signing: the properties file is missing: <comma-separated key names>."
    - (d) "Release signing: storeFile in the properties file does not exist."
  - **Not affected:** debug and profile builds, and tasks that don't package a release.
- [x] **Step C3. Manifest permission guard** (NFR-U11-AND-04, amended).
  - Use the AGP variant API for 8.11, from docs-mcp `android-gradle-plugin-extend`: `androidComponents.onVariants(selector().withBuildType("release"))`, with the merged-manifest artifact (`SingleArtifact.MERGED_MANIFEST`). Confirm the exact API in the docs before writing it. Don't read a hard-coded `build/intermediates/...` path.
  - Register the task `checkReleaseManifestPermissions`, which:
    - parses the merged manifest with the JDK's XML parser;
    - collects every `android:name` of `uses-permission` and `uses-permission-sdk-23`;
    - fails with `GradleException("Release manifest declares permissions outside the allow-list: <names>")` if any name is outside the allow-list in section 2, rule 10.
  - Make the release packaging tasks depend on it, so every release build runs it. It must also run on its own: `./gradlew :app:checkReleaseManifestPermissions` from `packages/zip_captions/android`, where `gradlew` exists after any Flutter Android build.
  - This task must not trigger the C2 signing guard, because it's not a packaging task.
- [x] **Step C4. Prove the guards, without a real key.** From `packages/zip_captions`:
  1. With `ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES` unset, `flutter build apk --debug` succeeds.
  2. With it unset, `flutter build appbundle --release` **fails** with message (a).
  3. With it set to `build/u11-missing.properties` (the file doesn't exist), the release bundle fails with message (b).
  4. Create `build/u11-guard-test.properties` containing only the line `keyAlias=upload`, with no password and no key. With the variable set to that file's absolute path, the release bundle fails with message (c), naming `keyPassword, storeFile, storePassword`. Then delete the file.
  5. `./gradlew :app:checkReleaseManifestPermissions` passes on the current manifest.
  6. Temporarily add `<uses-permission android:name="android.permission.INTERNET"/>` to `android/app/src/main/AndroidManifest.xml`. Run the task: it **fails** and names `android.permission.INTERNET`. Remove the line by hand, run `git diff -- android/app/src/main/AndroidManifest.xml`, which must show nothing, and run the task again: it passes.

  Record each command and its result in the summary, with the messages. Nothing uploads, and no signed file is produced.
- [x] **Step C5. Record the merged release permissions.** List the permissions that the guard read from the release variant, after Group D, so `url_launcher` is included.

### Group R: Code-generation toolchain on Dart 3.13 (added 2026-11-01)

**Why.** The first Part 2 run stopped at D3. On Flutter 3.47.9 (Dart 3.13.7), `dart run build_runner build` fails with `riverpod_generator on lib/main.dart: Exception: Missing implementation of visitDotShorthandPropertyAccess`, warns that the SDK language version 3.13.0 is newer than analyzer 7.6.0's language version 3.9.0, then hangs. The same analyzer 7.6.0 generated eight `.g.dart` files for Unit 10 on 2026-10-30 under Flutter 3.41.7, so the failure comes from this unit's SDK move, not from earlier code. The riverpod 2 line is unmaintained (`riverpod_generator` 2.6.5 and `riverpod_analyzer_utils` 0.5.10 were published in early 2025, capped at analyzer 7), so the generator can only be fixed by moving the whole code-generation stack to the analyzer 14 line. James Petersen chose to do that inside Unit 11 (2026-11-01, "Migrate inside Unit 11").

**Warning for every session until R6 passes:** `build_runner build --delete-conflicting-outputs` deletes the committed generated files before it fails. If a run fails, restore the generated files from `HEAD` (`git show HEAD:<path> > <path>`, file by file; never `git checkout`), and report it.

**Target versions** (pub.dev, checked 2026-11-01; analyzer 14 is the line that matches Dart 3.13):

| Package | Now | Target constraint | Notes |
|---|---|---|---|
| `flutter_riverpod` | 2.6.1 | `^3.4.3` | Runtime. Riverpod 3. |
| `riverpod_annotation` | 2.6.1 | `^4.0.7` | Runtime. Pins `riverpod` 3.4.3. |
| `riverpod_generator` | 2.6.4 | `^4.0.9` (dev) | Analyzer `>=13 <15`, `build <5`. |
| `freezed_annotation` | 2.4.4 | `^3.1.0` | Runtime, annotations only. |
| `freezed` | 2.5.8 | `^4.0.3` (dev) | Analyzer `>=14 <15`, Dart 3.13. |
| `json_annotation` | 4.9.0 | `^4.12.0` | Runtime. `json_serializable` 6.15 needs `>=4.12.0 <4.13.0`. |
| `json_serializable` | 6.9.5 | `^6.15.2` (dev) | |
| `build_runner` | 2.5.4 | `^2.16.2` (dev) | Corrected 2026-11-01 after the first R2 run: 2.17.0 (and `build` 4.1.0) are **retracted** on pub.dev, and 2.17.1 needs `build` 5, which `riverpod_generator` 4.0.9 caps below 5. Expect 2.16.2 with `build` 4.0.11 and analyzer 14.3 or later; the caret lets pub back off from 2.17.1 on its own. |
| `drift` | 2.28.2 | `^2.35.3` | Runtime. 2.32 moved to `sqlite3` 3. |
| `drift_dev` | 2.28.0 | `^2.35.2` (dev) | Every `drift_dev` release on analyzer 10 or later needs `drift >=2.30` and `sqlite3 ^3`. |
| `sqlite3` | 2.9.4 | `^3.8.0` | Runtime. Loads SQLite through build hooks. |
| `sqlite3_flutter_libs` | 0.5.42 | **remove** | sqlite3 3.0.0 changelog: "You should drop your dependencies on `sqlite3_flutter_libs` ... when upgrading." |
| `drift_flutter` | 0.2.7 | **remove** | Declared in `zip_core` but imported nowhere (`git grep "package:drift_flutter"` is empty). 0.3.1 would pull an end-of-life `sqlite3_flutter_libs` stub. |

**Behaviour decisions** (approved with this group; each is an exception to rule 8 only as far as written here):

- **B-R1, automatic retry off.** Riverpod 3 retries failing providers by default. Riverpod 2 did not, and the apps have explicit error and retry flows (permission, engine start, language packs). Keep Riverpod 2 behaviour: one public top-level function in `zip_core`, `Duration? noProviderRetry(int retryCount, Object error) => null;`, exported from the package, passed as `retry:` on every root `ProviderScope` or `ProviderContainer` in `lib/`. The first run found `zip_broadcast/lib/main.dart:58`, `zip_captions/lib/src/bootstrap.dart:86` (a `ProviderContainer`) and `zip_core/lib/src/output/overlay/overlay_window_entry.dart:72` and `:74`. Confirm from the `riverpod` 3.4.3 source whether a nested scope inherits its parent's `retry`. If it does, pass it on the roots only; if not, also on the nested scopes. Quote the source and list every site. In tests, add `retry: noProviderRetry` only where a test fails because of a retry (for example a pending timer), and list each one.
- **B-R2, out-of-view pausing stays on** (Riverpod 3 has no global switch). Audit, don't change: list every widget-level `ref.listen` that triggers a side effect, and every provider whose only listeners are widgets and that runs timers, streams or recording work. Report the list. Don't add `TickerMode`. If a test or a gate fails because of pausing, don't change the test or the code. Record it as an open issue and continue (see the run rules below).
- **B-R3, provider names unchanged.** Since 3.0.0-dev.18 the generator strips `Notifier` from provider names by default (`provider_name_strip_pattern` defaults to `Notifier$`), which would rename 20 providers such as `recordingStateNotifierProvider`. Keep the current names with a `build.yaml` in each package that sets `provider_name_strip_pattern` to a pattern that matches no class name. Confirm the option's semantics from the `riverpod_generator` 4.0.9 source in the pub cache before relying on it, and quote it in the summary. If the names can't be kept, stop and report.
- **B-R4, `==` filtering.** Riverpod 3 filters every provider's updates with `==`. With freezed models, setting `state` to an equal new instance no longer notifies. Don't override `updateShouldNotify` pre-emptively. If a test shows a listener relied on re-notification, don't change the test or the code. Record it as an open issue and continue.

**Run rules for Group R onward** (added 2026-11-01, so one session can run R1 to E3 without stopping on things it can resolve):

- **Fix, record and continue** (no stop) for:
  - a resolution failure that a different non-retracted version **within the same major line** of a table package fixes. Pick the newest one that resolves, and record the old constraint, the new one and why. A different major line, or a new package outside the table, still stops;
  - analyzer errors, compile errors and test failures caused by the migration that R4's rules cover (renamed APIs, `valueOrNull`, `ProviderException`, `ref.mounted`, family override signatures, freezed or drift deprecations). Record each fix by file;
  - a failed `build_runner` run caused by one source file. Fix that file under R4's rules, restore any deleted generated files from `HEAD`, and run again, up to three attempts in total;
  - environment problems with a documented fix that touches no repository file. For example, Gradle under Homebrew JDK 27: set `JAVA_HOME` for that command only to Android Studio's JBR (`/Applications/Android Studio.app/Contents/jbr/Contents/Home`). Never write `org.gradle.java.home` or a JDK path into a tracked file.
- **Record and continue with independent steps** (no stop): a B-R2 or B-R4 failure, or any failing test whose fix would change behaviour. Leave the test and the code as they are, note it under open issues, and carry on with every later step that doesn't depend on it. R6 and D7 then report the failure.
- **Stop at once** only for: signing material (rule 1); a runtime package outside the table moving; a different major line or a new package being needed; an AGP, Kotlin or Gradle change being needed; provider names that can't be kept (B-R3); `build_runner` still failing after three attempts; or a change to the database schema, `schemaVersion`, the PRAGMAs, the FTS5 table or the corruption-recovery path.
- **Checkpoint:** after each step, tick it and update the summary, so another session can pick up from the last tick.

**Steps.**

- [x] **Step R1. Read the migration sources.** Before editing, read and quote in the summary:
  - docs-mcp `riverpod`: `https://riverpod.dev/docs/3.0_migration` (all eight sections) and `https://riverpod.dev/docs/whats_new`;
  - the `freezed` changelog, 3.0.0 to 4.0.3 (3.0: classes must be `abstract` or `sealed`; 3.1.0: `when`/`map` restored; 4.0.0: no `final` in constructor parameters);
  - the `drift` changelog, 2.29 to 2.35.3, and docs-mcp `drift` (indexed 2026-11-01);
  - the `sqlite3` 3.0.0 changelog and docs-mcp `sqlite3`, "Build hook options" (indexed 2026-11-01);
  - the `riverpod_generator` changelog, 3.0.0-dev.12 to 4.0.9 (family overrides take `(ref, args)`; the name strip pattern).
- [x] **Step R2. Constraints and resolution.**
  - Change the constraints in the table, in every package pubspec that declares them (`zip_core`, `zip_captions`, `zip_broadcast`). Remove `sqlite3_flutter_libs` and `drift_flutter` from `packages/zip_core/pubspec.yaml`.
  - Run `flutter pub upgrade flutter_riverpod riverpod_annotation riverpod_generator freezed freezed_annotation json_annotation json_serializable build_runner drift drift_dev sqlite3` at the repository root. This is the only upgrade command in Group R.
  - List every lock-file change with old and new versions. Expected moves: the table's packages; build-time tooling reached only through dev dependencies (for example `analyzer`, `_fe_analyzer_shared`, `build`, `build_config`, `source_gen`, `dart_style`, `riverpod_analyzer_utils`); and the `sqlite3` 3 hook packages (`hooks`, `code_assets`, `native_toolchain_c`). If any other **runtime** package moves, stop and report.
- [x] **Step R3. Generator configuration.** Add `build.yaml` per B-R3 in each package that runs `riverpod_generator`. Don't change other builder options.
- [x] **Step R4. Source migration.** Apply the migration guide with the smallest change per site:
  - `valueOrNull` to `value` (Riverpod 3's `value` returns null instead of throwing). Also list every existing `AsyncValue.value` read in `lib/` that relied on throwing, and use `requireValue` there.
  - Typed `catch` blocks around `ref.read(...)`, `ref.watch(...)` or `.future` (12 typed `catch` blocks in `lib/` to review): unwrap `ProviderException` as the guide shows. Leave catches around non-provider calls alone.
  - `UnmountedRefException` from a `Ref` used after an `await`: guard with `ref.mounted`, as the guide shows. Don't swallow errors.
  - Family `overrideWith` closures in tests: the new `(ref, args)` signature.
  - The hand-written `StreamProvider` in `zip_core/lib/src/providers/on_screen_caption_target_provider.dart` stays hand-written in this unit. Check whether `==` filtering changes it (it emits `List`, compared by identity), and record the answer.
  - freezed: confirm with `git grep` that every `@freezed` class is `abstract` or `sealed` and no factory parameter is `final`. Fix any that aren't.
  - sqlite3 and drift: replace deprecated calls the analyzer reports (for example `dispose()` to `close()`). Don't change the schema, `schemaVersion`, the PRAGMAs, the FTS5 table or the corruption-recovery path.
  - B-R1: add `noProviderRetry` and pass it to every `ProviderScope` root.
- [x] **Step R5. Regenerate.** In `zip_core`, then `zip_captions`, then `zip_broadcast`, run `dart run build_runner build --delete-conflicting-outputs`. Every generated file may change, and that's expected. The run must finish with no errors. If it fails or hangs for 10 minutes, restore the generated files from `HEAD` (the warning above). Then follow the run rules: fix the source file it names and retry, up to three attempts in total, and stop after that.
- [x] **Step R6. Group R gate.** All must pass:
  - `melos run analyze` (`--fatal-infos`);
  - `flutter test` in each package, with counts equal to the Unit 10 baseline (zip_core 1326 passed, 5 skipped; zip_captions 443; zip_broadcast 195). Any test changed must be listed with the reason;
  - `flutter build apk --debug` (`zip_captions`);
  - `flutter build macos` in both apps, and `flutter build ios --no-codesign` (`zip_captions`). These are the first builds that use the `sqlite3` build hook on each platform;
  - C4 row 2 again (`flutter build appbundle --release` with the variable unset must still fail with message (a)), and the manifest guard on a clean tree.
- [x] **Step R7. Records, in the summary:**
  - the lock-file diff (R2);
  - the B-R1 roots, the B-R2 audit list, the B-R3 source quote and every R4 change by file;
  - where the `sqlite3` hook stored its download (`.dart_tool/hooks_runner/shared/sqlite3/build/download-<hash>/`), and which source it used;
  - SECURITY-10 notes for the runtime moves (confirm each publisher on pub.dev): `flutter_riverpod` and `riverpod_annotation` (publisher dash-overflow.net), `freezed_annotation` (dash-overflow.net), `json_annotation` (google.dev), `drift` and `sqlite3` (simonbinder.eu). For `sqlite3`, quote the package's supply-chain section: prebuilt binaries come from GitHub Actions, through immutable releases, "verifies downloads through sha256 hashes included in Dart sources uploaded to pub.dev", with SLSA level 3 attestations from 3.5.2;
  - the two removals and their reasons.

### Group D: Settings "Privacy policy" link (NFR-U11-PRV-01)

- [x] **Step D1. Dependency.**
  - Add `url_launcher: ^6.3.2` under `dependencies` in `packages/zip_captions/pubspec.yaml`, in alphabetical order with the existing entries.
  - Run `flutter pub get` at the root.
  - `pubspec.lock` must still resolve `url_launcher` `6.3.2`, with its entry changing from `transitive` to `direct main` and no other change. Record that diff.
  - Amended 2026-11-01: this workspace's lock file marks every entry `transitive`, so the label can't change. The accepted evidence is `dart pub deps --style=compact` listing `url_launcher 6.3.2` under `zip_captions`'s own dependencies, as the first run recorded.
- [x] **Step D2. API check.**
  - From docs-mcp `url_launcher` 6.3.2, confirm `launchUrl(Uri, {LaunchMode mode})` and `LaunchMode.externalApplication`.
  - Confirm that the Android `<queries>` and iOS `LSApplicationQueriesSchemes` configuration is needed only for `canLaunchUrl`. The code will **not** call `canLaunchUrl`.
  - Record the quotes in the summary. If the README says configuration is required for `launchUrl` with `https`, stop and report.
- [x] **Step D3. Opener seam.**
  - Create `packages/zip_captions/lib/src/providers/external_link_provider.dart`, following the style of `device_auth_provider.dart` (riverpod_annotation, `part '...g.dart'`).
  - It contains:
    - `const String privacyPolicyUrl = 'https://www.zipsolutions.org/privacy';`
    - `typedef ExternalLinkOpener = Future<bool> Function(Uri uri);`
    - `@Riverpod(keepAlive: true) ExternalLinkOpener externalLinkOpener(Ref ref)`, which returns a function that calls `launchUrl(uri, mode: LaunchMode.externalApplication)` and returns `false` on a `PlatformException`. It logs nothing.
  - Generate the `.g.dart` with `dart run build_runner build --delete-conflicting-outputs` in `packages/zip_captions`. After R5, the only generated change should be the new file. If other `.g.dart` files change again, report them.
  - The first run's source, kept in the summary (section 9), may be reused as it is: it already uses `Ref`, not a generated `Ref` subclass.
- [x] **Step D4. Strings.**
  - In `packages/zip_captions/l10n/arb/app_en.arb`, add the keys below, each with an `@key` description entry in the file's existing style. British English, no emojis.
    - `settingsAboutSection`: "About"
    - `settingsPrivacyPolicy`: "Privacy policy"
    - `settingsPrivacyPolicyOpenFailed`: "Couldn't open the privacy policy. You can read it at zipsolutions.org/privacy."
  - In `packages/zip_captions/lib/src/l10n/zc_strings.dart`, add one documented getter per key, in the `_value(...)` style.
  - Extend `test/l10n/zc_strings_test.dart` if it checks that every ARB key has a getter.
- [x] **Step D5. Settings row.** In `packages/zip_captions/lib/src/screens/settings_screen.dart`:
  - After the Accessibility section, add `_SectionHeader(strings?.settingsAboutSection ?? 'About')`.
  - Below it, add a `ListTile` with:
    - `key: const Key('settings-privacy-policy-tile')`;
    - `leading: const Icon(Icons.privacy_tip_outlined)`;
    - `title: Text(strings?.settingsPrivacyPolicy ?? 'Privacy policy')`;
    - `trailing: const Icon(Icons.open_in_new)`;
    - an `onTap` that calls `ref.read(externalLinkOpenerProvider)(Uri.parse(privacyPolicyUrl))`. If the result is `false` and the widget is still mounted, it shows a `SnackBar` with `settingsPrivacyPolicyOpenFailed`.
  - `strings` is `ref.watch(zcStringsProvider).value`, as in `home_screen.dart` after R4 (Riverpod 3 replaces `valueOrNull` with `value`).
  - Change no other row.
- [x] **Step D6. Widget tests.** Extend `packages/zip_captions/test/widgets/settings_screen_test.dart`, overriding `externalLinkOpenerProvider` with a fake that records the URIs. Example-based tests, no network:
  1. The tile with key `settings-privacy-policy-tile` shows "Privacy policy".
  2. Tapping it calls the opener once with `Uri.parse('https://www.zipsolutions.org/privacy')`.
  3. When the fake returns `false`, a `SnackBar` shows the open-failed text.
  4. When it returns `true`, no `SnackBar` is shown.
- [x] **Step D7. Re-run the manifest guard** (C3) and the R6 gates after adding the dependency, then complete C5. The `zip_captions` test count is the baseline plus the four D6 tests.

### Group E: Records

- [x] **Step E1. Summary.** Create `aidlc-docs/construction/internal-alpha-distribution/code/unit11-summary.md` with:
  - the toolchain (A1);
  - the breaking-change table (A2);
  - the lock-file and Apple project diffs (A4, A5, A6, A7, D1);
  - the analyzer and test fixes (A8);
  - the gate results and test counts against the Unit 10 baseline;
  - the C4 guard evidence and the C5 permission list;
  - the D2 quotes;
  - a list of every file modified or created.
- [x] **Step E2. SECURITY-10 note for `url_launcher`**, in the summary:
  - publisher: flutter.dev;
  - version: `6.3.2`, already in the lock file before this unit;
  - approved by James Petersen on 2026-10-31;
  - use: one external-browser link;
  - adds no permission (C5).
- [x] **Step E3. Tick the steps** in this plan as they complete, and stop at the end of Group E. Report back to the orchestrator: the summary path, the gate results, and any step that stopped.

### Group F: iOS (end of unit; not in this pass)

Planned later, after the Android gate. Only these headings are fixed now:
- F1. The team-ID question (commit `DEVELOPMENT_TEAM`, or a local untracked setting).
- F2. The `UIScene` adoption, if A2(f) shows it's missing.
- F3. `ITSAppUsesNonExemptEncryption`, only after James Petersen's export-compliance determination (NFR-U11-IOS-04).
- F4. James Petersen's local `flutter build ipa` and upload (checklist Part 3).

## 4. After Code Generation (Build and Test; James Petersen, not the build session)

1. Review the generated code and approve Code Generation.
2. Complete checklist 1B (the upload key) and 1C (the Play Console app).
3. Commit the unit's work, under the commit-before-PR rule.
4. Run checklist Part 2 for build number 1, and upload to Internal testing.
5. On the Pixel 6 (`25071FDF600953`), with the Play-installed build, using the app's own flows:
   - repeat the Unit 10 Android device passes on Flutter 3.47.9 and Riverpod 3;
   - Group R checks: save a session, reopen it from History, and search it (drift, `sqlite3` 3 and FTS5); open Settings during a captioning session and return, and confirm captions continue (B-R2); deny the microphone permission once and confirm the app shows its error state with no repeated prompt (B-R1);
   - then run the Alpha 1 gate session (S-22 criteria; NFR-U11 section 7), including the "Nearby devices" observation (AND-05).
6. On the Mac, a smoke run of Zip Broadcast, the macOS app, because Group R touches every package: launch it and run one session with the debug engine (G10: no real speech engine on desktop yet). Corrected 2026-11-01: Zip Captions ships on iOS and Android only. Its `macos/` target is built by CI but isn't a product.
7. Open the Unit 11 PR to `develop` after merging `develop` (PR #46) into the branch, following the CodeRabbit rules. Generated files are excluded from CodeRabbit's count. If the remaining files exceed 100, review in increments.

## 5. Traceability

| Requirement | Steps |
|---|---|
| S-22 "signed release build ... Play Internal Testing" | C2, C3, Build and Test 4-5 |
| S-22 "no transcript content appears in the logs" | D3 (the opener logs nothing); the existing Unit 10 log rules; Build and Test 5 |
| NFR-U11-AND-01, 03, 04, 06 | C1, C2, C3 (R8 stays at the default; no flags added) |
| NFR-U11-PRV-01 | D1-D6 |
| NFR-U11-REL-05 (pin), REL-08 (Dependabot), I10 | A1-A9, B1, B2 |
| NFR-U11-P-02, P-03 | Section 2 rules 1-3, C4 |
| SECURITY-10 | A3, A4, A7a, R2, R7, D1, E2, B2 |
| NFR-U11-REL-05 (repeat the device passes on the new toolchain) | R6, Build and Test 5-6 |
| SECURITY-15 | C2, C3, C4 |

## 6. Scope estimate

- 5 groups (A to E) and 26 steps in this pass, plus A0, which is James Petersen's.
- About 8 files modified:
  - 2 pubspecs;
  - `build.gradle.kts`;
  - the Settings screen;
  - `zc_strings.dart`;
  - the ARB file;
  - 2 workflows.
- Up to 6 Apple project files, if A5, A6 and A7 apply.
- 3 files created: the provider and its `.g.dart`, `dependabot.yml` and the summary.
- One test file extended.
- Group R (added 2026-11-01): 7 steps. Three pubspecs, up to three `build.yaml` files, and `noProviderRetry`. Hand-written source changes in `lib/` and `test/` are expected in the tens of files, not hundreds; R7 lists them. Every generated `.g.dart` and `.freezed.dart` file (about 100) is regenerated.
