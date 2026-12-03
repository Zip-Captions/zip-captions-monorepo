# Unit 11f: Documentation Refinement — RELEASING, PLATFORM_SETUP, RIVERPOD_CONVENTIONS, AGENTS.md scope

**Milestone:** U11f of Unit 11 completion. Parent run config: `.agent/u11-completion-run-config.md` § M-F.
**Depends on:** U11e (rides the same PR). **Blocks:** unit close-out (owner merge).

## Context

AI-DLC Documentation Refinement runs after Build and Test and propagates design
decisions into `docs/` — which AGENTS.md gates per change. The run config pre-approves
**exactly the list below** (`approved by: run configuration
(.agent/u11-completion-run-config.md, 2026-12-03) — subject to morning review`).
Anything else under `docs/` is a BLOCKED condition.

## Scope (the pre-approved list)

1. **Create `docs/RELEASING.md`** from
   `aidlc-docs/construction/internal-alpha-distribution/infrastructure-design/release-setup-checklist.md`
   Parts 2–3: per-release runbook (commit state, toolchain pin check, Dependabot +
   Flutter/Dart advisory checks, gates, build number = last `release-log.md` row + 1,
   `flutter build appbundle --release` / `build ipa`, upload, log row). Names variables
   and settings, **never values**.
2. **`docs/PLATFORM_SETUP.md`**: Android floor section — `minSdk = 33` captioning floor
   (Unit 10 Amendment 03 D-1); Flutter pin 3.47.9 (GHSA-frr6-h895-5pxp).
3. **`docs/RIVERPOD_CONVENTIONS.md`**: Riverpod 3 notes — `noProviderRetry` on every
   root scope (B-R1), provider-name strip pattern pinned per `build.yaml` (B-R3),
   `==`-filter and out-of-view-pause audit results (B-R2/B-R4,
   `unit11-summary.md` § B-R2/B-R4).
4. **`AGENTS.md` "Current Scope"**: replace the stale Phase 0 block with the current
   position (Phase 2 construction through Unit 11 + mobile alpha units; Zip Captions
   product = iOS and Android; desktop Zip Captions is CI-compile only). Keep every
   other byte of AGENTS.md identical.
5. **aidlc-docs tidy**: update `aidlc-state.md`'s Unit 11 entry to the run's outcome;
   working records under `construction/internal-alpha-distribution/` stay, rationale
   preserved; no deletions.

## Out of scope

Any other `docs/` file (roadmap changes are a separate owner decision, incl. marking
Phase 2 / mobile-alpha status). `pip-ux-parity.md`, `spikes/`, `packages/`.

## Acceptance

Reviewer subagent APPROVE on the docs diff; one commit `docs: Unit 11 documentation
refinement` on the PR branch; each of the four `docs/` changes traceable to its source
artifact (cite paths in the commit message body); ledger `next: OWNER REVIEW` final.
