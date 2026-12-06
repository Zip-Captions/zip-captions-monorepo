# Unit 11c: Zip Broadcast macOS smoke on the migrated toolchain

**Milestone:** U11c of Unit 11 completion. Parent run config: `.agent/u11-completion-run-config.md` § M-C.
**Depends on:** U11a. **Blocks:** U11e.

## Context

Group R (riverpod 3 / freezed 4 / drift 2.35 / `sqlite3` 3 with build hooks) changed
every package. Plan §4.6 requires one smoke run of Zip Broadcast on macOS because of
that — Zip Captions itself ships on iOS/Android only (corrected 2026-11-01), its
macOS target is CI-compile-only. The desktop app registers the debug fake engine only
(G10, Backlog: no real desktop recogniser yet) — that is expected, not a FAIL.

## Scope

1. `cd packages/zip_broadcast && flutter build macos --debug` (compile gate).
2. Launch the debug build; `flutter-agent-lens` or `flutter run -d macos` allowed
   (debug only). Start one captioning session with the fake engine, confirm caption
   text renders, stop, confirm clean return. No red screen, no unhandled provider
   errors (watch for `ProviderException`/`UnmountedRefException` — B-R1/B-R4
   regressions would surface here).
3. Screenshot to the session scratchpad (never the repo). Kill every process started.

## Deliverables

- `aidlc-docs/construction/internal-alpha-distribution/evidence/macos-smoke-zb.md`.
- One commit: `test(zip_broadcast): macOS smoke on the migrated toolchain`.

## Acceptance

Build compiles; session starts and stops; no crash lines in the log; evidence
committed; ledger `next: M-D`.

## Blocked conditions

Fake-engine or toolchain crash with a fix that would change behaviour → record output
verbatim, continue to U11d.
