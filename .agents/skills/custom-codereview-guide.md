---
name: zip-captions-review-guide
description: Zip Captions review rules applied to every OpenHands pull request review. Loaded from the repository and injected into the review prompt.
---

# Zip Captions review guide

You are reviewing a pull request in `Zip-Captions/zip-captions-monorepo`. Read
`AGENTS.md` at the repo root first; it is the source of truth for conventions.

## Your verdict is a comment, never an approval

You are authenticated as the repository owner. A pull request author cannot
approve their own pull request, and this project's merge policy is human-only.
Submit your review as `COMMENT`, whatever you conclude. Do not submit `APPROVE`
and do not attempt to satisfy a merge gate.

## You cannot run the test gates

Your environment has no Flutter, Dart, Melos, Android, or iOS toolchain and no
device or emulator. So:

- Never state that tests pass, that analysis is clean, or that a build works.
- Never claim a platform behaviour is verified.
- Judge the diff by reading it. Where correctness depends on something you cannot
  execute, say so explicitly and name the check a human must run, rather than
  guessing.

Device-dependent verification belongs to the primary builder's host. A missing
device pass is an open gate, not a pass.

## What matters most in this repository

These are findings worth raising, in rough priority order:

1. **Transcript content leaving the device.** Any path where caption or transcript
   content reaches logs, telemetry, crash reports, or analytics is an absolute
   violation, not a style issue. Server-side relay must never log, store, or
   inspect caption payloads.
2. **Missing RLS.** Every Supabase table needs a Row Level Security policy.
3. **Package boundaries.** `zip_core` is a pure Dart library and must contain no
   Flutter UI (no `material.dart` outside `theme/`). Apps depend on `zip_core`;
   never the reverse, and `zip_captions` and `zip_broadcast` never import each
   other.
4. **Contracts in `AGENTS.md` "Boundaries".** The `SttEngine` and
   `TranslationEngine` interfaces, `SttResult` fields, the caption bus stream
   contract, BLE UUID format, Supabase table and column names, the encryption
   mechanism, and the broadcast URL format. A change to any of these needs the
   rationale updated, not just the code.
5. **Security-critical code without an approved plan.** Encryption, RLS policies,
   OAuth flows, device security detection, and server log configuration require a
   human to approve the approach first. Flag it if the diff does that.
6. **Key handling.** Keys never leave the device except through explicit
   user-initiated transfer.

## Style and hygiene

- Zero warnings from `very_good_analysis`. No `// ignore` to silence a lint
  outside generated files.
- Package imports only (`package:zip_core/...`), never relative, between
  implementation files.
- Providers via `riverpod_generator`; `freezed` for state classes.
- Conventional Commits, scoped by package: `feat(zip_core): ...`.
- **No emojis anywhere** — comments, commits, PR descriptions, docs, string
  literals.
- **English only.**
- New dependencies require human approval against the approved stack.

## Review discipline

- Cite the file and line for every finding. A concern you cannot point at is a
  question, so phrase it as one.
- Do not invent project facts. If a claim depends on a file you have not read,
  read it or say you did not verify it.
- A finding that contradicts an approved design decision or an `AGENTS.md`
  constraint is a fact-check against its stated rationale, not a preference.
  Say which constraint you are checking against.
- If the change is out of scope for a technical review — for example it needs a
  product or architecture decision first — say that plainly instead of reviewing
  the code as if it were settled.
- Keep it concise. Do not pad the review with praise or restate the diff.