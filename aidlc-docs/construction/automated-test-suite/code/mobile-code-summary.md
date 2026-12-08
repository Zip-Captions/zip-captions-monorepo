# Unit 14 Tier A, mobile - Code Summary

## Added

- `packages/zip_captions/patrol_test/`: 11 tests (NAV-1, PERM-1 to 3, CAP-1 to 6, SET-1 and 2) and their support code.
- Android test runner: Patrol, AndroidX Test Orchestrator 1.6.1, `clearPackageData`, `MainActivityTest.java`.
- `patrol` 4.12.0 as a dev dependency; the lockfile gained exactly the five recorded packages.
- `.github/workflows/mobile-tests.yml`, `.github/workflows/release-check.yml`, `tool/check_release_has_no_patrol.sh`.
- The generated macOS plugin registrant for Zip Captions now lists `patrol`. That app does not ship on macOS.

No code under `lib/` changed.

## Run locally

API 34 emulator in English, then from `packages/zip_captions`:

```
dart pub global activate patrol_cli 4.10.0
PATROL_ANALYTICS_ENABLED=false patrol test --device <emulator-id>
```

Always pass `--device`, so an attached phone is never used.

## Results (2026-12-07, local emulator)

11 of 11 passed in three consecutive runs, about 3.5 minutes each. The release check rejects the debug build.

## Harness lessons

- Clearing app data does not reset the Settings app: a test that opens it must back out of it.
- The app restarts a failed engine once; only a second error stops the session.

## Not yet proven

CI on Linux, the release check against a release build, and all of iOS (Group D).
