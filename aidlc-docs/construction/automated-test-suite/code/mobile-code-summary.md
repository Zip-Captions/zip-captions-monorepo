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

## Open

- CI stability: one clean run out of two. If it keeps failing at random, make the job non-required and use a local run as the merge gate.
- Move to `patrol` 5.0.0 when it is released.
- "Open settings" reaching the app's own page needs a real iPhone; the Simulator lands on Settings' first page.

## Harness lessons

- Clearing app data does not reset the Settings app: a test that opens it must back out of it.
- The app restarts a failed engine once; only a second error stops the session.
- `--full-isolation` hangs on iOS 26, so the script runs each fresh-permission test alone.
