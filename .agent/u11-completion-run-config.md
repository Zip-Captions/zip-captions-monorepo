# Overnight run configuration — Unit 11 completion (Internal Alpha Distribution)

This file instantiates `kestra/overnight-pipeline-generic.md`, the authoritative process
definition (the ONLY vault document this run may read). Where this file and the generic
document disagree, this file wins for this repo. Where this file is silent, the generic
document governs. The orchestrator never writes feature/QA work itself: one builder
subagent per milestone stage, reviewer subagents where a milestone touches code.

## Run configuration

| Key | Value |
|---|---|
| `repo` | `Zip-Captions/zip-captions-monorepo`, remote `origin`, base branch `develop`, merge style squash. The orchestrator **opens the PR; never merges**. |
| `unit` | **Unit 11 completion** (`aidlc-docs/inception/application-design/phase2-unit-of-work.md`, "Unit 11"), on the existing branch `feature/internal-alpha-distribution`. No new branch — one unit of work, one branch. The branch is local-only until M-E (`git push -u origin` there, first and only push, plus earlier only if a BLOCKED handoff needs it). |
| `prior state` (verified 2026-12-03) | Branch head `1c4d596` (Code Generation Groups A–E + R, APPROVED 2026-11-01), not pushed. `origin/develop` = `532a315` (PR #46 merged). Uncommitted, to be committed at M-A: `.github/workflows/build-verify.yml` (desktop jobs → zip_broadcast only) + 7 `aidlc-docs/` records. Play build 1 `0.1.0 (1)` installed on the Pixel 6 (`25071FDF600953`, `installerPackageName=com.android.vending`, `minSdk=33` confirmed by `dumpsys`), **never launched**. Debug device pass done, no FAILs (`evidence/android-device-pass.md`); open there: sound items B3/B5/B9 chimes and B11's silent case. Group F untouched: pbxproj has no `DEVELOPMENT_TEAM`; `security find-identity -v -p codesigning` = **0 identities**; Xcode team defaults empty (checklist 1D all unchecked). Local toolchain verified: Flutter 3.47.9 (`c197ca5199`), Dart 3.13.7. |
| `standing file` | `AGENTS.md` at the repo root. "Done means" per package: `dart analyze --fatal-infos` (zero warnings/infos) and `flutter test`. `melos run test` cannot run non-interactively (no TTY — unit11-summary open issue 2): run per package. Baseline counts: zip_core 1326 passed + 5 skipped, zip_captions 447, zip_broadcast 195. |
| `gates` | Run from package roots: `cd packages/<pkg> && dart analyze --fatal-infos && flutter test`. iOS: `flutter build ios --no-codesign` in `packages/zip_captions`. macOS compile: `flutter build macos --debug` (M-C only, in `packages/zip_broadcast`). **CI must be green before the run hands off.** |
| `report format` | Evidence under `aidlc-docs/construction/internal-alpha-distribution/evidence/`. The run report `code/unit11-overnight-report.md` (git-tracked) is the resume anchor: a `## CURRENT` block (status, milestone, remaining steps in order, BLOCKED verbatim, timestamp) rewritten before every stop/park/end, plus per-milestone status sections and the owner-morning queue. Ledger entries in `aidlc-docs/overnight-ledger.md` (gitignored). Screenshots stay in the session scratchpad, never the repo. |
| `external deps` | None new. The local Supabase stack and Docker are **not** started. The Play build has no `INTERNET` permission (AND-04) — its captioning path must not depend on Supabase init succeeding; that is asserted in M-B, not assumed. |
| `device policy` | **Play build: `adb` only.** The store build is release — the VM Service is disabled and `flutter-agent-lens` cannot attach. Drive with `adb shell input`, `exec-out screencap` (with a timeout), `uiautomator dump`, `logcat -v time`; speech via macOS `say -v Samantha` on the Mac's speakers; launch via `adb shell monkey -p app.zipcaptions.captions -c android.intent.category.LAUNCHER 1`. **Never** uninstall, reinstall, or clear app data — the store-install provenance is what is under test. `flutter-agent-lens` / `flutter run` are allowed only for **debug** builds: M-C (`zip_broadcast` macOS debug) and M-D F2 (`zip_captions` iOS Simulator, iPhone 17). The attached Pixel 6 is `25071FDF600953`; any other device is a BLOCKED condition. |
| `review grounding` | M-D and M-F diffs get a reviewer subagent (load the `agentic-code-review` skill). Platform/plugin claims go through docs-mcp (`search_docs`) — never memory. The binding contracts: the Unit 11 plan (`aidlc-docs/construction/plans/internal-alpha-distribution-code-generation-plan.md` §2 rules, §4), `nfr-requirements/` incl. Amendments 1–2, `infrastructure-design/release-setup-checklist.md`, `AGENTS.md` Boundaries + Security-Critical Code, and this file's decisions. A finding that contradicts one of these is a fact-check, not an opinion. |
| `review cap` | 3 local rounds per code-touching milestone. CodeRabbit is requested once at M-E (45-minute wait) and does not count against any cap; **never** a second pass (repo has hit the one-review-per-hour limit). |
| `commits` | Orchestrator commits, per milestone, conventional, staged **by explicit path** (`git add -A`/`.` forbidden). Builder subagents never commit. Branch push: once, at M-E. |

## Owner-answered decisions (2026-12-03) — never re-ask, reinterpret or "improve"

1. **F1 (team ID)**: **commit `DEVELOPMENT_TEAM`** into `packages/zip_captions/ios/Runner.xcodeproj/project.pbxproj`. Value resolution, in order:
   a. `security find-identity -p codesigning` (all states; identity names carry the 10-char team ID). Currently 0 identities.
   b. `defaults read com.apple.dt.Xcode IDEProvisioningTeamByIdentifier` (currently absent).
   c. An owner-provided string: `TEAM_ID = 6RFWZWPM8H` (owner, 2026-12-03; from developer.apple.com → Account overview card).
   If a–c all fail: **BLOCKED on F1 only**, record and continue with everything else. Setting the key does not sign anything: no codesigning step is ever run by this run (P-03, plan rule 2). Commit only for the `Runner` target's `Debug` and `Release` configurations.
2. **F3 (export compliance)**: **answer accurately**, operationalized as: audit every crypto-family package (`rg '^  [a-z_0-9]*crypto[a-z_0-9]*:' pubspec.lock`, `dart pub deps --style=compact`, then `git grep` the imports in the three packages' `lib/`). Classify each: Dart `crypto` = hashes only (not encryption); `flutter_secure_storage` = OS Keychain; Supabase/HTTP = TLS. All fall in Apple's exempt categories ⇒ add `ITSAppUsesNonExemptEncryption = NO` to `packages/zip_captions/ios/Runner/Info.plist` with a one-line comment citing NFR-U11-IOS-04 + this decision. Any symmetric/asymmetric implementation outside OS-provided/TLS ⇒ **BLOCKED**, record the finding verbatim, add nothing.
3. **B11 silent case**: the room is quiet tonight — run it with `adb exec-out screenrecord`, assert the combined notice text (app copy, not transcript) and no new History row.
4. **Environment**: Pixel 6 attached, swipe-to-unlock; Mac stays on (keep `caffeinate -dimsu` running for the session). The agent sets `adb shell svc power stayon true` at M-B start and restores it (`false`) in the phone-restore block.
5. **No iPhone is attached**: the iOS gate session is recorded **pending** per NFR-U11-IOS-05. Alpha 1 is *declared* only after James Petersen's TestFlight session passes — the run records it as pending and never claims Alpha 1 complete.

## Kickoff preconditions (orchestrator checks at Step 0; any failure = stop and report)

- `git status --short` shows exactly the 9 known modified files (the 8 above + `AGENTS.md` — the owner-approved overnight trigger/compaction protocol section) + `?? packages/zip_broadcast/android/` + `?? .agent/u11-completion-run-config.md` + `?? .agent/issues/` + `?? aidlc-docs/construction/internal-alpha-distribution/code/unit11-overnight-report.md` + ` M opencode.json`. Anything else → precondition failure.
- `opencode.json` is a standing local modification: never stage, commit, stash, revert or edit it. Every "clean tree" means clean **except** `opencode.json` and the untracked `packages/zip_broadcast/android/`.
- `ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES` is **unset** in the orchestrator's shell (`env | grep -c` must be 0). If set → stop: P-03 forbids this run's shells to have it.
- `flutter --version` reports 3.47.9 / Dart 3.13.7. `adb devices` shows `25071FDF600953` as `device`.
- Play build present: `dumpsys package app.zipcaptions.captions` → `versionCode=1`, `installerPackageName=com.android.vending`.
- `flutter --version`'s Flutter is the same checkout as before (the SDK is outside the repo; never modify it).
- **Step 0 commits** `.agent/u11-completion-run-config.md`, `.agent/issues/` and the report file together: `chore(agent): Unit 11 completion overnight run configuration and issue drafts`. That is the only `.agent/` change the run makes.

## Milestones (execute in order; a BLOCKED milestone never blocks an independent later one)

### M-A — Kickoff hygiene (issue U11a)
1. Commit the pending files in three commits: `ci: scope desktop build-verify jobs to zip_broadcast` (`.github/workflows/build-verify.yml`), `docs(agents): overnight run trigger and compaction protocol` (`AGENTS.md`, owner-approved 2026-12-03), then `docs(aidlc): Unit 11 records — build 1, toolchain migration, checklist` (the 7 `aidlc-docs/` files).
2. `git merge origin/develop` (brings `532a315`, PR #46). `audit.md`/`aidlc-state.md` conflicts: keep both sides in timestamp order, change no entry text, note the resolution in the ledger.
3. Gates on all three packages. Red gates with no documented fix → **stop**: the base is broken, not the unit.
4. Ledger entry `next: M-B`.

### M-B — Alpha 1 Android QA on the Play-internal build (issue U11b)
Method: `device policy` above, exactly as `evidence/android-device-pass.md` did it on the debug build; the whole pass on the **store build**. Capture `logcat -v time` for the whole pass. Sequence:
1. Pre-grant state: `pm revoke` the microphone (installer provenance is unaffected) so the prompt path runs; set `svc power stayon true`.
2. First launch of the never-opened build: system mic prompt → Allow → three `say` sentences captioned on screen; logcat shows the `ZipCaptionsSegmented` on-device check `en-CA true` and `segmented session started`.
3. **AND-05 observation** (app + Settings only): no "Nearby devices" prompt during the session; Settings > Apps > Zip Captions > Permissions lists; `dumpsys package permissions` grep for the package. Record as observed; it is in neither manifest.
4. Unit 10 subset on the store build: B1 captions + save + **log hygiene grep** (zero spoken words in logcat; evidence records counts and timestamps, **never quotes recognized words**), B2 silence gaps, B4 Stop → History row + `KEEP_SCREEN_ON` drop, B6 pause/resume continuity, B7 last-phrase at Stop (3 runs), B9 renewal at ~5 min (long wait — schedule first; chime is `NEEDS JAMES (sound)`), B10 screen-on under a 30 s timeout (then restore 1800000), empty-session Q-2 SnackBar and no row, airplane-mode caption + save.
5. Group R checks: R-1 save/reopen/search (drift, `sqlite3` 3, FTS5), R-2 Settings during a session and return (B-R2), R-3 microphone-denied → exactly one prompt, no retry loop (B-R1), R-4 privacy link → Chrome (re-run on the store build).
6. B11 silent case (quiet room confirmed): silent session past the 5-minute stop, `screenrecord`, assert the single combined notice and no new History row.
7. **Alpha 1 gate session** (NFR-U11 §7) on the store build: recognized text on screen, `segmentCount` > 0 in the History row, expected locale, no SnackBar or toast, app's own flows only.
8. Write `evidence/alpha1-android-gate.md` (table per step, pass/FAIL/NEEDS JAMES, phone-restore block mandatory: mic re-granted, timeout 1800000, airplane off, `stayon false`, home screen). Commit `test(zip_captions): Alpha 1 Android gate evidence on the Play-internal build`.
- BLOCKED: device offline > 10 minutes → record, continue to M-C, resume M-B once the device returns; anything looking like an R8/proguard break (class-stripped plugin, engine init failure only on the store build) → record the exact logcat block, keep the step FAIL, continue — **do not patch product code** in M-B; that becomes a morning fix item.

### M-C — Zip Broadcast macOS smoke (issue U11c)
1. `cd packages/zip_broadcast && flutter build macos --debug` (Group R touched every package; plan §4.6).
2. Launch (debug registers the fake engine — G10 backlog, expected), start one captioning session, fake captions render, stop, no red screen. Screenshot to scratchpad.
3. Evidence `evidence/macos-smoke-zb.md`; commit `test(zip_broadcast): macOS smoke on the migrated toolchain`. Kill everything started.

### M-D — Group F iOS prep (issue U11d)
1. **F2 first (independent of F1/F3)**: verify `UIApplicationSceneManifest` (present) **and** a real scene implementation (`SceneDelegate` wiring, `AppDelegate`); `flutter run -d "iPhone 17"` (debug, Simulator) to a rendered Home screen with `flutter-agent-lens` evidence. If adoption is genuinely broken, adopt minimally per docs-mcp `flutter-breaking-changes`/`flutter-ios-setup`; record, do not redesign.
2. **F3**: the precision test (decision 2). Add the key only if every item is exempt.
3. **F1**: resolution chain (decision 1). Edit the pbxproj for `Runner` Debug+Release only; `xcodebuild -list` parses; then `flutter build ios --no-codesign` in `packages/zip_captions`.
4. Update `release-setup-checklist.md` 1D/Part 3 rows for what is now pre-staged for the owner.
5. Reviewer subagent over the M-D diff (Info.plist + pbxproj + any SceneDelegate change are code).
6. Gates (three packages + `ios --no-codesign`). Commit `feat(zip_captions): iOS alpha signing and compliance prep (Group F)`.
- **Never** `flutter build ipa`, `codesign`, `xcodebuild -exportArchive`, or any signing step (P-03, plan rules 1–2).

### M-E — PR, CI, CodeRabbit (issue U11e)
1. `git push -u origin feature/internal-alpha-distribution` (first push).
2. `gh pr create --base develop --title "Unit 11: Internal Alpha Distribution (S-22, Alpha 1 gate)"`. Body: milestones complete + gate output; evidence paths; the Group F state; the **owner-morning queue** (sounds B3/B5/B9, checklist 1D + F1 if blocked, Part 3 runbook build N=2 + TestFlight + iOS gate `pending` per IOS-05); the attestation "no signed `.aab`/`.ipa` is in the repository or any artifact"; release-log pointer; body footer `Closes #47 #48 #49 #50 #51 #52`.
3. Poll CI until terminal. Failures: `gh run view --log-failed`; environment-only flakes → one honest `gh run rerun --failed`; anything else → fix subagent, ≤3 rounds.
4. CodeRabbit once (`gh pr comment <n> --body "@coderabbitai review"`, 45-minute wait); findings through fix rounds, outside the local cap; then `code/unit11-pr.md` + ledger `next: OWNER REVIEW`.

### M-F — Documentation Refinement (issue U11f)
**Pre-approved scope, exactly these** (`approved by: run configuration (.agent/u11-completion-run-config.md, 2026-12-03) — subject to morning review`); anything else under `docs/` is BLOCKED:
- Create `docs/RELEASING.md` from `release-setup-checklist.md` Parts 2–3 (cleaned; names variables/settings, never values; build-number rule = last `release-log.md` number + 1).
- `docs/PLATFORM_SETUP.md`: Android floor section — `minSdk = 33` captioning floor (Amendment 03 D-1); Flutter pin 3.47.9.
- `docs/RIVERPOD_CONVENTIONS.md`: Riverpod 3 notes — `noProviderRetry` on roots (B-R1), provider-name strip pattern pinned in each `build.yaml` (B-R3), `==`-filter and out-of-view-pause audits (B-R2/B-R4).
- `AGENTS.md` "Current Scope": replace the stale Phase 0 block with the current position (Phase 2 construction; Units 1–11 + mobile alpha units; Zip Captions = iOS/Android product). Keep every other byte identical.
- aidlc-docs tidy per AI-DLC Documentation Refinement: working records stay, rationale preserved; update `aidlc-state.md` Unit 11 entry to the run's outcome.
- Commit `docs: Unit 11 documentation refinement` (rides the same PR). Reviewer subagent over the diff.

## Owner morning queue (never the run's to execute — record, don't perform)
1. Sound checks B3/B5/B9 chimes on the Play build (needs human ears) → close against the gate doc.
2. Checklist **1D** (Apple: bundle ID, ASC record, TestFlight group). Xcode sign-in: the developer.apple.com session does **not** sign Xcode in — the developer Apple ID must be added in Xcode → Settings → Accounts (+ under the account list) with the team showing there; the Apple Development certificate is then created by Xcode on demand, no manual certificate step is required or should be hunted for. Then **F4**: `flutter build ipa` N=2 per Part 3, Validate/Distribute, TestFlight internal. (F1 is answered: `TEAM_ID = 6RFWZWPM8H`, committed by the run.)
3. iOS gate session on a physical iPhone → Alpha 1 declared (IOS-05). Until then the run's state is *pending*, not complete.
4. Merge the PR (human decision), then the Backlog release-CI/CD item stays parked.

## Invariants (never)
Signing material — no `.jks`/`.keystore`/`key.properties` read or referenced, no signing step, no signed release build; no new dependencies; no `git push --force`, `reset --hard`, `clean`, no branch/worktree creation; no commits of `opencode.json` or `packages/zip_broadcast/android/` or screenshots; **zero transcript text** in any log, evidence file, issue or commit (counts, timestamps, and app-copy strings only — the tester-script rule applies to this run's evidence too); no emojis anywhere; British English for user-facing strings; `packages/zip_supabase/`, `spikes/`, `docs/` (outside the M-F list) and `pip-ux-parity.md` are frozen; every platform claim verified via docs-mcp before acting.

## Kickoff, resume and compaction (the trigger protocol)

- **Kickoff:** a fresh opencode session at the repo root, first message =
  **"run the planned session"**. Nothing is copy-pasted. The
  `AGENTS.md` § "Overnight runs — session start and compaction protocol"
  (auto-loaded every session, pinned against compaction) routes the trigger to
  this file and mandates the read order: this config →
  `kestra/overnight-pipeline-generic.md` (the only vault read of the run) →
  the report's CURRENT block → the ledger tail.
- **Resume anchor:** `aidlc-docs/construction/internal-alpha-distribution/code/unit11-overnight-report.md`.
  It exists from pre-kickoff with a `## CURRENT` block (status, milestone,
  remaining steps in order, BLOCKED items verbatim, timestamp). The orchestrator
  **rewrites CURRENT and appends the ledger entry before every stop, park,
  blocked hand-off or session end.** The trigger phrase + these files alone
  must be enough for a fresh session to resume exactly where the run left off.
- **Compaction:** after every context compaction, session swap, or any doubt
  about live step state, re-read items 1–4 of the AGENTS.md protocol from disk
  before the next action, then cheaply re-verify (`adb devices` for
  `25071FDF600953`, `flutter --version`, `git status --short`, the un-ticked
  steps of the current milestone, `git log --oneline -5`). Disk state is
  canonical; conversation memory is not. Mid-milestone, also re-read the
  current milestone's section of this file and any evidence file being written.
- **Completion:** when all milestones and the handoff are recorded, set the
  report's CURRENT status to `COMPLETED` and the ledger to
  `next: PIPELINE COMPLETE` — this retires the trigger (AGENTS.md treats a
  COMPLETED CURRENT block as "no active run").
