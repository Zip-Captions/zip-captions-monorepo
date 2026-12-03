# Unit 11e: Open the Unit 11 PR, CI green, one CodeRabbit round

**Milestone:** U11e of Unit 11 completion. Parent run config: `.agent/u11-completion-run-config.md` § M-E.
**Depends on:** U11b, U11c, U11d (b is a soft dep — the PR body cites the evidence path;
a BLOCKED U11b records that honestly rather than blocking this). **Blocks:** U11f (rides
the same PR).

## Context

Branch `feature/internal-alpha-distribution` is local-only. Plan §4.7 and AGENTS.md
require one PR to `develop`, opened before the next unit, with CodeRabbit applied per
`.coderabbit.yaml`. This is the run's only branch push and its only PR.

## Scope

1. `git push -u origin feature/internal-alpha-distribution` (first and only push;
   never `--force`).
2. `gh pr create --base develop --title "Unit 11: Internal Alpha Distribution (S-22, Alpha 1 gate)"`.
   Body must carry: milestones complete + per-package gate output (analyze clean; test
   counts vs baseline); evidence paths (`evidence/android-device-pass.md`,
   `evidence/alpha1-android-gate.md`, `evidence/macos-smoke-zb.md`); Group F state;
   the **owner-morning queue** (sound B3/B5/B9, checklist 1D + F1-if-blocked, Part 3
   build N=2 + TestFlight + iOS gate `pending` per IOS-05); the attestation
   "no signed `.aab`/`.ipa` is in the repository or any artifact"; `release-log.md` pointer.
3. Poll CI to terminal. `gh run view --log-failed` on failures. Environment-only flake
   → exactly one `gh run rerun --failed`. Anything else → fix subagent, ≤3 rounds.
4. CodeRabbit once: `gh pr comment <n> --body "@coderabbitai review"`, 45-minute wait.
   Findings → fix rounds (outside the local cap). **Never a second pass** (repo has hit
   the one-review-per-hour limit). `aidlc-docs/**` is path-filtered out of CodeRabbit
   by `.coderabbit.yaml` — expected, not a failure.

## Out of scope / never

Merging (human decision). Committing `opencode.json` or untracked `packages/zip_broadcast/android/`.

## Acceptance

PR open against `develop`, CI green, CodeRabbit addressed (or `CODERABBIT: unavailable`
recorded after 45 min), `code/unit11-pr.md` + ledger `next: OWNER REVIEW`.

## Blocked conditions

CI red after 3 fix rounds (report `--log-failed`); merge conflict at push (develop moved
mid-run — re-run U11a merge step, resolve as U11a, then retry).
