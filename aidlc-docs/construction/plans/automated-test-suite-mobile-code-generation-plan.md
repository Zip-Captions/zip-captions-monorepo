# Unit 14 Tier A - Code Generation Plan (Part 2: mobile)

**Inputs**: the `mobile-*` functional design, NFR requirements and NFR design; `patrol-security-10.md` section 5.
**Branch**: `feature/mobile-app-tests`. **PR target**: `develop`.
**Stories**: none new. No production code under `lib/` changes; if a flow cannot be reached, stop and ask.

## Group A: Android harness

- [x] A1. Add `patrol: ^4.12.0` to `zip_captions` dev dependencies; confirm the lockfile gains exactly the five recorded packages
- [x] A2. Add the `patrol` section to its `pubspec.yaml`; ignore generated files in `.gitignore`
- [x] A3. Android test runner: Patrol runner, orchestrator (exact version), `clearPackageData`, `androidTest` host class
- [x] A4. Install `patrol_cli` 4.10.0 locally with analytics off
- [x] A5. Test world, scripted engine and fakes in `patrol_test/support/`
- [x] A6. One smoke test (NAV-1) green on a local API 34 emulator

## Group B: flows

- [x] B1. PERM-1 to PERM-3 (system dialogs and Settings)
- [x] B2. CAP-1 to CAP-6
- [x] B3. SET-1 and SET-2
- [x] B4. Full Android suite green locally, repeated to check for flakiness

## Group C: CI and release check

- [x] C1. `tool/check_release_has_no_patrol.sh`; prove it fails on a build that has Patrol (the test build) and passes on the release build (rejects the test build: done; release build: first proven in CI)
- [x] C2. `.github/workflows/mobile-tests.yml`: emulator job and release check job

## Group D: iOS (after Android is green in CI)

- [x] D1. `RunnerUITests` target and Podfile or SwiftPM link, for the test target only
- [x] D2. EXP-1, PERM-1, PERM-4 and the shared flows on a local Simulator (one at a time; `--full-isolation` hangs)
- [x] D3. Run the manual iOS release check and record it (failed on Patrol 4.12.0; passes on 5.0.0-dev.2)
- [x] D4. CI Simulator run not measured: the owner kept iOS tests local (2026-12-08)

## Group E: close

- [x] E1. `analyze` and unit tests for all packages
- [x] E2. `code/mobile-code-summary.md` and the local runbook
- [x] E3. Pull request to `develop`

## Local needs

An Android emulator (API 34) on this Mac, and for Group D an iOS Simulator. I use only emulators I create for this, never an attached phone.
