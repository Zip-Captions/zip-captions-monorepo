# Code Summary: Unit 16, macOS Distribution (Zip Broadcast alpha, S-22 continued)

Branch `feature/macos-distribution`, written 2026-12-15. **Nothing is committed.**
Plan: `construction/plans/macos-distribution-code-generation-plan.md` (steps 1 to 30, 32 and 33 done; 31 and 34 below). Evidence: `release-build-audit.md`, `export-compliance-audit.md`, `minimum-macos-measurement.md`, `browser-source-hardening.md`. Rule and test mapping: `traceability.json` (50 requirements: 35 OK, 6 PARTIAL, 7 DEFERRED to Build and Test, 2 N/A).

## Status in one line

The packaging work is done and the trial export passes GUARD-02. **The Zip Broadcast macOS alpha is blocked by #87** (no session history screen; S-05 gap), so no upload or alpha declaration happens in this unit.

## What was built

- **Project settings** (`packages/zip_broadcast/macos`): bundle IDs `app.zipcaptions.broadcast` (and `.RunnerTests`), deployment target 13.0 (measured: two bundled libraries need 13.0), Release-only team and the generic `Apple Development` identity with automatic signing, category `public.app-category.productivity`, `ITSAppUsesNonExemptEncryption` false, Podfile target 13.0.
- **Entitlements** (`Release.entitlements`): `app-sandbox`, `network.client`, `network.server`, `device.audio-input`, plus `keychain-access-groups` limited to the app's own group (ENT-04, added after the signed build lost the OBS password on relaunch).
- **Browser source hardening** (`browser_source_server.dart`, BSRC-01 to 04): Host allow-list (`localhost`, `127.0.0.1`, `[::1]` with the port, ASCII case folding, fail closed), per-response nonce and CSP, `X-Frame-Options`, `Referrer-Policy`, `Cache-Control: no-store`, `nosniff` on every response, request logging, and a fail-open fix for a missing token.
- **Alpha notice**: Account and Go live show "Not available in this alpha" and call no backend (`alpha_not_available_notice.dart`, `backend_available_provider.dart`); a stored session counts as signed out while no backend is available (NET-01). `main.dart` still initialises Supabase because the call makes no request without a stored session (NET-02, evidence test).
- **Download wording**: the shared offer's phone wording replaced for Zip Broadcast (`app_en.arb` and regenerated localisations).
- **Guards**: `tool/check_macos_release_source.sh` (GUARD-01, 14 checks, `--debug-only` mode with 2), `tool/check_macos_signed_app.sh` (GUARD-02, 9 checks), `tool/macos_release_policy.sh`, `tool/test/check_macos_release_test.sh` with fixtures (91 tests).
- **Gate**: `tool/prerelease_tests.sh macos` (guard tests, GUARD-01 debug-only, the macOS integration test, GUARD-01 in full; refuses any `ZB_GUARD_*` variable and never builds or runs the app).
- **CI and ignore rules**: `.github/workflows/build-verify.yml` (macOS debug build, advisory guard steps, `contents: read`), `.gitignore` (`*.pkg`, `*.xcarchive`, `*.provisionprofile`, `*.mobileprovision`, `*.cer`, export plists and log), `release-log.md` retitled for both apps.
- **Docs**: NFR Amendments 3 (export determination) and 4 (clean-account test not a blocker); two plan files; Infrastructure Design records.

No dependency was added. No `docs/` file was touched.

## Departures from the design

| Departure | Reason |
|---|---|
| GUARD-01 S13 reads only `Pods-Runner` and `Pods-RunnerTests` xcconfigs, not every Pods file | CocoaPods puts an empty `CODE_SIGN_IDENTITY` in each pod target's own files; they never reach the Runner target, so scanning them failed on the real tree |
| ENT-04 applied (keychain group) | The signed build lost the OBS password after relaunch; the NFR decided the remedy in advance. ENT-03 evidence row recorded |
| Guard S7 and policy now include `keychain-access-groups` | Follows ENT-04; tests Red first (12 failed) |
| The GUARD-02 tests were written together with the script | Their Red was not shown separately. GUARD-01's Red was shown (0 passed, 47 failed with the guard absent) |
| Named identity replaced by the generic `Apple Development` | A named identity conflicts with automatic signing (F7); also keeps a certificate name out of the project file. An earlier statement of mine that a named identity was fine was wrong |
| The owner ran `xcodebuild -allowProvisioningUpdates -allowProvisioningDeviceRegistration` | `flutter build macos` cannot create a profile for a restricted entitlement; the build Mac was registered in the developer account (the owner's decision) |
| Trial export saved at the repository root, `.pkg` not `.app` | Xcode's default folder; the export is an installer package, expanded with `pkgutil --expand-full` to run GUARD-02. Git ignores the files |
| NFR Amendment 4: no clean-account gate | Owner decision 2026-12-15 |
| Release `get-task-allow` on dev-signed builds | Expected for development signing; absent from the distribution export (verified) |

## Gates (2026-12-14 and 2026-12-15, local)

| Gate | Result |
|---|---|
| `bash tool/test/check_macos_release_test.sh` | 96 passed, 0 failed (83 at the first gate run; 13 added after the two adversarial reviews) |
| `bash tool/check_macos_release_source.sh` | `GUARD-01 passed (14 checks)` |
| `bash tool/check_macos_release_source.sh --debug-only` | `GUARD-01 debug-only passed (2 checks)` |
| `tool/check_macos_signed_app.sh` on the exported app | `GUARD-02 passed (9 checks)` |
| `zip_broadcast` unit tests | 303 passed (296 before the frame keeper and review fixes) |
| `zip_broadcast` coverage | 81.1 percent of 3172 lines, generated and localisation files left out (80.2 percent at the end of Unit 15); `browser_source_server.dart` 90.5 percent; the notice files 100 percent |
| `dart analyze --fatal-infos lib test` (`zip_broadcast`) | clean |
| macOS integration test (`flutter test integration_test/app_test.dart -d macos`, ad-hoc Debug, after the debug-only guard) | 45 of 45 |
| **Full gate** `tool/prerelease_tests.sh macos` (2026-12-16, commit `9b0f779`, Flutter 3.47.9, macOS 15.8.3) | **passed**: analyze clean; unit tests `zip_captions` 461, `zip_broadcast` 300, `zip_core` 1521 (5 skipped); guard tests 83; GUARD-01 `--debug-only` (2 checks); macOS app tests 45; GUARD-01 (14 checks). Two earlier runs stopped at flaky app tests (finding 5) |
| **Full gate re-run after the review fixes** (2026-12-16, commit `8f22c6c`) | **passed**: analyze clean; `zip_broadcast` 303, `zip_captions` 461, `zip_core` 1521 (5 skipped); guard tests 91; GUARD-01 debug-only and full; macOS app tests passed |
| **Full gate re-run after the second review** (2026-12-16, commit `9845f1c`) | **passed**: analyze clean; `zip_broadcast` 303, `zip_captions` 461, `zip_core` 1521 (5 skipped); guard tests 96; GUARD-01 debug-only and full; macOS app tests passed |
| Signed build, owner-run audit | see `release-build-audit.md` |
| Trial export, no upload | pass (`release-build-audit.md`, step 32) |

## Findings

1. **Resolved: keychain.** The first signed build did not keep the OBS password after relaunch. ENT-04 added `keychain-access-groups`, with a provisioning profile; the password then persisted.
2. **Resolved: download wording.** The shared offer showed phone wording on the Mac. Fixed for Zip Broadcast only; not seen on screen.
3. **Blocking the alpha: #87.** Zip Broadcast's `/history` is a placeholder (since PR #15), so a saved transcript cannot be opened. The database itself is created and written inside the sandbox.
4. **Observation.** The browser source's event-stream response carries `X-Frame-Options: SAMEORIGIN` and `no-cache`, not the page's stricter set. It is reachable only from loopback.
5. **Fixed: flaky macOS app tests (found by the full gate, 2026-12-15).** The gate failed twice on the macOS integration test, on a different test each time (EXT-3, then LIVE-3), with a Flutter assertion, `elapsedInSeconds >= 0.0`. Known since Unit 14 (`audit.md`, LIVE-8). Cause, shown by logging in `integration_test/support/frame_keeper.dart`: the keeper draws frames of its own when macOS delivers none. Under load the UI thread stalls, and a real frame then arrives with its older vsync stamp, 6 ms to 1.8 s behind a stamp the keeper had issued; an animation started on the keeper's frame sees time go backwards. The failing run logged 21 such frames; the two passing runs logged none. Fix: every stamp, real or synthetic, goes through `MonotonicStamps`, which never returns less than the last one issued (the real handler is wrapped after `ensureFrameCallbacksRegistered`). Test: `test/integration_support/frame_keeper_test.dart` (6 tests; Red first as a compile failure). After the fix 4 of 4 full runs passed at load averages of 9 to 17; before it, 3 of 5 failed. The new unit test checks the stamp rule, not the thread stall itself.
6. **Observation, outside the unit.** A stale gitignored `zip_captions/patrol_test/test_bundle.dart` breaks `melos run analyze` (pre-existing).

## Adversarial reviews of PR #89 (2026-12-16) and what was done

Two read-only sub-agent passes. The first found no blocking finding; the second reviewed only the fix commits and found none either. Every fix was written test first (Red shown).

**First pass, fixed**

- **R1-1, GUARD-02 fail-open on `lipo`.** A `lipo` failure skipped the file as "not a Mach-O". Mach-O files are now found by magic bytes; a Mach-O that `lipo` cannot read fails ("architectures cannot be read").
- **R1-2, GUARD-01 gap in the project file.** `PROVISIONING_PROFILE`, `OTHER_CODE_SIGN_FLAGS`, `CODE_SIGN_INJECT_BASE_ENTITLEMENTS` and `ENABLE_HARDENED_RUNTIME` were banned only in xcconfig files. They are now banned in every configuration of the project file (`ZB_PROJECT_BANNED_SETTINGS`).
- **R1-3, Account screen.** A stored session showed the signed-in card (with a sign-out control that calls the backend) while no backend is available. It now shows the sign-in card with the notice.
- **R1-5, Frame keeper wiring.** The wrapper around the engine's begin-frame handler is now a function, `monotonicBeginFrame`, with its own tests. That it is installed on the dispatcher is covered by the macOS app tests, not a unit test: the unit-test dispatcher does not expose the engine's handler.

**Second pass, fixed**

- **R2-1, fat-64 magic numbers.** `cafebabf` and `bfbafeca` are now recognised as Mach-O.
- **R2-2, the main executable.** GUARD-02 now reads `CFBundleExecutable` from `Info.plist` (a missing key fails) and requires that file to be an examined Mach-O; a helper beside a script no longer passes.
- **R2-3, unreadable files.** A file the guard cannot read fails ("file cannot be read") instead of being skipped. The fixture bundle also gained the `Contents/Resources` directory it lacked, so its non-code file really exists.
- **R2-4, R2-5, this record.** The frame keeper test count and the numbering are corrected.

Together: guard tests 83 to 96; `zip_broadcast` unit tests 296 to 303.

**Recorded, not changed**

- **R1-4, NET-02's evidence test uses empty local storage.** It proves the no-stored-session case only, which is the case the NFR scopes. A Mac whose keychain holds a development session would refresh against the local default address on launch.
- **R1-6, GUARD-02 does not verify the signature or nested code** (`codesign --verify --deep --strict`). GUARD-02 as written in the NFR does not require it; a candidate for a later unit.
- **R1-7, CI job name.** `build-verify.yml`'s macOS job is now named "macOS debug". P-08 says no check is required, so nothing waits for the old name; confirm in the repository settings.
- **R2-6, a second `keepFramesComing` call** would not share timestamps with the first (each call has its own `MonotonicStamps`). Only `app_test.dart` calls it.
- **R2-7, GUARD-01 scans the Runner target and the project level only**, not `RunnerTests` or the Flutter Assemble aggregate target. Neither ships in the app.
- **R1-8, test counts** in this file were stale after the frame keeper fix; corrected.

CI on the PR: the two Windows jobs fail in `subosito/flutter-action` (`unzip: command not found`) before any repository code runs; PR #90 updates the action. The macOS and iOS jobs sat without a runner and were cancelled.

## Not verified

- The test-sentence Console search (OBS-01); needs a captioning session and Go live is blocked by the alpha notice. The OBS password search found 0 hits.
- Safari rendering and live captions in the browser source.
- The new download wording on screen.
- The first-run microphone prompt and a launch with no container (NFR Amendment 4; recorded as not verified).
- The TestFlight clean-install gate (GATE-01 to 05): no build has been uploaded, because the alpha is blocked.
- Tests written but not run: none.

## Open items

- **#87** must be resolved before the alpha is declared. No upload happens in this unit.
- Before the PR: commit, then the full gate; the PR targets `develop` and carries the `oh-review` label.

## Documentation Refinement items (listed, not applied)

- Runbook: say to choose the export folder in the save dialog (Xcode defaults to the repository root), and that the export is a `.pkg`.
- Runbook and checklist: `flutter build macos` needs a profile once; the first `xcodebuild -allowProvisioningUpdates` (My Mac destination, with device registration) creates it.
- Checklist: Part 1 step 7 is optional (Amendment 4).
- `docs/`: the macOS distribution and Zip Broadcast alpha pages, to follow #87.
