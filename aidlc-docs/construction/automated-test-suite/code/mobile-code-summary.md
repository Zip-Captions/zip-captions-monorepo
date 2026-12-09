# Unit 14 Tier A, mobile - Code Summary

## Added

- `packages/zip_captions/patrol_test/`: 13 tests (NAV-1, PERM-1 to 4, EXP-1, CAP-1 to 6, SET-1 and 2) and their support code. 11 run on each platform: PERM-2 and 3 are Android only, PERM-4 and EXP-1 iOS only.
- Android test runner: Patrol, AndroidX Test Orchestrator 1.6.1, `clearPackageData`, `MainActivityTest.java`.
- iOS: `RunnerUITests` target and Podfile entry, `tool/run_ios_app_tests.sh`.
- `patrol` 5.0.0-dev.2 as a dev dependency.
- `.github/workflows/mobile-tests.yml`, `.github/workflows/release-check.yml`, `tool/check_release_has_no_patrol.sh`, `tool/android_test_failures.py`.
- The generated macOS plugin registrant for Zip Captions now lists `patrol`. That app does not ship on macOS.

No code under `lib/` changed.

## Runbook

Once: `dart pub global activate patrol_cli 5.0.0-dev.2`, and `export PATROL_ANALYTICS_ENABLED=false`.

Android (API 34 emulator in English), from `packages/zip_captions`:

```
patrol test --device <emulator-id>
```

Always pass `--device`, so an attached phone is never used.

iOS (Simulator in English, already booted), from the repository root:

```
bash tool/run_ios_app_tests.sh <simulator-udid>
```

iOS tests run locally only (owner, 2026-12-08). Run them before merging a change to Zip Captions or its dependencies.

Before an iOS release: run `flutter clean`, then `flutter build ios --release`. The app must hold no Patrol code beyond the empty `PatrolPlugin`, no `patrol_*` bundle with content and no XCTest link:

```
app=build/ios/iphoneos/Runner.app
find $app -iname '*patrol*'
nm $app/Runner | grep -i patrol | grep -v PatrolPlugin
otool -L $app/Runner | grep -i xctest
```

All three print nothing.

## Results

- Android, local emulator: 11 of 11 (three runs on 4.12.0, one on 5.0.0-dev.2).
- iOS Simulator: 11 of 11, about 6 minutes.
- iOS release check (2026-12-08): passes on 5.0.0-dev.2. On 4.12.0 it failed, because Flutter puts dev dependencies into iOS release builds (flutter/flutter#163874); leancodepl/patrol#3475 fixes it.

## CI record

- On 4.12.0: system-dialog and Back steps failed on the hosted emulator (`Invalid response: 404`), 10 of 11. Cause not found.
- First run on 5.0.0-dev.2: 9 passed, CAP-6 and PERM-3 reported nothing and the job failed. Cause unknown.
- Second run: 11 of 11. `tool/android_test_failures.py` now names failures from Gradle's reports.
- Third run (15:15Z): failed. The log shows `ANR in com.google.android.gms.persistent`: the slow hosted emulator reports one of its own processes as not responding, and the popup covers the app.
- Fourth run (16:44Z): CAP-3 to CAP-6 failed with `MobileAutomatorClientException`, consistent with the same popup.
- Fifth run (17:22Z, merged as `30295aa`): 11 of 11, after both fixes below.
- Overall on 5.0.0-dev.2: 2 clean runs out of 5, and 1 out of 1 since the popup fix.

## CI fixes (merged with PR #74)

- **Emulator popups** (`a6cb5af`): `tool/ci_android_app_tests.sh` sets `hide_error_dialogs` and closes system dialogs before the tests run, so the emulator's own "not responding" popups cannot cover the app. On failure it prints the focused window and any ANR reports.
- **Stalling apt mirror** (`45e2c17`): the runner's Azure and EC2 Ubuntu mirrors sometimes stall for minutes without failing over (actions/runner-images#14594, #14823, #15494). `tool/ci_apt_install.sh` drops them in favour of `archive.ubuntu.com` and sets apt retries and a 20-second timeout. Used by the Linux jobs in `desktop-tests.yml` and `build-verify.yml`.

## Open

- **CI stability (decided 2026-12-08, James Petersen): the Android CI job is informational, and the local run is the gate.** Its record on Patrol 5.0 reached 2 clean runs out of 7. The failures were three different kinds, none from the code under test: the runner could not download the emulator package; the emulator went offline; and twice, two tests did not report at all (Total 11 instead of 13, no test failed) and Gradle failed the step. `develop` has no required checks, so nothing changes in GitHub. A change to Zip Captions or its dependencies is merged on a passing `tool/prerelease_tests.sh android` (and `ios` for iOS changes) on the branch head, with the summary line in the PR; the CI job keeps running for information. When a run fails, the "Gradle failure reason" section of its log now gives the cause.
- Tests that do not report on the hosted emulator: not investigated yet. Seen twice on Patrol 5.0.0-dev.2; revisit at the Patrol 5.0.0 release.
- Move to `patrol` 5.0.0 when it is released.
- "Open settings" reaching the app's own page needs a real iPhone; the Simulator lands on Settings' first page.

## Harness lessons

- Clearing app data does not reset the Settings app: a test that opens it must back out of it.
- The app restarts a failed engine once; only a second error stops the session.
- `--full-isolation` hangs on iOS 26, so the script runs each fresh-permission test alone.
