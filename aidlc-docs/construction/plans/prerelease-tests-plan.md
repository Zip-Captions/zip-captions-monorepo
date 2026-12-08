# Pre-release test validation (#76) — Plan

A standalone tooling change, not a unit: it adds no product behaviour and follows the decisions already recorded in #76, `docs/RELEASING.md` and `construction/automated-test-suite/patrol-security-10.md`. Branch `feature/prerelease-tests`, PR to `develop`.

**Purpose (owner, 2026-12-08):** a local replacement for the hosted CI runners, which GitHub often fails to provide (Mac) or which fail intermittently (Android emulator). It is **not** a release script: it never builds, signs or uploads anything. Releases stay the manual steps in `docs/RELEASING.md`.

## What gets built

`tool/prerelease_tests.sh android|ios`, run by the maintainer on the release Mac, from any directory.

1. **Preconditions** (refuse to start):
   - modified tracked files other than `opencode.json`;
   - `flutter --version` differs from `FLUTTER_VERSION` in `.github/workflows/ci.yml`;
   - `patrol` is missing or not the version CI pins (`PATROL_CLI_VERSION` in `.github/workflows/mobile-tests.yml`).
2. **Gates**: `melos run analyze`, then `melos run test --no-select`.
3. **App tests on a device the script starts itself**, always passed by id, so an attached phone is never used:
   - Android: AVD `ZipCaptions_CI_API_34` (API 34, the CI profile), started headless on a fixed port, with the same popup settings as `tool/ci_android_app_tests.sh`, then shut down;
   - iOS: a dedicated Simulator named `ZipCaptions Release`, created if missing and erased before each run, then `tool/run_ios_app_tests.sh <udid>`.
4. **Stops at the first failure.** No retry and no skip option.
5. **Prints** the branch, commit, Flutter version and results, for the `release-log.md` Gates column.

## Release check on the app bundle (decided 2026-12-08: read the bundle)

- `tool/check_release_has_no_patrol.sh` accepts an `.aab` as well as an `.apk`: it extracts `base/dex/*.dex` and lists classes with the SDK's `dexdump`. A feasibility check on the build 1 bundle found 2,164 classes, the app's own package and no test-only package.
- `.github/workflows/release-check.yml` builds and checks a bundle, so CI checks the same kind of file the store receives.
- `docs/RELEASING.md`: a step after the maintainer's own `flutter build appbundle` runs the check on that bundle with its mapping file. The iOS runbook gets the three `Runner.app` checks from `mobile-code-summary.md` after `flutter build ipa`.

## RELEASING.md

Both runbooks replace the "Gates" step with `tool/prerelease_tests.sh <platform>`. Toolchain and commit-state checks stay listed, and the script repeats them. Build, upload and the log row stay manual.

## Constraints

- The script never touches `ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES` or any signing input.
- No transcript or caption text in output beyond what the tests already print. `PATROL_ANALYTICS_ENABLED=false`.

## Not covered

Real speech recognition on a phone, and Zip Broadcast, which has no release steps yet.
