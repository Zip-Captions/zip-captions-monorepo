# Unit 14 Tier A, mobile - Logical Components

| Component | Location | Role |
|---|---|---|
| Test world | `packages/zip_captions/patrol_test/support/` | Composes the app with overrides |
| Scripted engine and fakes | same | Emits results and errors on demand |
| Flow files | `packages/zip_captions/patrol_test/` | NAV, PERM, CAP, SET, EXP |
| Android test runner | `android/app/build.gradle(.kts)`, `android/app/src/androidTest/` | Patrol runner, orchestrator, `clearPackageData` |
| Workflow | `.github/workflows/mobile-tests.yml` | Emulator job; release check job |
| Release check | `tool/check_release_has_no_patrol.sh` | Used by CI and by hand |

## Pins

- `ReactiveCircus/android-emulator-runner` at `a421e43855164a8197daf9d8d40fe71c6996bb0d` (v2.38.0).
- `patrol_cli` 5.0.0-dev.2.
- `androidx.test:orchestrator`, test-only, exact version chosen at Code Generation from Google's Maven repository.

No infrastructure is provisioned: Infrastructure Design is skipped for mobile, as for desktop.
