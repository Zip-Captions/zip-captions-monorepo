# Infrastructure Design: Unit 16, macOS Distribution (Zip Broadcast Alpha)

**Date**: 2026-12-13, revised the same day after the adversarial review (findings F1-F20; plan section "Revision of 2026-12-13"). **Model**: Opus (release guards, signing runbook, Apple setup).
**Inputs**:
- `plans/macos-distribution-infrastructure-design-plan.md`: facts R1-R14 and P1-P17, answers Q1-Q9 (Q3 B, all others A), and **Question 7 (revised), answered A**;
- `nfr-requirements/nfr-requirements.md`, including **Amendment 1** (the integration test's ad-hoc Debug build) and **Amendment 2** (team in Release only, the exported copy, the new app record, clean install).

Every platform step below cites a fact from the plan (P-numbers) and, through it, Apple's or Flutter's documentation (NFR-U16-P-01). A step that no documentation covers is marked **observed**: it is done once at the trial export (section 9) and what happened is recorded, not assumed.

## 1. Summary

The Zip Broadcast alpha has no build server. James Petersen's Mac builds, archives, exports, checks, validates and uploads each release by hand, following `release-setup-checklist.md`, and TestFlight delivers it to an internal group. The repository gets six kinds of change in Code Generation:
1. **Project settings**: bundle IDs, the team (Release only, set by the owner in Xcode), Release entitlements, `Info.plist` keys.
2. **One policy file** shared by both guards.
3. **Two guards**: GUARD-01 for the source and GUARD-02 for the exported app.
4. **Their tests**.
5. **A `macos` mode** of `tool/prerelease_tests.sh`.
6. **CI and ignore changes**: `build-verify.yml`, and root `.gitignore` patterns.

Nothing in CI signs, and no gate depends on CI (P-08).

## 2. Decisions

| Q | Decision |
|---|---|
| Q1 A | Guards are bash (`set -euo pipefail`) and read plists with `plutil`; no new tool. Deviations from the Q1 A wording are listed in the plan ("Deviations") and approved with this stage. |
| Q2 A | Plain bash test runner with fixtures; no `bats` |
| Q3 B | AI sessions may run the integration test's ad-hoc Debug build (Amendment 1), after `--debug-only` passes; James Petersen runs the release gate by hand |
| Q4 A | `tool/prerelease_tests.sh macos` |
| Q5 A | `DEVELOPMENT_TEAM` and a non-ad-hoc identity for the Runner **Release** configuration only, set by James Petersen in Xcode's Build Settings tab; Debug and Profile unchanged (Amendment 2) |
| Q6 A | `build-verify.yml` builds macOS with `--debug`; `desktop-tests.yml` unchanged |
| Q7 (revised) A | Custom Export, GUARD-02 on the export, Validate, Custom Upload from the same archive with the same options; Transporter not adopted. Export artefacts ignored by git (first answer, stands). |
| Q8 A | New App Store Connect app record "Zip Broadcast", platform macOS (Amendment 2) |
| Q9 A | SIGN-06 confirmed for the Mac App Store, by inference for TestFlight; Validate App is the check; Hardened Runtime not enabled |

## 3. Component mapping

| Logical component | Infrastructure | Source |
|---|---|---|
| Build Mac | James Petersen's Mac: Flutter 3.47.9, Xcode 26 or later (26.0.1 today), signed in to the team in Xcode (done in Unit 11) | R11, P13; Unit 11 checklist 1D |
| App ID | Explicit App ID `app.zipcaptions.broadcast`, no extra capabilities | P2; SIGN-01 |
| App record | New App Store Connect app "Zip Broadcast", platform macOS, bundle ID `app.zipcaptions.broadcast` | P1; Q8 A; Amendment 2 |
| Signing assets | Xcode automatic signing; "When you upload or export your build, Xcode creates the necessary signing assets" in the owner's account and keychain. The exported app must carry an Apple Distribution signature. | P7, P15; P-03; Amendment 2 |
| Distribution | TestFlight, "TestFlight internal testing only" option, one internal group | P5, P14; P-04 |
| Release record | `internal-alpha-distribution/infrastructure-design/release-log.md`, retitled for both apps, with an App column (5.10) | SIGN-03 |
| Source guard | `tool/check_macos_release_source.sh` (GUARD-01) | Q1 A |
| Exported-app guard | `tool/check_macos_signed_app.sh` (GUARD-02) | Q1 A; Amendment 2 |
| Policy file | `tool/macos_release_policy.sh`, sourced by both guards | this design (one source of truth) |
| Guard tests | `tool/test/check_macos_release_test.sh`, fixtures in `tool/test/fixtures/macos_release/` | Q2 A |
| Local gate | `tool/prerelease_tests.sh macos` | Q4 A; P-08; Amendment 1 |
| CI (advisory) | `build-verify.yml` `build-macos` (Debug build, guard tests, GUARD-01); `desktop-tests.yml` unchanged | Q6 A; SIGN-04 |

## 4. Category review

| Category | Design |
|---|---|
| Deployment environment | One environment, the TestFlight internal group. Nothing deployed from GitHub. |
| Compute | The build Mac for every release step. Hosted `macos-26` for advisory CI: Debug, ad hoc, no team. |
| Storage | The archive (Xcode's archive store) and the export (`packages/zip_broadcast/build/macos-export/<N>/`) stay on the build Mac (P-02). Both are outside version control (5.8). |
| Networking | Outbound HTTPS from Xcode to Apple only. The app's browser source stays on loopback (SECURITY-07). |
| Monitoring | TestFlight build status (P4), App Store Connect emails, Dependabot alerts, the release log. No runtime telemetry (AGENTS.md). |
| Secrets | Identities and profiles exist only in the owner's keychain and Xcode. None is in the repository, a workflow, a log or an AI session. The team ID is a public identifier (P-03). |
| Scaling | N/A (at most 100 internal testers, P3). |

## 5. Repository changes (for Code Generation)

### 5.1 Project settings, in this order (SIGN-01 before Apple registration)
1. **Bundle IDs** (SIGN-01): `PRODUCT_BUNDLE_IDENTIFIER = app.zipcaptions.broadcast` in `macos/Runner/Configs/AppInfo.xcconfig`; `app.zipcaptions.broadcast.RunnerTests` in the three RunnerTests configurations of `project.pbxproj`. Written in Code Generation; no signing involved.
2. **Release entitlements** (ENT-01): add `com.apple.security.network.server` to `Release.entitlements`, so it holds exactly the four allowed keys, each `true`. Add nothing else unless an ENT-03 evidence row is approved.
3. **`Info.plist`** (PLIST-01): `LSApplicationCategoryType = public.app-category.productivity`. PLIST-02 and PLIST-03 keys only per their rules.
4. **Apple setup** by James Petersen, checklist Part 1, steps 1 to 3: register the App ID, create the record, check the Xcode account.
5. **Team and identity, Release only** (SIGN-02, Q5 A, Amendment 2; checklist Part 1 step 4). James Petersen opens the Runner target's **Build Settings** tab, shows setting names (Editor > Show Setting Names, P16), opens the disclosure triangle of `DEVELOPMENT_TEAM` and sets the team on the **Release** row only, then does the same for `CODE_SIGN_IDENTITY`, choosing from Xcode's menu an identity that is not "Sign to Run Locally" or `-`. `CODE_SIGN_STYLE` stays `Automatic`. Source: P16 (per-configuration values through the disclosure triangle). Apple's guide documents only the Team pop-up in Signing & Capabilities, which has no per-configuration choice (P15), so it is not used.
   - Code Generation reads the `project.pbxproj` diff and does not edit those lines. Expected: two lines in the Runner target's Release build settings.
   - Any line outside the Runner target's Release build settings (for example a `TargetAttributes` entry, or a project-level change) is reported to the owner, who decides whether to keep or revert it before commit. GUARD-01 S13 and S14 fail if it reaches Debug or Profile.
   - **Observed** at the trial export (section 9): the exact lines Xcode wrote, and whether Archive and Export work with them.
6. **Deployment target** (PLIST-04): re-measured first in Code Generation; the project's three configurations and the `Podfile` move together.

`ENABLE_HARDENED_RUNTIME` is not set (Q9 A). No `PROVISIONING_PROFILE_SPECIFIER` value is pinned (SIGN-02).

### 5.2 Policy file (`tool/macos_release_policy.sh`)
A sourced file of plain variables, with no logic:
- the app and test bundle IDs;
- the committed team ID (public, P-03), used for comparisons only and never printed by a guard;
- the four source entitlement keys (ENT-01);
- the two profile keys `com.apple.application-identifier` and `com.apple.developer.team-identifier` (ENT-02, P7);
- the forbidden keys (`com.apple.security.cs.allow-jit`, `com.apple.security.get-task-allow`, `get-task-allow`) and the forbidden substring `temporary-exception`;
- the signing settings that may not appear in any xcconfig: `DEVELOPMENT_TEAM`, `CODE_SIGN_IDENTITY`, `CODE_SIGN_STYLE`, `CODE_SIGN_ENTITLEMENTS`, `PROVISIONING_PROFILE_SPECIFIER`, `PROVISIONING_PROFILE`, `OTHER_CODE_SIGN_FLAGS`, `CODE_SIGN_INJECT_BASE_ENTITLEMENTS`, `ENABLE_HARDENED_RUNTIME`;
- the allowed `#include` lines of the committed xcconfig files (R13);
- the category value;
- `EXPORT_KEY_STATE`: `absent` or `false`, nothing else (PLIST-02, EXP-05). `absent` covers both "not yet determined" and "not exempt, the owner decides in App Store Connect". Any other value needs an NFR amendment.

Adding a key under ENT-03 or ENT-04 changes this file and cites the evidence row in the commit.

### 5.3 GUARD-01: `tool/check_macos_release_source.sh [--debug-only]`
- **Input**: none, or `--debug-only` (only S13 and S14; used before any integration-test run, Amendment 1). It reads `packages/zip_broadcast/macos/` from the repository root.
- **Reads** only committed files: the seven xcconfig files (R13; line match), `project.pbxproj` (`plutil -extract` by key path, R5), the shared scheme (line match), `Runner/Info.plist` and `Runner/Release.entitlements` (`plutil`), and `Podfile` (line match). If the generated `ephemeral/Flutter-Generated.xcconfig` or the Pods xcconfig files exist, S13 reads them too; their absence is normal and not a failure.
- **Effective setting**, by Apple's precedence (P16): (1) target-level build settings, (2) the target's xcconfig (`AppInfo.xcconfig`), (3) project-level build settings, (4) the project's xcconfig chain. S13 makes levels 2 and 4 empty for every signing setting, so for those the guard reads level 1, then level 3. The targets are found by name (`isa = PBXNativeTarget`), then each configuration through `buildConfigurationList`. For each signing setting, the plain key and the `[sdk=macosx*]` variant are read (the variant first); **any other conditional form of a signing key** (another `sdk`, an `arch` or a `config` condition) is a failure, so nothing is resolved by guesswork.
- **Seam**: the tests set `ZB_GUARD_MACOS_DIR` to a fixture tree. When it is set, the guard prints `GUARD-01 FIXTURE TREE IN USE` to stderr and its final line is `GUARD-01 passed (fixture tree)`.

| # | Check | Requirement |
|---|---|---|
| S1 | `AppInfo.xcconfig` sets `PRODUCT_BUNDLE_IDENTIFIER` to the app ID, once; no Runner target configuration overrides it | SIGN-01 |
| S2 | RunnerTests Debug, Release and Profile `PRODUCT_BUNDLE_IDENTIFIER` are the test ID | SIGN-01 |
| S3 | Runner Release effective `DEVELOPMENT_TEAM` equals the policy team ID | SIGN-02, REL-01 |
| S4 | Runner Release effective `CODE_SIGN_IDENTITY` is set, not empty and not `-` | REL-01 |
| S5 | Runner Release `CODE_SIGN_STYLE` is `Automatic`; `PROVISIONING_PROFILE_SPECIFIER` is empty or unset | SIGN-02 |
| S6 | Runner Release `CODE_SIGN_ENTITLEMENTS` is `Runner/Release.entitlements` | ENT-01 |
| S7 | `Release.entitlements` top-level keys are exactly the ENT-01 set, each boolean `true` | ENT-01 |
| S8 | No forbidden key or `temporary-exception` key in `Release.entitlements` | ENT-02, ENT-06 |
| S9 | The scheme's Archive action uses `Release` | ENT-06 (Profile and Debug use `DebugProfile.entitlements`, R2) |
| S10 | `Info.plist` `LSApplicationCategoryType` is the category | PLIST-01 |
| S11 | `ITSAppUsesNonExemptEncryption` matches `EXPORT_KEY_STATE` (absent, or boolean false) | PLIST-02 |
| S12 | `MACOSX_DEPLOYMENT_TARGET` is equal in the three project configurations, no Runner target configuration overrides it, the `Podfile` platform equals it, and `Info.plist` `LSMinimumSystemVersion` is exactly `$(MACOSX_DEPLOYMENT_TARGET)` | PLIST-04 |
| S13 | **xcconfig layers**: no policy signing setting appears in any xcconfig file read, in any form (plain or conditional); the committed files' `#include` lines are exactly the allowed set | REL-01; P16; Amendment 1 |
| S14 | **Debug and Profile stay team-free**: Runner Debug and Profile effective `DEVELOPMENT_TEAM` is unset or empty, and effective `CODE_SIGN_IDENTITY` is `-` | Amendment 1; Q5 A |

A pass prints exactly `GUARD-01 passed (14 checks)`, or with `--debug-only` exactly `GUARD-01 debug-only passed (2 checks)`.

### 5.4 GUARD-02: `tool/check_macos_signed_app.sh <path to .app> <build number>`
- **Run by** James Petersen on the build Mac, on the **exported** app (Custom Export, P14), after Export and **before** Validate App and the upload (Amendment 2).
- **Reads** only the given bundle: `codesign -d --entitlements - --xml`, `codesign -dvv`, `plutil` on `Contents/Info.plist`, `lipo -archs` and `vtool -show-build` on each Mach-O file under `Contents/` (a file counts as Mach-O when `lipo -archs` accepts it). It tests whether `Contents/embedded.provisionprofile` exists as a non-empty regular file, and never opens it.
- **Tools** are `/usr/bin/codesign`, `/usr/bin/plutil`, `xcrun lipo` and `xcrun vtool`. The tests replace `codesign`, `lipo` and `vtool` through `ZB_GUARD_CODESIGN`, `ZB_GUARD_LIPO` and `ZB_GUARD_VTOOL`. When any of them is set, the script prints `GUARD-02 TEST DOUBLES IN USE` to stderr and its final line is `GUARD-02 passed (test doubles)`.

| # | Check | Requirement |
|---|---|---|
| A1 | **Distribution signature**: `codesign -dvv` reports no ad-hoc signature; the first `Authority=` line begins `Apple Distribution:` (P7; R14 shows the leaf comes first); `TeamIdentifier=` equals the policy team ID (so `not set` fails). Compared without printing either. | REL-01; SIGN-02 (Amendment 2) |
| A2 | Entitlement keys are exactly ENT-01's four plus the two profile keys, and the four ENT-01 keys are boolean `true` | ENT-01, ENT-02 |
| A3 | No forbidden key or `temporary-exception` key | ENT-02, ENT-06 |
| A4 | `com.apple.application-identifier` is exactly the policy team ID, a dot and `app.zipcaptions.broadcast`; `com.apple.developer.team-identifier` is the policy team ID | ENT-02; P3, P4 ("Not Available for Testing") |
| A5 | `Contents/embedded.provisionprofile` exists and is a non-empty regular file | P6 (TestFlight always requires a profile) |
| A6 | `CFBundleIdentifier`, `CFBundleShortVersionString` (`0.1.0`) and `CFBundleVersion` (the argument) match | SIGN-01, SIGN-03 |
| A7 | `LSApplicationCategoryType` and the export key state match the policy file | PLIST-01, PLIST-02 |
| A8 | Every Mach-O file has both an `x86_64` and an `arm64` slice (`arm64e` does not count as `arm64`) | SIGN-05 |
| A9 | For every slice of every Mach-O file, the minimum macOS is read from `LC_BUILD_VERSION` (`minos`) or `LC_VERSION_MIN_MACOSX` (`version`); a slice with neither fails; each value, compared field by field as numbers, is at or below `LSMinimumSystemVersion` | PLIST-04 |

A pass prints exactly `GUARD-02 passed (9 checks)`. The runbook accepts only that line.

### 5.5 Failure behaviour (both guards; GUARD-03)
- They fail closed. A tool that exits non-zero, or returns nothing where output is required, is a failure that names the tool and the file, never a pass.
- Each tool's stderr goes to a file in a private temporary directory (`mktemp -d`, removed on exit) and is never echoed (F20).
- Every failure line has the form `GUARD-0n FAIL <file relative to the repository or the bundle>: <key or setting> <condition>`. The condition is a fixed phrase, such as "missing", "not allowed", "ad hoc or unset", "not a distribution signature", "differs from policy", "not universal", "no minimum version" or "above LSMinimumSystemVersion".
- **No value read from a file or a tool is ever printed**: no team ID, identity name, entitlement value, application identifier or version string.
- Each guard runs every check, lists every failure, and exits 1 if there was any. It exits 2 on a usage error. Only the exact pass lines in 5.3 and 5.4 mean a pass.

### 5.6 Tests (TEST-01; Q2 A): `tool/test/check_macos_release_test.sh`
- **GUARD-01**: a passing fixture tree (the files GUARD-01 reads, in the target state, with a fake team ID that the fixture's policy override names), and one failing tree per check S1-S14, each one change away from passing. S13 has extra cases: a signing key in `AppInfo.xcconfig`, a `[config=Release]` signing key in `Release.xcconfig`, and an extra `#include`. S14 has a team in Debug and a non-ad-hoc identity in Profile. One case for `--debug-only`.
- **GUARD-02**: a passing fake bundle (a real `Contents/Info.plist`, empty files where the binaries would be, an `embedded.provisionprofile` placeholder), with doubles for `codesign`, `lipo` and `vtool` that print fixture output in the formats of R14. Then one failing case per check A1-A9, plus: an Apple Development leaf authority, `TeamIdentifier=not set`, an `LC_VERSION_MIN_MACOSX` slice, a slice with no version command, `13.10` against `13.9`, and a framework with only `arm64`.
- **Each case** asserts the exit code, that the failure line names the expected key or setting, and that none of the fixture's sentinel values (a fake team ID, a fake identity name, a fake application identifier) appears in stdout or stderr.
- **Seam cases**: whenever an override variable is set, the stderr marker appears and the final line is the marked one, never the exact pass line.
- **Runs on** macOS only (it needs `plutil`). It is part of the local gate and the advisory CI job. PBT is N/A (NFR TEST-02).

### 5.7 Local gate: `tool/prerelease_tests.sh macos` (Q4 A; Amendment 1)
The `android` and `ios` modes are unchanged. The `macos` mode stops at the first failure:
1. refuses to start if any `ZB_GUARD_*` variable is set in its environment (F8);
2. checks that no tracked file is modified and that Flutter equals the `ci.yml` pin; skips the `patrol_cli` pin;
3. runs `melos run analyze` and `melos run test`;
4. runs `bash tool/test/check_macos_release_test.sh` (the tests set the seams only for their own child processes);
5. runs `bash tool/check_macos_release_source.sh --debug-only` and requires its exact pass line;
6. runs `flutter test integration_test/app_test.dart -d macos` in `packages/zip_broadcast`;
7. runs `bash tool/check_macos_release_source.sh` and requires exactly `GUARD-01 passed (14 checks)`.

It prints the Gates summary: branch, commit, Flutter version, counts, both guard lines and the time. It never runs `flutter build macos` or `flutter run`.

- **Who runs it**: an AI session may run it during development and before a PR (the summary goes in the PR description). James Petersen runs it by hand before every upload (the summary goes in the release-log row).
- Until 5.1 step 5 is done, step 7 fails (no team yet). Sessions then run steps 1 to 6 by hand, in that order, with `--debug-only` always before the integration test. An AI session that runs the integration test outside the gate also runs `--debug-only` first (Amendment 1, "Enforced by").

### 5.8 Ignore rules (Q7 first answer, "gitignore artifacts from the process")
`packages/zip_broadcast/build/` is already ignored (package `/build/`, root `build/`), so the runbook's export folder is covered. The root `.gitignore` already has `*.p12`, `*.app` and `*.ipa` (R14). It gains, as a second barrier for an export saved elsewhere in the working tree:
- `*.pkg`, `*.xcarchive`;
- `*.provisionprofile`, `*.mobileprovision`, `*.cer`;
- `ExportOptions.plist`, `DistributionSummary.plist`, `Packaging.log`.

No tracked file matches these (checked 2026-12-13). A folder outside the repository cannot be covered, so the runbook fixes the export path. The exact file names Xcode writes in an export are **observed** at the trial export; any not covered are added then.

### 5.9 CI (Q6 A; SIGN-04)
- **`build-verify.yml` `build-macos`**: the build step becomes `flutter build macos --debug`, and the job name says "debug".
  - Two steps follow it, for information: `bash tool/test/check_macos_release_test.sh` and `bash tool/check_macos_release_source.sh`.
  - The workflow's `paths` gains `tool/check_macos_*.sh`, `tool/macos_release_policy.sh` and `tool/test/**`.
  - No secrets, no team, no identity; `permissions: contents: read` is added to match `desktop-tests.yml`.
- **`desktop-tests.yml`**: unchanged. Its macOS job builds Debug, which stays team-free (S14).
- Both are advisory (P-08). A red CI run does not block when the local gate passed and is recorded. The Unit 14 Backlog item on making the desktop suite a required check is still left for James Petersen.

### 5.10 Release log
`internal-alpha-distribution/infrastructure-design/release-log.md`:
- **Title**: "Release Log: internal alpha (Zip Captions and Zip Broadcast)".
- **Header**: "One row per store upload. Build numbers are one sequence per app (Zip Captions continues at 4; Zip Broadcast starts at 1). Record no tester identities, no transcript text and no secret." It names both runbooks.
- **Columns**: an **App** column after Date. The two existing rows get "Zip Captions" in it and are otherwise unchanged. Zip Broadcast rows also record the build number App Store Connect shows and the GUARD-02 line.

`docs/RELEASING.md` changes only at Documentation Refinement, with per-change approval.

## 6. Security design

| Threat | Control |
|---|---|
| Signing material reaches the repository, CI, a log or an AI session | Automatic signing keeps identities and profiles in the owner's keychain and Xcode (P-03). GUARD-02 tests that the profile file exists and never opens it. The guards never print a value and swallow tool stderr (5.5). Ignore patterns cover export artefacts (5.8). No secret in any workflow (5.9). |
| A debug or JIT entitlement ships | GUARD-01 S7, S8, S9 on the source; GUARD-02 A2, A3 on the exported app, before anything is validated or uploaded (P14; Amendment 2) |
| An upload happens before the guard can stop it (F1) | The export is made with Custom > App Store Connect > Export, which uploads nothing (P14). Upload is a separate, later Distribute action, reached only after the exact GUARD-02 pass line. |
| The release is ad hoc, development-signed or has no application identifier | GUARD-01 S3, S4; GUARD-02 A1 (Apple Distribution leaf, team), A4, A5 |
| A team or identity hides in an xcconfig layer, or reaches Debug (F3) | GUARD-01 S13 (no signing key in any xcconfig, fixed includes, no unknown conditionals) and S14 (Debug and Profile team-free), resolved by Apple's precedence (P16) |
| A framework needs a newer macOS than declared, or lacks the Intel slice | GUARD-02 A9 on every slice, both load commands; A8 on every Mach-O file |
| Xcode changes the build number (F2) | "Manage version and build number" off at Export and Upload (P14, P15); A6 checks the export; the build number App Store Connect shows is compared with N |
| A build reaches people outside the internal group | "TestFlight internal testing only" (P14) and internal-only groups (P5, P-04). Nothing signed leaves the build Mac except through the upload (P-02). |
| A guard is bypassed by its test seams (F8) | Seam use changes the final line and prints a stderr marker; the gate refuses any `ZB_GUARD_*` variable; the runbook and the gate accept only the exact pass lines |
| The uploaded build differs from the one checked | Export and Upload come from the same archive with the same options (Q7 revised, A). The gap (a second signing) is accepted and recorded; App Store Connect processing (P4) and the build number check follow it. |
| An AI session goes beyond Amendment 1 | `--debug-only` before every integration-test run (5.7). Archive, Export, Validate and Upload appear only in the owner's runbook. |
| A vulnerable dependency or toolchain ships | The runbook's advisory and pin checks (SUP-01); the lock files at the logged commit are the bill of materials |

Separation of duties (SECURITY-13): the script, settings and CI changes go through the Unit 16 PR to `develop`, with an OpenHands review. The release itself is a one-person act recorded in the release log, under Unit 11's one-maintainer exception.

## 7. ENT-02 and SIGN-06, as recorded

- **ENT-02.** The exported app's allowed keys are:
  - `com.apple.security.app-sandbox`, `com.apple.security.network.client`, `com.apple.security.network.server`, `com.apple.security.device.audio-input`, each `true`;
  - `com.apple.application-identifier` and `com.apple.developer.team-identifier` (Apple's macOS sample in "Creating distribution-signed code for the Mac", P7).

  Apple's sample is a development-signed app, so the distribution-signed key set is **observed** at the trial export (section 9) before the PR merges. If it differs, Code Generation stops: a missing or extra key is handled under ENT-03, not by widening the guard silently.
- **SIGN-06.** Apple: "you aren't required to notarize software that you distribute through the Mac App Store"; App Store distribution requires App Sandbox, and notarisation requires the Hardened Runtime (P8, P15). TestFlight is not named, so for TestFlight this is an **inference** from the shared App Store Connect upload path (Q9 A). If Validate App or App Store Connect asks for the Hardened Runtime or notarisation, the runbook stops and asks the owner.

## 8. Security Baseline compliance (this stage)

| Rule | Result |
|---|---|
| SECURITY-01, 02, 04, 05, 07, 08, 14 | N/A for this stage's infrastructure: no data store, intermediary, endpoint or runtime service is added. The browser source items (04, 05, 08) are NFR BSRC-01 to 03, implemented in Code Generation. |
| SECURITY-03 | Compliant: the guards and gate print no secret or value, and swallow tool stderr (5.5). |
| SECURITY-06 | Compliant: entitlement allow-lists on source and exported app; the CI job is `contents: read` with no secrets; no API key. |
| SECURITY-09 | Compliant: no debug entitlement, ad-hoc or development signature in what is uploaded (S3-S9, S13, A1-A4); no Hardened Runtime change untested. |
| SECURITY-10 | Compliant: no new dependency or tool (`plutil`, `codesign`, `lipo`, `vtool` and `pkgutil` ship with macOS and Xcode); Transporter not adopted. Flutter pin and advisory checks in the runbook. |
| SECURITY-11 | Compliant: misuse cases in section 6, including an upload before the guard, an xcconfig-layer bypass, a seam bypass and an AI session going beyond Amendment 1. |
| SECURITY-12 | Compliant: no credential in the repository or CI; signing material only in the owner's keychain. |
| SECURITY-13 | Compliant with the one-maintainer exception (section 6). |
| SECURITY-15 | Compliant: both guards and the gate fail closed (5.5, 5.7); the release path puts GUARD-02 before any action that sends the app to Apple (P14). |

**No blocking findings in this revision.** The review's blocking finding F1 is resolved by the Custom Export path (P14): GUARD-02 runs before anything is sent to Apple.

## 9. Trial export and open items (Code Generation)

**Trial export** (James Petersen, after 5.1 step 5 and before the Unit 16 PR merges; uploads nothing): runbook Part 2 steps 6 to 10 with N = 1. A build number may be reused until an upload succeeds (P11), so N = 1 stays free. It records, as facts in the Code Generation record:
- whether `flutter build macos` (Release) succeeds with Release-only automatic signing, and any prompt or error (F7);
- the `project.pbxproj` lines Xcode wrote in 5.1 step 5, and any outside the Runner Release build settings (F6);
- the export's shape: an `.app` or an installer package, the file names Xcode writes, and whether `pkgutil --expand-full` is needed (F15);
- the GUARD-02 output on the export. Its failure lines name any missing or extra entitlement key, the signature kind and the profile file without values (F10). Any failure stops Code Generation for a decision.

**Open items**:
- REL-03's signed-build audit: how James Petersen produces and launches a release build that runs on the build Mac. Whether the trial's Release build launches is observed there; Apple's documentation is cited at that step (P-01).
- The EXP audit and determination (EXP-01 to 05) come before the first upload (runbook precondition).
