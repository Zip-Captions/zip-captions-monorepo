# Unit 11 — PR record (M-E)

**PR:** #53 — https://github.com/Zip-Captions/zip-captions-monorepo/pull/53
**Base:** `develop` (`532a315`, PR #46). **Head:** `feature/internal-alpha-distribution` @ `b4b4ed9` (squash-merge style; the orchestrator opened the PR and never merges).
**Title:** `Unit 11: Internal Alpha Distribution (S-22, Alpha 1 gate)`. **Footer:** `Closes #47 #48 #49 #50 #51 #52` (all six issues verified open at PR creation).

## Commits (this branch, post-`1c4d596`)

| SHA | Subject |
|---|---|
| `d7b7da1` | chore(agent): Unit 11 completion overnight run configuration and issue drafts |
| `0924a44` | ci: scope desktop build-verify jobs to zip_broadcast |
| `f53232e` | docs(agents): overnight run trigger and compaction protocol |
| `b3be306` | docs(aidlc): Unit 11 records — build 1, toolchain migration, checklist |
| `0c2af64` | Merge remote-tracking branch 'origin/develop' (audit.md conflict resolved by timestamp order, entries verbatim) |
| `094158b` | test(zip_captions): Alpha 1 Android gate evidence on the Play-internal build |
| `abfa514` | test(zip_broadcast): macOS smoke on the migrated toolchain |
| `b3983bc` | feat(zip_captions): iOS alpha signing and compliance prep (Group F) |
| `96c8152`, `0676ebc` | docs(aidlc): report state commits |
| `b4b4ed9` | docs: Unit 11 documentation refinement |

## CI (Build Verify + CI on head `b4b4ed9`)

| Job | Result | Note |
|---|---|---|
| Analyze & Test | SUCCESS | |
| Android APK (debug) | SUCCESS | |
| iOS (no codesign) | SUCCESS | |
| Windows (zip_broadcast) | SUCCESS | |
| Linux (zip_broadcast) | SUCCESS | |
| macOS (zip_broadcast) | **BLOCKED — runner eviction x2** | Attempt 1 cancelled at 15m02s; the one authorized re-run (attempt 2, `gh run rerun --failed`) cancelled again at ~15 min. Job timeout is 20 min (workflow) — these are GitHub-hosted runner cancellations, not build failures. The `b4b4ed9..0676ebc` diff is docs-only (5 files: AGENTS.md, aidlc-state.md, three `docs/` files) and the same macOS job PASSED 7m42s on `0676ebc` (run 47172106335). Per CI_GREEN rule (one re-run, still red = hard blocker) no third attempt was taken. **Owner action: re-run the macOS job from the Actions UI; expect green on the same inputs.** |

Local gates (orchestrator re-run on final tree): `dart analyze --fatal-infos` clean x3; `flutter test` 1326+5 / 447 / 195 at baseline; `flutter build ios --no-codesign` OK; `flutter build macos --debug` OK.

## CodeRabbit

Requested ONCE at 2026-12-03T18:30:33Z (`@coderabbitai review`), per the run config (single pass, never a second). Response 18:30:40Z, verbatim: "Review skipped: 111 files exceed the limit of 100." Deterministic (full-branch diff incl. `aidlc-docs/` records); not re-requested. The two local reviewer subagents covered the code-touching milestones instead:

- **M-D Group F diff review:** APPROVE-WITH-NITS (round 1 of cap 3). 0 blocker/major. F3 gotrue/pointycastle exemption flagged approve-with-ratification → NEEDS JAMES row in `evidence/group-f-ios-prep.md` + checklist Part 1 D. All citation nits applied.
- **M-F documentation-refinement diff review:** APPROVE-WITH-NITS (round 1 of cap 3). 0 blocker/major. Scope, secret-value and fidelity gates pass; two minors + two nits applied (third `noProviderRetry` root, Parts 2-to-4 wording, recogniser spelling, FLUTTER_VERSION sentence).

## Attestation

No signed `.aab` or `.ipa` is in the repository or any artifact of the run; no signing step was ever executed (P-03). Release records: `../infrastructure-design/release-log.md`.

## Handoff state

Alpha 1 NOT declared — pending the owner's physical-iPhone TestFlight gate session (NFR-U11-IOS-05). Owner morning queue (see PR body + report): sound checks B3/B5/B9 (NEEDS JAMES); checklist 1D (Xcode account sign-in; F1 team ID committed); Part 3 `flutter build ipa` N=2 + TestFlight (with the export-compliance ratification row); iOS gate session; macOS CI re-run; merge decision.
