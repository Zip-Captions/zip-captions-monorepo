# Handoff: Infrastructure Design -> Code Generation
**Unit**: macos-distribution (Unit 16)
**Date**: 2026-12-13 (revised after the adversarial review)
**Status**: APPROVED 2026-12-13 by James Petersen (revised Question 7 answered A).

## Decisions Made
- Bash guards reading plists with `plutil`: `tool/check_macos_release_source.sh [--debug-only]` (GUARD-01, S1-S14; S13 forbids signing settings in every xcconfig, S14 keeps Debug and Profile team-free) and `tool/check_macos_signed_app.sh <app> <N>` (GUARD-02, A1-A9; A1 requires an Apple Distribution leaf and the committed team). They share `tool/macos_release_policy.sh`, never print a value, and swallow tool stderr.
- Exact pass lines: `GUARD-01 passed (14 checks)`, `GUARD-01 debug-only passed (2 checks)`, `GUARD-02 passed (9 checks)`.
- Guard tests: `tool/test/check_macos_release_test.sh`, fixtures in `tool/test/fixtures/macos_release/`, one passing and one failing case per check plus the edge cases in ID 5.6; sentinel values must never appear.
- Local gate: `tool/prerelease_tests.sh macos`: refuse `ZB_GUARD_*`, clean tree and pin, analyze, tests, guard tests, `--debug-only`, integration test, GUARD-01.
- NFR Amendment 1 (Q3 B): AI sessions may run the integration test's ad-hoc Debug build, only after `--debug-only` passes. NFR Amendment 2: Release-only team; the exported copy carries the Apple Distribution signature; GUARD-02 on the export before Validate; new App Store Connect record; clean install in a fresh account.
- Team and identity for the Runner **Release** configuration only, set by James Petersen in the Build Settings tab (per-configuration values, P16); Code Generation reads the diff and does not edit those lines.
- CI: `build-verify.yml` macOS builds `--debug`, plus the guard tests and GUARD-01 for information; `desktop-tests.yml` unchanged; advisory only.
- Distribution: Archive; Custom > App Store Connect > Export (internal testing only on, manage build number off) into `packages/zip_broadcast/build/macos-export/<N>/`; GUARD-02; Validate; Custom Upload from the same archive with the same options (revised Question 7 A; Transporter not adopted).

## Key Entities / Components
| Name | Type | Constraint for Next Stage |
|---|---|---|
| `AppInfo.xcconfig`, RunnerTests configurations | settings | Bundle IDs changed first, before the Apple App ID is registered; no signing setting in any xcconfig (S13) |
| `Release.entitlements` | entitlements | Add `network.server`; exactly the four ENT-01 keys, each `true` |
| `Info.plist` | plist | Category now; export key only with `EXPORT_KEY_STATE` in the same commit; `LSMinimumSystemVersion` stays `$(MACOSX_DEPLOYMENT_TARGET)` |
| `project.pbxproj` Runner Release | settings | Team and identity written by Xcode, not by hand; checked by S3-S5, S13, S14; lines outside Runner Release reported to the owner |
| `tool/macos_release_policy.sh` | policy | Team ID (public), ENT-02 profile keys, forbidden keys, xcconfig signing keys and allowed includes, `EXPORT_KEY_STATE` in {absent, false} |
| Root `.gitignore` | ignore | Add `*.pkg`, `*.xcarchive`, `*.provisionprofile`, `*.mobileprovision`, `*.cer`, `ExportOptions.plist`, `DistributionSummary.plist`, `Packaging.log` (`*.p12`, `*.app` already present) |
| `release-log.md` | record | New title and header; App column; existing rows get "Zip Captions" |
| Test seams | env vars | `ZB_GUARD_MACOS_DIR`, `ZB_GUARD_CODESIGN`, `ZB_GUARD_LIPO`, `ZB_GUARD_VTOOL`; any use prints a stderr marker and changes the final line; the gate refuses them |

## Constraints
- No AI session runs `flutter run -d macos`, `flutter build macos`, Archive, Export, Validate or Upload, or reads signing material (P-03 as amended). The integration test runs only after `--debug-only` passes.
- Apple setup steps go to James Petersen one at a time, in `release-setup-checklist.md` Part 1 order, interleaved with the settings changes (ID 5.1).
- The trial export (checklist Part 1 step 5; ID section 9) happens before the PR merges; any GUARD-02 failure there stops Code Generation for a decision.
- Every Apple or Flutter step cites its source (P-01). Do not rely on `CODE_SIGNING_ALLOWED` or an xcconfig override for CI (plan P10).
- `docs/` changes only at Documentation Refinement, with per-change approval.
- The browser source work (BSRC-01 to 03) needs its approach approved in Code Generation Part 1.

## Open Questions for Next Stage
- Observed at the trial export: whether the command-line Release build works with Release-only automatic signing; the exact lines Xcode writes; the export's shape and file names; the distribution-signed key set (source: ID section 9)
- How James Petersen produces and launches a release build for the REL-03 audit (source: ID section 9)
