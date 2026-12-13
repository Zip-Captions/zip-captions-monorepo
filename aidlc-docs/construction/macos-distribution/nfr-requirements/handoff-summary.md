# Handoff: NFR Requirements -> Infrastructure Design
**Unit**: macos-distribution (Unit 16)
**Date**: 2026-12-13
**Status**: awaiting approval. The browser source findings F1 to F3 are resolved by Option A (James Petersen, 2026-12-13; BSRC-01 to 03), and no blocking finding remains. Infrastructure Design does not start until the stage is approved.

## Decisions Made
- TestFlight for macOS, internal group only. Bundle ID `app.zipcaptions.broadcast` (tests `.RunnerTests`), changed before Apple registration.
- Xcode automatic signing, `DEVELOPMENT_TEAM = 6RFWZWPM8H` committed; `flutter build macos --build-name 0.1.0 --build-number N`, then Archive, Validate, Distribute, all run by James Petersen. No AI session touches signing material or runs a signing build.
- Zip Broadcast's own build-number sequence from 1, in the shared release log with the app named in each row.
- Entitlement allow-list: `app-sandbox`, `network.client`, `network.server`, `device.audio-input`, plus the profile's identifiers; never `cs.allow-jit`, `get-task-allow` or a `temporary-exception` key. Keychain remedy pre-decided (own group only).
- `LSApplicationCategoryType = public.app-category.productivity`. The export key only after the audit and the owner's determination. Usage strings (camera, and speech recognition) only if Validate asks.
- Deployment target = the highest `minos` in the bundle, re-measured first in Code Generation.
- The alpha notice makes no network call; no backend request at launch or while captioning.
- Local gates on the development machine are authoritative; CI is advisory and never signs (P-08). The source guard runs in the local gate.
- Browser source: `Host` allow-list on every route, a localhost check that fails closed, and security headers with a per-response CSP nonce (BSRC-01 to 03), test-first, with the approach approved in Code Generation Part 1.
- Gate: 60-minute TestFlight session; first-word delay p90 <= 1.0 s, none > 2.0 s, at minutes 1-5 and 55-60; memory at minute 60 within 10% of minute 5; USB microphone optional (not verified is recorded and carried to the Backlog); OBS, pop-out, external display and saved transcript each pass or fail.

## Key Entities / Components
| Name | Type | Constraint for Next Stage |
|---|---|---|
| `macos/Runner/Configs/AppInfo.xcconfig`, `project.pbxproj` | project settings | New bundle IDs; team for Runner; Release identity not ad hoc; deployment target per PLIST-04 |
| `macos/Runner/Release.entitlements` | entitlements | Exactly ENT-01; additions only with evidence and approval |
| `macos/Runner/Info.plist` | plist | Category; export key after the audit; usage strings only on validation request |
| Source guard | local gate check | Unsigned; fails by naming a key; runs before each PR and upload; shape and file names to decide |
| Local macOS gate | script (for example a `macos` mode of `tool/prerelease_tests.sh`) | Analyze, tests, the macOS integration test and the source guard; never builds a signed app |
| Signed-app guard | build Mac script | Reads only the built app; checks ENT-02, PLIST-04 and the plist keys |
| `.github/workflows/build-verify.yml`, `desktop-tests.yml` | CI | Never signs; advisory once the team is committed (SIGN-04); what they do then is decided here |
| Alpha notice | `zip_broadcast` UI + `app_en.arb` | One string, no network call, removed by Unit 12 |
| `BrowserSourceServer` | `zip_broadcast` | BSRC-01 to 03; no protocol or URL change; no new dependency |

## Constraints
- Cite Apple and Flutter documentation for every signing, upload and store step (P-01). Nothing from memory.
- No secret in the repository, a log, a prompt or an artifact; guards fail by naming, never by value.
- Setup steps for James Petersen are given one at a time, with no values.
- `docs/RELEASING.md` and `docs/PLATFORM_SETUP.md` change only at Documentation Refinement, with per-change approval.

## Open Questions for Next Stage
- Guard shapes and file names, and the shape of the local macOS gate (source: GUARD-01, GUARD-02, P-08)
- What the macOS CI jobs do once the team is committed: build unsigned, reduce, or report only (source: SIGN-04)
- The Apple setup checklist and the build Mac runbook (source: P-01, SIGN-02, SIGN-03, SUP-01)
- The exact entitlement keys the profile adds (source: ENT-02)
- Apple's documentation that TestFlight for Mac needs no hardened runtime or notarisation (source: SIGN-06)
