# Unit 11a: Kickoff hygiene — commit pending changes, merge develop, green gates

**Milestone:** U11a of Unit 11 completion (`feature/internal-alpha-distribution`). Parent run config: `.agent/u11-completion-run-config.md` § M-A.
**Depends on:** nothing. **Blocks:** U11b–U11f.

## Context

Unit 11 Code Generation (Groups A–E + R) was approved 2026-11-01 at `1c4d596` on the
local, unpushed branch. The last run left 8 files uncommitted (the `build-verify.yml`
desktop-job scoping plus Unit 11 records) and `origin/develop` moved to `532a315`
(PR #46). Plan §4.7 requires merging develop into the branch before the PR.

## Scope

1. Commit the pending files exactly twice:
   - `ci: scope desktop build-verify jobs to zip_broadcast` → `.github/workflows/build-verify.yml`
   - `docs(aidlc): Unit 11 records — build 1, toolchain migration, checklist` → the 7 `aidlc-docs/` files listed in the run config's `prior state`.
2. `git merge origin/develop`. Conflicts in `aidlc-docs/audit.md` / `aidlc-state.md`: keep both sides in timestamp order, change no entry text, note the resolution in the ledger.
3. Gates per package: `dart analyze --fatal-infos` and `flutter test`, counts vs baseline (zip_core 1326 + 5 skipped, zip_captions 447, zip_broadcast 195).

## Out of scope

Any code change. `melos run test` cannot run non-interactively (no TTY) — run per package.

## Acceptance

- Two commits, staged by explicit path; tree clean except `opencode.json` and untracked `packages/zip_broadcast/android/`.
- Branch contains `origin/develop`.
- All three package gates green; ledger entry `next: M-B`.

## Blocked conditions

Red gate with no documented fix (base broken); `git status` showing files beyond the 8 known + `opencode.json` + untracked android dir.
