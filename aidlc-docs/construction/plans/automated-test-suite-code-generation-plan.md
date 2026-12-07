# Unit 14 Tier A - Code Generation Plan (Part 1: desktop)

This plan is the single source of truth for desktop Code Generation. Mobile gets its own plan.

**Inputs**: `construction/automated-test-suite/` - `functional-design/`, `nfr-requirements/`, `nfr-design/`
**Stories**: none new. **Package**: `zip_broadcast`, plus one workflow. `zip_core` does not change.
**Dependencies on other units**: none open. No database, API or UI work.

## Rules for every step

- The production changes are the browser source address (step 2) and the broadcast settings load fix in `zip_core` (step 3a, owner 2026-12-07). Any other defect or unreachable flow: stop and ask (BR-U14-10).
- Each flow group is done when it passes locally with `flutter test integration_test/app_test.dart -d macos`, and `dart analyze --fatal-infos` is clean.
- A new flow test that passes first time proves little. For each group, break one expectation, see it fail with a clear message, then restore it.
- No commits until just before the PR.

All paths below are under `packages/zip_broadcast/`.

- Added 2026-12-07 (owner: "include the fix"): the transcript writer is watched by `ZbAppShell`; CAP-3 was its failing test.

## Group A - Bug fix (test first)

- [x] 1. Add `test/providers/browser_source_url_provider_test.dart`: enabled gives `http://localhost:<port>/`; disabled gives empty. Confirm the enabled case fails.
- [x] 2. Fix `lib/src/providers/browser_source_url_provider.dart` and its doc comment. Test passes.
- [x] 3. Add a server test in `test/output/browser_source_server_test.dart`: `GET /` returns the HTML page (skip if one already exists).
- [x] 3a. Added 2026-12-07: `zip_core` `BroadcastSettingsNotifier` returns the stored settings from `build`; failing tests first in `zip_core/test/services/broadcast/broadcast_settings_notifier_test.dart`.

## Group B - Harness and assumptions

- [x] 4. `pubspec.yaml`: add `integration_test` (SDK) and `drift` under `dev_dependencies`. The lockfile must gain no pub.dev package that is not part of the Flutter SDK; report every lockfile change. (`sync_http` and `webdriver` came with `integration_test`; approved 2026-12-07.)
- [x] 5. `integration_test/app_test.dart`, `support/test_world.dart`, `support/wait.dart`, `support/fakes.dart`.
- [x] 6. Prove the three assumptions: in-memory storage works; view size switches rail and drawer; disposing the app releases the browser source port. If one fails, stop and ask. (Storage and view size proven; port release is proven with step 11.)

## Group C - Flows (`integration_test/flows/`)

- [x] 7. `navigation.dart`: NAV-1 to NAV-3
- [x] 8. `captioning.dart`: CAP-1 to CAP-6
- [x] 9. `go_live.dart`: LIVE-1 to LIVE-9
- [x] 10. `settings.dart`: SET-1 to SET-3, AUD-1, AUD-2
- [x] 11. `browser_source.dart`: BRS-1 to BRS-3 (BRS-1 opens the address the app shows)
- [x] 12. `obs.dart`: OBS-1 to OBS-3
- [x] 13. `windows.dart`: EXT-1 to EXT-3, POP-1, POP-2

## Group D - CI and gates

- [x] 14. `.github/workflows/desktop-tests.yml` as specified in `nfr-design/logical-components.md`.
- [x] 15. `AGENTS.md` and `docs/TEST_SETUP.md` are not edited here (Documentation Refinement). Add how to run the suite to this package's `README.md`.
- [x] 16. Local gates: `melos run analyze`, `melos run test`, the suite on macOS three times in a row, and its run time recorded.
- [x] 17. Fences: the diff holds no other change under `lib/`; no secret, caption or token printing; `opencode.json` and `packages/zip_broadcast/android/` stay out.
- [x] 18. Write `construction/automated-test-suite/code/desktop-code-summary.md`.

## After Code Generation (needs your say-so)

- [ ] 19. Commit, push and open a pull request to `develop`. The suite counts as passing only when green on Linux, macOS and Windows (BR-U14-08). Record the three job times against NFR-U14-PERF-01.

## Test list

Result: 39 tests pass. 34 flows (NAV 3, CAP 6, LIVE 9, SET 3, AUD 2, BRS 3, OBS 3, EXT 3, POP 2) plus the unit tests in steps 1 and 3.
