# Unit 11 overnight run — report and resume anchor

**This file is the run's resume anchor.** AGENTS.md § "Overnight runs" makes it one of
the four files read at trigger/kickoff and re-read after every compaction. The
orchestrator MUST rewrite the CURRENT block and append the ledger
(`aidlc-docs/overnight-ledger.md`) before every stop, park, blocked hand-off or session
end. A fresh session opened with the trigger phrase alone must be enough to resume
exactly here.

Config of record: `.agent/u11-completion-run-config.md` (where it and
`kestra/overnight-pipeline-generic.md` disagree, the config wins for this repo).

## CURRENT

**Status: COMPLETED — PR #53 SQUASH-MERGED to `develop` as `61647e7`
(2026-12-06T20:14:43Z, on the owner's explicit in-session instruction — recorded as an
override of the orchestrator never-merge rule), branch deleted local and remote;
ALPHA 1 DECLARED for both platforms** (2026-12-06, 20:25Z)

- **Milestone:** none left for the run. M-A..M-F complete; M-E's CI_GREEN gate carries
  one recorded blocker (below).
- **Remaining steps, in order:** none for an automated session — every remaining item
  is an owner action (PR body queue + this block).
- **Progress since handoff (owner-interactive, 2026-12-03/06):** sound session closed
  item 3 (`a9209ae`). Checklist 1D rows 1–4 DONE (bundle ID registered; ASC app record —
  a pre-existing name-conflicting record was renamed "Zip Captions (retired 2026-12)"
  after deletion was blocked; TestFlight group "Internal Alpha", two testers; Xcode
  shows "Solutions Zip" with no warning). Part 3 EXECUTED to delivery: build 2 rejected
  (ITMS-90683 camera purpose string), fixed by `NSCameraUsageDescription` in `510538f`,
  build `0.1.0 (3)` delivered via the owner's own `flutter build ipa` + Xcode Organizer
  (P-03 honoured). Release-log row added. Issues opened: #54 (iOS 27 SDK by Apr 2027),
  #55 (missing dSYMs), #56 (project brand assets — widened), #57 (SPM plugin adoption),
  #58 (chime triage), #59 **high-priority** (MVP policy: sherpa-onnx local models
  primary on iOS AND Android, device recognition fallback only — supersedes the Phase 1
  Unit 7 default and Unit 10 Amendment 03; needs a design discussion).
- **IOS-05 gate: PASSED and RECORDED 2026-12-06** (owner session, Part 4 tester script,
  recorded verbatim-factual in `evidence/alpha1-ios-gate.md`): iPhone 11 Pro,
  iOS 16.3.1; TestFlight `0.1.0 (3)` only; recognised text on screen; History row
  6 segments; no SnackBar/toast; no "Missing Compliance" badge (1D row 5 verified);
  app's own flows only. **Alpha 1 is declared for both platforms** (Android gate row 19
  2026-12-03; iOS gate this session). Pre-26 iOS used the designed dictation +
  en-CA-keyboard path (BR-U10-46) — motivation noted on #59.
- **Next action:** none for the run — it is retired (COMPLETED; the AGENTS.md trigger
  protocol treats this block as "no active run"). Post-merge backlog owned outside the
  run: triage #58 (chime expectation) and **#59 high-priority** (sherpa-onnx primary
  STT on both mobile platforms — the MVP-policy correction, needs a design discussion),
  plus #54–#57 (iOS release hygiene), G1 (Unit 10 physical-iPhone checks) and the
  parked Backlog release CI/CD item.
- **BLOCKED (verbatim):**
  1. **RESOLVED — CI_GREEN (2026-12-06, 3ba64ed):** all seven checks green on the
     current head (Analyze & Test 6m6s; Android APK 6m5s; iOS no-codesign 4m53s; Linux
     2m12s; macOS zip_broadcast 6m18s; Windows 5m58s), orchestrator-watched with the
     owner-authorised auto-rerun standing by — **zero re-runs needed**; the earlier
     macOS evictions (two on `b4b4ed9`, one on `61d46af` at 6m57s) were runner flakes,
     confirmed by identical-code passes. CodeRabbit remains the documented 111-file skip
     (item 2).
  2. **CodeRabbit review skipped (single pass consumed):** "Review skipped: 111 files
     exceed the limit of 100." (18:30:40Z). Deterministic; not re-requested per the
     one-pass cap. Local reviewer subagents covered M-D and M-F (both
     APPROVE-WITH-NITS, round 1 of cap 3).
  3. **RESOLVED — NEEDS JAMES (sound) (James Petersen, 2026-12-03, in-session owner
     listening 15:23–16:01 device-local):** on the Play-internal build — **no chime at
     start** (four tab auto-starts plus the Home "Start Captioning" tap, session started
     15:57:20.985; the mic recording of that tap contains no chime — owner: "no chime in
     that audio clip whatsoever") **and none on resume**; **a chime at every recognition
     end** (Stop 15:33:53.484 "double chime"; Pause; renewal 15:31:52.524→.868). The
     chime is not `/product/media/audio/ui/audio_initiate.ogg`/`audio_end.ogg` (owner
     heard both pulled from the device: "Neither of those is the chime sound"); Voice
     Access ruled out; app plays no audio, so the source is the on-device recognition
     stack (`com.google.android.tts`), not app code. Matches the owner's Unit 10
     first-attempt report (`mobile-platform-readiness/evidence/code-generation-qa.md`
     line 147) — recorded verbatim, NOT claimed as a regression; open morning-triage
     question against the BR-U10-43 expectation. Recorded in
     `evidence/alpha1-android-gate.md` rows 4 and 20 and annotated in
     `evidence/android-device-pass.md`.
  4. **RESOLVED — RATIFIED (James Petersen, 2026-12-03, in-session):** export-compliance
     exemption of the gotrue transitive `dart_jsonwebtoken`+`pointycastle` JWT path
     stands; `ITSAppUsesNonExemptEncryption=false` stays. The only remainder is the
     routine Part 1 D first-upload confirmation (no "Missing Compliance" in TestFlight).
  5. **RESOLVED — owner-side gates DONE 2026-12-06:** iOS physical-iPhone gate
     (IOS-05) passed and recorded (`evidence/alpha1-ios-gate.md`); checklist 1D row 5
     verified (no "Missing Compliance" badge); Part 1 D rows 1–4 and Part 3 delivery
     complete. **Alpha 1 DECLARED for both platforms.** Only the merge decision and the
     macOS CI re-run remain owner-side.
- **Owner answers on file (do not re-ask):** F1 `TEAM_ID = 6RFWZWPM8H` (committed by
  the run); F3 "answer accurately" (config Owner-answered decisions 2 — executed, with
  the ratification row above); quiet room tonight; Pixel 6 attached, swipe-unlock.
- **Device end state:** Pixel 6 restored and verified (mic granted USER_SET,
  screen_off_timeout 1800000, airplane off, stayon false, home screen, store provenance
  intact). iPhone 17 Simulator booted then shut down (found state). No zip_broadcast
  processes left. `caffeinate` for the run session stopped at handoff.
- **Last updated:** 2026-12-06T20:25Z — **run COMPLETED**: PR #53 merged as `61647e7`
  by owner instruction, branches pruned (remote + local), Alpha 1 declared,
  CI green, all owner-queue items closed except post-merge issue triage (#58/#59).
  Pixel 6 state unchanged from the 2026-12-03 restore; iPhone carries TestFlight
  build 3 and works (owner).

## Milestones

- [x] **Step 0** — preconditions + commit config and this report.
- [x] **M-A** — kickoff hygiene (issue #47).
- [x] **M-B** — Alpha 1 Android QA on the Play-internal build (issue #48).
- [x] **M-C** — Zip Broadcast macOS smoke (issue #49).
- [x] **M-D** — Group F iOS prep (issue #50). Reviewer APPROVE-WITH-NITS (round 1/3); nits applied; `b3983bc`.
- [x] **M-E** — open PR, CI, CodeRabbit round (issue #51). PR #53; CI green except the macOS eviction blocker (see BLOCKED); CodeRabbit single pass skipped at the 111-file cap; `code/unit11-pr.md`.
- [x] **M-F** — Documentation Refinement (issue #52). Pre-approved scope only; reviewer APPROVE-WITH-NITS (round 1/3); `b4b4ed9`.

## Results (orchestrator fills)

- **Step 0** — all preconditions verified (config/report/issues committed `d7b7da1`).
- **M-A** — three commits (`0924a44` `f53232e` `b3be306`); merge of `origin/develop`
  `0c2af64` with the audit.md timestamp-order conflict resolution (entries verbatim);
  gates green on the merged tree.
- **M-B** — Alpha 1 Android QA on the Play-internal store build, adb-only: no FAILs;
  gate row PASS (recognised text on screen, 2 segments, `en-CA` 16/16, no SnackBar/toast,
  app flows only); log hygiene 0 spoken-content matches in app lines over 106,957 lines;
  phone restored + verified. Owner voice call overlapped part of the pass — assessed
  uncontaminating by counts (observation 2). `094158b`.
- **M-C** — `flutter build macos --debug` PASS; one fake-engine session start/render/stop
  clean, 0 ErrorWidget, empty runtime-error stream; all processes killed. `abfa514`.
- **M-D** — F2 scene adoption real (verified + iPhone 17 Simulator render); F3 all crypto
  deps exempt -> `ITSAppUsesNonExemptEncryption=false` (with NEEDS JAMES ratification row);
  F1 `DEVELOPMENT_TEAM 6RFWZWPM8H` Runner Debug+Release only; checklist pre-staged;
  reviewer APPROVE-WITH-NITS; gates + `ios --no-codesign` green. `b3983bc`.
- **M-E** — pushed once; PR #53 with the config body spec; CI green except macOS
  runner-eviction blocker; CodeRabbit one pass (skipped at file cap). `code/unit11-pr.md`.
- **M-F** — `docs/RELEASING.md` + PLATFORM_SETUP floor/pin + RIVERPOD_CONVENTIONS
  Riverpod 3 + AGENTS.md Current Scope (single hunk) + aidlc-state outcome; reviewer
  APPROVE-WITH-NITS. `b4b4ed9`.

## Owner morning queue (from the config; results recorded here)

1. Sound checks B3/B5/B9 chimes on the Play build (human ears).
2. Checklist 1D (bundle ID, ASC record, TestFlight group; Xcode must be signed in with
   the developer Apple ID — developer.apple.com sign-in ≠ Xcode sign-in; the Apple
   Development certificate is created by Xcode on demand, no manual hunt).
3. F4: `flutter build ipa` N=2 per Part 3, Validate/Distribute, TestFlight internal.
4. iOS gate session on a physical iPhone → Alpha 1 declared (IOS-05). Pending until then.
5. Merge the PR (human decision).

## BLOCKED log (verbatim, oldest first)

- 2026-12-03T18:30:40Z — CodeRabbit single pass returned: "Review skipped: 111 files
  exceed the limit of 100." Deterministic for the full-branch diff; not re-requested
  (one-pass cap). Mitigation: local reviewer subagents for M-D and M-F, both
  APPROVE-WITH-NITS round 1 of cap 3.
- 2026-12-03T19:28Z — CI_GREEN on head `b4b4ed9`: macOS (zip_broadcast) job cancelled by
  the runner twice (attempt 1 at 15m02s; the one authorized re-run cancelled again at
  ~15 min; job timeout 20 min — GitHub-side cancellations, not build failures). Commit
  diff `0676ebc..b4b4ed9` is docs-only (5 files); the identical job PASSED 7m42s on
  `0676ebc` (run 47172106335). Per the one-re-run rule the run stopped retrying and
  handed the re-run to the owner.
- NEEDS JAMES (sound) — B3/B5/B9 chimes on the Play build (M-B evidence rows 4 and 20).
- NEEDS JAMES (ratification) — export-compliance exemption of the gotrue transitive
  `dart_jsonwebtoken`+`pointycastle` JWT path versus decision 2's literal catch-all
  (`evidence/group-f-ios-prep.md`, checklist Part 1 D). **RESOLVED 2026-12-03T20:05:55Z —
  ratified by James Petersen in-session; exemption stands, key stays.**
