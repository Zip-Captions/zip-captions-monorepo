# Unit 14 Tier A, mobile - Code Summary

## Added

- `packages/zip_captions/patrol_test/`: 11 tests (NAV-1, PERM-1 to 3, CAP-1 to 6, SET-1 and 2) and their support code.
- Android test runner: Patrol, AndroidX Test Orchestrator 1.6.1, `clearPackageData`, `MainActivityTest.java`.
- `patrol` as a dev dependency (now 5.0.0-dev.2); the lockfile gained exactly the five recorded packages.
- `.github/workflows/mobile-tests.yml`, `.github/workflows/release-check.yml`, `tool/check_release_has_no_patrol.sh`.
- The generated macOS plugin registrant for Zip Captions now lists `patrol`. That app does not ship on macOS.

No code under `lib/` changed.

## Run locally

API 34 emulator in English, then from `packages/zip_captions`:

```
dart pub global activate patrol_cli 5.0.0-dev.2
PATROL_ANALYTICS_ENABLED=false patrol test --device <emulator-id>
```

Always pass `--device`, so an attached phone is never used.

## Results (2026-12-07, local emulator)

11 of 11 passed in three consecutive runs, about 3.5 minutes each. The release check rejects the debug build.

## Harness lessons

- Clearing app data does not reset the Settings app: a test that opens it must back out of it.
- The app restarts a failed engine once; only a second error stops the session.

## iOS (Group D, in progress)

`RunnerUITests` target and Podfile entry added. `--full-isolation` hangs on iOS 26, so `tool/run_ios_app_tests.sh` runs each fresh-permission test alone (owner chose option A, 2026-12-07). All 11 iOS tests passed locally in about 6 minutes. The Simulator's "Open settings" lands on Settings' first page; the app's own page needs a real device.

## iOS release check (obligation 1): passes on Patrol 5.0.0-dev.2

With `patrol` 4.12.0 the iOS release build contained Patrol (flutter/flutter#163874 puts dev dependencies into iOS release builds). Patrol 5.0.0-dev.2 (leancodepl/patrol#3475) leaves only an empty `PatrolPlugin`, which the plugin registrant needs. Checked 2026-12-08 on a release build made after a test run: no other Patrol symbols, no Patrol bundle, no `GCDAsyncSocket`, no XCTest link. An incremental build can keep an old `patrol_PatrolImpl.bundle` from 4.x.

Upgrade changes: `skip:` uses `patrolTargetPlatform`; `RunnerUITests.m` includes the generated tests; generated files ignored. All 11 tests pass on the iOS Simulator and on the local Android emulator. The Android release check on 5.0 is left to CI.

## CI (PR #74)

First emulator run: Maven Central 429 before testing. Rerun: tests ran, but `grantPermissionWhenInUse` found no dialog button (404). Not yet diagnosed.
