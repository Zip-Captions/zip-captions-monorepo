# Patrol Dependency Record (SECURITY-10)

**Unit**: Unit 14, Automated Test Suite: **Tier A** (approved 2026-12-06)
**Dependencies**: `patrol` (a dev dependency of `zip_captions`) and `patrol_cli` (a host tool, not a package dependency)
**Status**: **APPROVED 2026-12-06 by James Petersen** ("approved"). Code Generation may add `patrol` and install `patrol_cli` as recorded here, subject to the §5 obligations.
**Precedent**: `construction/external-display/functional-design/screen-retriever-security-10.md` (Unit 8).

All facts below were checked on 2026-12-06:
- pub.dev package metadata, publisher pages and the released archives (`LICENSE`, `android/build.gradle`, `darwin/`, `lib/src/analytics/analytics.dart`, `README.md`);
- the indexed Patrol documentation (docs-mcp `patrol`);
- a `flutter pub add 'dev:patrol:^4.12.0' --dry-run` in `packages/zip_captions` against the current workspace lock.

---

## 1. Why a new dependency is needed

Tier A's mobile suite must drive Zip Captions through its real flows on the Android emulator and the iOS Simulator. **That includes the operating system's own permission dialogs**: microphone, speech recognition on iOS, the "blocked" path and Open settings. Flutter's own `integration_test` sees only the Flutter widget tree. It cannot tap a native system dialog, so the permission flows (Unit 10 AC-2, G2/G3) would be untestable, or testable only by pre-granting with `adb`/`simctl`. The project forbids that shortcut: the "app flows only" rule, restated in Unit 14's definition.

Patrol adds `$.platform.mobile` (native dialogs, the Home button, Settings) on top of `integration_test`. The same tests then run unchanged on a physical device for Tier B, if Tier B is approved later.

**Not covered by this record:**
- **Zip Broadcast's desktop Tier A** uses Flutter's SDK `integration_test`. That is an SDK package, not a pub.dev dependency, and needs no record.
- **The audio-playback package** that Tier B would need. Tier B is not approved, and that package gets its own record if it is.

---

## 2. Version decision

| Fact | Value | Source |
|---|---|---|
| `patrol` latest | **4.12.0** (2026-11-24), not retracted | pub.dev |
| `patrol_cli` latest | **4.10.0** (2026-11-24), not retracted | pub.dev |
| Compatibility | `patrol_cli` 4.7.0+ works with `patrol` 4.9.0+; minimum Flutter 3.32.0 | Patrol compatibility table |
| Environment | `patrol`: Dart >=3.8.0, Flutter >=3.32.0. `patrol_cli`: Dart >=3.8.0 | pub.dev pubspecs |
| Ours | Flutter 3.47.9 | `flutter --version` |

**Decisions:**
- **`patrol: ^4.12.0`** in `packages/zip_captions/pubspec.yaml`, under **`dev_dependencies` only**. The committed `pubspec.lock` pins the exact resolution, which is SECURITY-10 pinning.
- **`patrol_cli` is pinned to the exact version `4.10.0`** wherever it is installed: `dart pub global activate patrol_cli 4.10.0`, in CI and in the local runbook. It is **not** a pubspec dependency, so the lockfile does not pin it; the exact version in the workflow and the runbook does. This follows Patrol's own CI advice ("install a specific version on CI systems").
- Patrol ships often: 169 `patrol` releases and 167 `patrol_cli` releases. Upgrades are deliberate: one PR, the compatibility table re-checked, and this record's version line updated.

---

## 3. Supply-chain assessment

| Question | Finding |
|---|---|
| Maintainer and provenance | Both packages are published by the **verified publisher `leancode.co`** (LeanCode). Source: the public repository `leancodepl/patrol`. `patrol_finders` and `patrol_log` come from the same publisher and repository. |
| Licence | **Apache-2.0** for both `patrol` and `patrol_cli` (the `LICENSE` file in each released archive). |
| Lockfile change (dry run) | Exactly **five packages are added**, and no existing entry changes version: `patrol` 4.12.0, `patrol_finders` 3.7.1, `patrol_log` 0.10.2 (all `leancode.co`), `equatable` 3.0.0 (`fluttercommunity.dev`, depends only on `meta` and `collection`), `dispose_scope` 2.1.0 (`odrowaz.dev`, an individual publisher, last released 2023-06-20, depends only on `meta`). `patrol`'s other Dart dependencies (`shelf`, `http`, `http_multi_server`, `vm_service`, `test_api`, `boolean_selector`, `json_annotation`, `web`, `meta`) are already in the lock. |
| Native code, Android | Patrol installs an instrumentation runner (`pl.leancode.patrol.PatrolJUnitRunner`) and an **on-device HTTP server**, through which the Dart test drives the native automator. Its Gradle dependencies are `junit` 4.13.2, `androidx.test` runner, Espresso, UI Automator, **http4k, Ktor (server and client), gson 2.10.1, and `com.squareup.okhttp:okhttp:2.7.5`**. okhttp 2.7.5 is a **2016 release**; Patrol pins it on purpose (its comment cites square/okhttp#8031). Patrol's own Gradle file says: *"TODO: These dependencies should not be added to release builds"* (flutter/flutter#56591). |
| Native code, iOS | A `RunnerUITests` XCTest target in our `ios/` project, plus Patrol's Swift package (`darwin/patrol/Package.swift`, including a vendored C HTTP parser). The automation server runs in the UI-test runner process. |
| Permissions | No new runtime permissions. The Android test APK uses the instrumentation and UiAutomation APIs. iOS uses XCTest's UI-testing entitlements on the test runner only. |
| Telemetry and data flow | **`patrol_cli` sends Google Analytics events by default**: the command name and a per-machine random client ID, posted to Google's measurement endpoint (`lib/src/analytics/analytics.dart`). **It is off when `PATROL_ANALYTICS_ENABLED=false` is set** (README, "Disabling analytics"; the environment variable overrides the stored setting). `patrol_cli` also checks pub.dev for newer versions (`pub_updater`). The `patrol` package itself sends nothing off the device: its server serves only the test driver. |
| Where it runs | `patrol_cli` runs on the developer's Mac and on CI runners only. `patrol` runs only inside test builds (the instrumentation APK, the `RunnerUITests` runner). **Whether it is also linked into release builds is the main open question; see obligation 1.** |

### Residual risk and why it is accepted

- **Test-only code in a release build** (the on-device HTTP server and an old okhttp) would be a real exposure: a listening server inside an app that handles live speech. Obligation 1 rules it out by inspecting the built release artifacts. Assuming it away is not enough. If the check fails, the fix (excluding the plugin from release builds) is a **blocking finding** before Unit 14 merges.
- **A compromised `leancode.co` release** could ship a malicious Patrol. This is bounded by:
  - the committed lockfile and the exact `patrol_cli` pin (no silent upgrade);
  - dev-dependency-only scope;
  - obligation 1 (nothing of it in what users install);
  - CI runners that hold no signing keys or store credentials (Unit 11's rule: no AI session or CI job reads the upload key).
- **`dispose_scope` comes from an individual publisher, last released in 2023.** It is small and depends only on `meta`. Accepted as a transitive dependency of a dev tool; it never runs in the app.

---

## 4. Alternatives considered and rejected

| Alternative | Why rejected |
|---|---|
| `integration_test` only | Cannot interact with native permission dialogs or Settings. The permission flows would need `adb pm grant`/`simctl` pre-granting, which the project's "app flows only" rule forbids and which would hide the G2/G3 class of regressions Unit 10 fixed. |
| Maestro | YAML flows outside Dart. The tests could not reuse the app's provider-override seams and fakes (`sttEngineFactoryProvider`, the fake engine) that Tier A's determinism principle relies on. It is also a separate JVM-based runtime on CI. |
| Appium / native XCUITest and Espresso suites | Two native test codebases (Swift and Kotlin) for one Dart app, with no access to Flutter's widget tree or our fakes. More supply chain and more code to maintain. |
| Writing our own native-dialog bridge | Reimplements Patrol's server per platform with no maintainer behind it, which is strictly more surface for the same function. |

---

## 5. Confinement and verification obligations (binding on Code Generation and review)

1. **Release artifacts contain no Patrol code. This is checked, not assumed.** After the dependency is added, build both store artifacts the normal way and inspect them:
   - The Android release App Bundle/APK has no `pl.leancode.patrol`, `org.http4k`, `io.ktor` or `com.squareup.okhttp` classes, checked with `apkanalyzer dex packages` or a `dexdump` grep.
   - The iOS release `.app`/`.ipa` has no `patrol` framework or symbols, checked with `otool -L` and `nm`.

   The commands and their output are recorded in the unit's evidence. **If either check finds Patrol code, that is a blocking finding:** no merge until the plugin is excluded from release builds and the check passes.
2. **`patrol` appears only under `dev_dependencies` of `packages/zip_captions/pubspec.yaml`.** It must not appear in `zip_core` or `zip_broadcast`, nor in any `dependencies:` block. App code under `lib/` never imports `package:patrol`; only `patrol_test/` does.
3. **Lockfile fence:** the root `pubspec.lock` gains exactly the five packages in §3 (versions may move only by deliberate upgrade). Anything else that moves must be reported in the PR, not silently accepted (the Unit 8 rule).
4. **`patrol_cli` is pinned to the exact version `4.10.0`** in every CI workflow step and in the local runbook. Never use an unversioned `activate`.
5. **Analytics off:** set `PATROL_ANALYTICS_ENABLED=false` in every CI job that runs `patrol`, and in the local runbook's environment block. A CI log showing an analytics consent prompt or an analytics post is a review finding.
6. **Native changes are confined to test targets:**
   - Android: `testInstrumentationRunner`, the `androidTest` source set, and test-only Gradle configuration in `android/app/build.gradle(.kts)`.
   - iOS: the `RunnerUITests` target, plus the Podfile `inherit! :complete` (or the SwiftPM link) for that target only.

   The `Runner` target, the main `AndroidManifest.xml` and the release build types are unchanged. A diff touching them is a review finding.
7. **Generated files are not committed:** `test_bundle.dart`, `PatrolGeneratedTests*` and `.patrol.env` go in `.gitignore` (Patrol's setup guide).
8. **No transcript text in test output** (SECURITY-03, as Unit 14 already requires). Patrol's logs and reports are CI artifacts, so assertions use counts and states, never recognised words.
9. **CI integrity:** the workflow steps that install Patrol pin their actions by SHA. The Flutter and `patrol_cli` versions are explicit, never `latest`. No signing secret is exposed to these jobs.

## 6. SECURITY-10 compliance summary

| SECURITY-10 item | Status |
|---|---|
| Dependency pinning | Compliant: the lockfile pins `patrol` and its transitive packages; `patrol_cli` is pinned exactly to 4.10.0 (obligations 3 and 4) |
| Vulnerability scanning | Compliant, verified 2026-12-06. **Dependabot alerts are enabled** on the repository (`GET /repos/.../vulnerability-alerts` returned 204). The dependency graph tracks the pub packages (268 `pkg:pub/...` entries in the repository SBOM), so pub advisories, including Patrol's Dart packages, raise alerts. `dependabot.yml` configures only *version-update* PRs for `github-actions`, which is a separate feature. **Not covered:** Patrol's Android Gradle libraries (okhttp 2.7.5, http4k, Ktor) live inside a pub package and are invisible to the dependency graph. Obligation 1 handles that by proving none of them ships |
| No unused dependencies | Compliant: used by Tier A's mobile suite only (obligation 2) |
| Trusted sources only | Compliant: pub.dev, with verified publishers `leancode.co` and `fluttercommunity.dev`. `odrowaz.dev` (`dispose_scope`) is an individual publisher; risk accepted in §3 |
| SBOM | N/A to dev and test tooling: it is not shipped (obligation 1 proves it). Release SBOMs stay a Release CI/CD Backlog item |
| CI/CD integrity | Compliant once obligations 4, 5 and 9 are in the workflow |
