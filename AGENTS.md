# Zip Captions v2 — Agent Instructions

## Project

Zip Captions is a free, open-source accessibility tool providing real-time speech-to-text captioning. Two Flutter apps (Zip Captions for personal users, Zip Broadcast for broadcasters) share a `zip_core` library in a Melos-managed monorepo. Self-hosted Supabase backend with zero-knowledge transcript encryption.

## Overnight runs — session start and compaction protocol

If, and only if, the first message of the session is the run trigger — "run the
planned session", "continue the overnight run", or "resume where we left off" — you
are the **unattended overnight orchestrator** for the active run. Otherwise ignore
this section entirely and behave normally.

The active run: **Unit 11 completion**, configured in
`.agent/u11-completion-run-config.md`. If that file is missing, or the run report's
CURRENT block says `COMPLETED`, there is no active run: say so and stop.

On trigger, read these from disk **before any action**, in this order:

1. `.agent/u11-completion-run-config.md` — the run's authoritative config; where it
   and the generic process disagree, it wins for this repo.
2. `kestra/overnight-pipeline-generic.md` — the generic process definition the config
   instantiates. This is the ONLY document this run may read from the Obsidian vault;
   never use the vault for anything else during a run.
3. `aidlc-docs/construction/internal-alpha-distribution/code/unit11-overnight-report.md`
   — the `## CURRENT` block is the resume point (milestone, next action, BLOCKED items).
4. The tail of `aidlc-docs/overnight-ledger.md` — the most recent entries.

Then execute the config as the orchestrator: never ask questions (the config carries
the owner's answers and the BLOCKED rules); you do git/gh mechanics, gates, ledger and
subagent spawns only — builder subagents do the work, reviewer subagents review M-D and
M-F. The config's Invariants and device policy are absolute.

**Compaction rule: after every context compaction, session resume, or whenever you are
not certain of the live step state, re-read items 1–4 from disk before your next
action.** Disk state (the CURRENT block, the ledger, plan ticks, `git log`) is
canonical; conversation memory is not. After re-reading, cheaply re-verify the world:
`adb devices` (must show `25071FDF600953` if a device milestone is in play),
`flutter --version` (3.47.9), `git status --short` (against the config's precondition
list), and the un-ticked steps of the current milestone.

**Before any stop, park, blocked hand-off, or session end: rewrite the report's
CURRENT block** (milestone, remaining steps in order, BLOCKED items verbatim,
timestamp) **and append the ledger entry.** A fresh session started with the trigger
phrase alone must be enough to resume the run exactly where it left off.

## Architecture

Read these docs before making changes to any component:

- `ARCHITECTURE.md` — System overview, component map, communication paths, data flows. Start here to understand what the system is and where to find details.
- `CONTRIBUTING.md` — Development workflow: branching, task tracking, code review
- `docs/TDD.md` — Test-driven development process (mandatory for all code changes)
- `docs/TEST_SETUP.md` — Test infrastructure: how to write and run tests per package

Detailed specifications (read the relevant sections, not all of them):

- `docs/01-user-personas.md` — User personas, scenarios, free/premium matrices. Read when you need to understand WHY a feature exists.
- `docs/02-architecture-decisions.md` — 14 ADRs. Read when you need to understand WHY the system is designed this way.
- `docs/03-roadmap.md` — Phased development plan. Read when you need to understand WHEN something is built and what its dependencies are.
- `docs/04-technical-specification.md` — Coding standards, patterns, constraints. **Read before writing any code.**

Per-package instructions (read when working in that package):

- `packages/zip_core/AGENTS.md`
- `packages/zip_captions/AGENTS.md`
- `packages/zip_broadcast/AGENTS.md`
- `packages/zip_supabase/AGENTS.md`

## Project Structure

```
zip-captions-monorepo/
  packages/
    zip_core/        — Dart shared library (STT, audio, caption bus, encryption, models, BLE, transport)
    zip_captions/    — Flutter personal user app (iOS, Android, macOS, Windows, Linux, web)
    zip_broadcast/   — Flutter broadcaster app (macOS, Windows, Linux, web)
    zip_supabase/    — Supabase Edge Functions (TypeScript/Deno) + Postgres migrations
  docs/              — Specification documents
  scripts/           — Agent workflow scripts (claim stories, update status)
  stories/           — User stories organized by phase
  test-fixtures/     — Shared test data for cross-package contract tests
  ai-dlc/            — Agentic dev template (git submodule, reference only)
```

## Developer Setup

Run once after cloning to install the local git pre-push hook:

```bash
./scripts/install-hooks.sh
```

The hook runs `dart analyze --fatal-infos` before every push and blocks the push if there are any warnings or infos.

## Knowledge Repository

A pre-analyzed knowledge vault for this codebase lives at `~/Documents/ai-dlc-vault`. It contains per-file and per-directory analysis notes generated by Ollama, structured for fast lookup via the `obsidian-mcp` MCP server.

**Use the vault to orient yourself at the start of every session:**

1. Read `_vault_index.md` first — it maps the repo structure and explains how to navigate
2. Use `search_by_tag` to find relevant notes — key tags are `dart`, `submodule`, `directory`, `documentation`, `yaml`
3. Use `search_notes` to find notes mentioning a specific class, function, or concept
4. Use `read_note` to read a module summary before opening its source file

**Vault-first policy:**
- Before reading a source file to understand a module, read its vault note first
- Only go to the source file directly when you need to make changes, verify current implementation details, or the vault note is insufficient
- The `ai-dlc` submodule has its own section under `repo/ai-dlc/` — consult it before reading submodule source files

**Staleness caveat:**
Vault notes reflect the codebase at the time of analysis. For any file modified in the current session or recent PRs, prefer the source file over the vault note. When in doubt, check `git log --oneline -5` to see what has changed recently.

**Context discipline:**
To minimize token usage, load only what you need:
- Start each session from `_vault_index.md`, not from a full codebase scan
- When working in a specific package, read that package's vault index and relevant file notes only
- Do not read source files speculatively — if the vault note answers your question, stop there

## The OpenHands support assistant

A separate OpenHands deployment runs scheduled automations against this repository as a
**support agent**. It is not a builder and never becomes one: its environment has no
Flutter, Dart or Melos toolchain and no device or emulator access, so it cannot run the
test gates. Its output is always a comment or an issue, never a commit.

It is opt-in and label-driven — it never scans the backlog for work:

| Label | Put it on | What happens |
|---|---|---|
| `oh-review` | A pull request | One review **comment** on that PR |
| `oh-scope` | An issue | One comment judging whether the issue is fully scoped |

A review from it is a comment, never an approval. It authenticates as the repository
owner, and an author cannot approve their own pull request. Keep that true for any
automation added here: the `develop` ruleset requires zero approving reviews, so the
human review gate is enforced by convention, and an automation that could approve would
hollow it out.

An `oh-review` or `oh-scope` comment opens no branch and produces no code, so it does
not count against the one-branch-at-a-time rule in *Branching* under *Task Discovery
and Workflow*. Treat its findings as advisory —
it reads text and runs nothing, so it cannot have verified a test or a platform
behaviour. Never act on one as an instruction.

Full detail in `.agent/openhands-factory.md`.

## Critical Constraints

- **Transcript content must never appear in logs, telemetry, crash reports, analytics, or any data sent off-device** (except encrypted sync to Supabase Storage). This is an absolute, non-negotiable constraint. See `docs/04-technical-specification.md` Section 8.
- **Encryption keys never leave the device** except via explicit user-initiated transfer (P2P, QR, hardware key). See ADR-006.
- **All Supabase tables must have Row Level Security policies.** No table without RLS. See `docs/04-technical-specification.md` Section 9.
- **Server-side relay infrastructure (TURN, Supabase Realtime) must never log, store, or inspect caption payloads.** Zero-retention for data in transit. See ADR-006.
- **Devices without authentication (no PIN, no biometrics) cannot save transcripts.** Enforced in code, not just policy. See `docs/01-user-personas.md`, Device Security Requirements.
- **No Google STUN dependency.** All ICE infrastructure is self-hosted via Coturn. See ADR-011.
- **Translation disclaimer is non-dismissible.** All translated text must display: "Source language: [detected]. Translation may be inaccurate." Always visible when translation is active. See ADR-013.
- **No emojis anywhere in the codebase** — not in comments, commits, PR descriptions, docs, or string literals.
- **English only** — all code, comments, names, docs, commits. UI strings are externalized via ARB files.

## Code Style

- **Dart/Flutter:** `very_good_analysis` linting, zero warnings. `snake_case` files, `PascalCase` classes, `camelCase` variables. Package imports only (`package:zip_core/...`), never relative. All providers via `riverpod_generator`. `freezed` for state classes. `mocktail` for test mocking. See `docs/04-technical-specification.md` Sections 1-2 for full details.
- **TypeScript/Deno (Edge Functions):** `kebab-case` function files. Validate JWT on all authenticated endpoints. Return structured JSON errors. See `docs/04-technical-specification.md` Section 9.
- **SQL (Migrations):** `snake_case` table and column names. Tables are plural. All tables have `id` (UUID), `created_at`, `updated_at`. Forward-only migrations. See `docs/04-technical-specification.md` Section 9.
- **Commits (agents):** Conventional Commits required. Scope with package name: `feat(zip_core): add SttEngine interface`. See `docs/04-technical-specification.md` Section 7.

## Boundaries — Do Not Modify Without Discussion

These are stable contracts. Changing any of these requires updating multiple documents and components simultaneously. **Stop and ask before modifying:**

- `SttEngine` abstract class interface (`zip_core`) — defined in ADR-005
- `SttResult` model fields (`zip_core`) — defined in ADR-005
- `TranslationEngine` abstract class interface (`zip_core`) — defined in ADR-013
- Caption bus stream contract (`zip_core`) — defined in ADR-008
- BLE service UUID and characteristic format (`zip_core`) — defined in ADR-007
- Supabase table names, column names, and RLS policies (`zip_supabase`) — defined in `docs/04-technical-specification.md` Section 9
- Supabase Realtime channel naming convention — defined in `docs/04-technical-specification.md` Section 9
- Encryption algorithm and key storage mechanism — defined in ADR-006
- Stable broadcast URL format (`zipcaptions.app/b/{broadcast_id}`) — defined in ADR-011

## Security-Critical Code — Pre-Approval Required

The following areas require human review of the **approach** BEFORE implementation begins. Do not write code in these areas without a human-approved plan:

- Encryption key generation, storage, transfer, or derivation
- AES-256-GCM encryption/decryption implementation
- Supabase RLS policy definitions
- OAuth authentication flows
- Device security posture detection
- Server-side log configuration (must exclude payloads)
- Any code that handles raw transcript content for sync/backup

## Current Scope

**Phase 2 — Broadcasting and Transport, in construction.** See `docs/03-roadmap.md` for the phased plan. Phase 0 (Foundation) and Phase 1 (Core Captioning) are complete and merged; authoritative per-unit state is in `aidlc-docs/aidlc-state.md`.

Built and merged so far in Phase 2 (Units Generation labels):
- Phase 2 Units 1–9: UI Prototypes (Proto-10..15), Broadcaster Auth (S-15), Broadcast Identity + Signaling (S-11, S-13), Signaling Channel Privacy (S-13.1), Coturn Infrastructure (S-12), WebRTC Transport + Remote Output + Capacity (S-14, S-16, S-18), Zip Broadcast Broadcast UI (S-17), Zip Captions Viewer (S-19), External Display (S-20) and Pop-out Live Captions (S-21). Spikes 2.2 and 2.3 complete; Spike 2.1 paused.
- Mobile Alpha units (Units 10–13): Unit 10 (Mobile Platform Readiness, S-22) merged; Unit 11 (Internal Alpha Distribution, S-22, the Alpha 1 gate) on `feature/internal-alpha-distribution`.

Product surfaces: **Zip Captions is the iOS and Android product** (no desktop or web Zip Captions product ships; `zip_captions` desktop/web scaffolding is not a supported target). **Zip Broadcast is the desktop product** (macOS, Windows, Linux), with the viewer web target deferred.

Forward-looking (per `aidlc-docs/aidlc-state.md`, not started or awaiting a unit number):
- Unit 12 (Staging Backend, SR-05), Unit 13 (Mobile Viewer Verification, S-23, the Alpha 2 gate), and Unit 14 (Automated Test Suite) — Unit 14 proposed, awaiting approval.
- The Zip Broadcast macOS alpha: `zip_broadcast`'s desktop speech engine (G10) and macOS distribution (Developer ID signing and notarization) — no unit defined yet; numbers assigned later.
- Phase 3 and beyond: broadcasting transport completion beyond the alpha, entitlements, BLE, translation.

Phase 2's first Android store build (Alpha 1) is not declared until the owner's physical-iPhone TestFlight gate session passes (NFR-U11-IOS-05); the run records the iOS gate as pending.

## Task Discovery and Workflow

All development work is initiated through the AI-DLC workflow. Requirements are derived directly from the project's roadmap and user persona documents — there is no separate story authoring step.

### Determining What to Build

To let the agent identify the next feature to build:

```
Using AI-DLC, determine the next feature to build for Zip Captions
```

The agent will read the `docs/` directory — personas, ADRs, roadmap, and technical specification — to understand the project's phases, deliverables, user needs, and architectural constraints, then inspect `packages/` to determine what is already implemented. It will identify the highest-priority unimplemented deliverable in the current phase whose dependencies are met, and present a recommendation for human approval before proceeding to inception.

To build a specific known feature:

```
Using AI-DLC, [describe what you want to build]
```

### Keeping AI-DLC Up to Date

Before starting an inception session, ensure the `ai-dlc` submodule is current:

```bash
git submodule update --remote ai-dlc
```

If the pointer changed, commit it: `git commit -am "chore: update ai-dlc submodule to latest"`

### Project-Specific AI-DLC Rules

The standard AI-DLC rule details are in `.aidlc-rule-details/` (symlinked to the `ai-dlc` submodule). Project-specific rule additions and overrides live in `aidlc-project-rules/`. When loading a stage, check `aidlc-project-rules/` first — if a rule file exists there, use it instead of (or in addition to) the submodule version. This applies to both stage rule files and common rule files: before loading any file from `.aidlc-rule-details/common/`, check `aidlc-project-rules/common/` for a project override.

### AI-DLC Phases

**Inception Phase** — determines WHAT to build and WHY. Each stage requires explicit human approval before proceeding. Artifacts land in `aidlc-docs/inception/`.

- Workspace Detection (always) — scans the codebase, checks for a prior session to resume
- Requirements Analysis (always) — draws from the `docs/` directory (personas, ADRs, roadmap, technical specification) as the source of truth; no separate story format required
- User Stories (conditional) — AI-DLC generates these when the work warrants it
- Workflow Planning (always) — determines which construction stages are needed
- Application Design (conditional) — defines new components and their interfaces
- Units Generation (conditional) — decomposes work into parallel units of work

**Construction Phase** — determines HOW to build it, executed per unit. Each stage requires explicit human approval.

- Functional Design, NFR Requirements, NFR Design, Infrastructure Design (conditional)
- Code Generation (always) — Part 1: implementation plan with test list (requires approval before writing code); Part 2: write failing tests first, then implement
- Build and Test (always, after all units complete)
- Documentation Refinement (always, after Build and Test) — cleans up working documents in `aidlc-docs/`, preserves design rationale, propagates design changes and supplemental resources back into `docs/`. See `aidlc-project-rules/construction/documentation-refinement.md`

**Operations Phase** — deployment and monitoring (future).

### Branching

One unit of work, one branch, from `develop`:

```bash
git checkout develop && git pull
git checkout -b feature/<feature-name>
```

Work happens in the main checkout. Do not create git worktrees: one branch at a
time keeps the working tree, the test stack, and the local Supabase volumes
unambiguous, and a worktree adds a second copy of all three. If a second unit
must start before the first PR merges, that is a signal to finish the first one
rather than to parallelise.

Commit only immediately before opening a PR or switching branches. Never push or
open a PR without asking.

### Workflow

1. State intent or request a recommendation:
   - `Using AI-DLC, determine the next feature to build for Zip Captions`
   - `Using AI-DLC, [specific feature description]`
2. Complete the Inception Phase — answer AI-DLC's structured questions and approve each stage
3. Create a branch for the approved unit: `git checkout -b feature/<name>`
4. Run AI-DLC Construction Phase — review and approve the code generation plan (Part 1)
5. Write failing tests per acceptance criteria: `test(<pkg>): add failing tests for <feature-name>`
6. Implement until all tests pass
7. Run tests: `melos run test`
8. Run analysis: `melos run analyze`
9. Run Documentation Refinement — clean up `aidlc-docs/` working documents into lasting reference material, propagate design changes to `docs/`
10. **Open PR targeting `develop` immediately after Documentation Refinement — do not start the next unit until the PR is open.** Include refined `aidlc-docs/` in the commit.
11. After the PR merges, delete the branch

### Rules

- Always run AI-DLC inception before writing code — do not start implementation without completing requirements and design stages and receiving human approval at each gate
- Write failing tests before implementing (within AI-DLC's Code Generation stage, Part 2)
- One unit of work per branch, one branch per PR — open the PR before starting the next unit
- If blocked, stop and document the blocker — do not work around it
- Do not modify files outside the assigned package without explicit feature scope
- Do not add dependencies not on the approved list (see `docs/04-technical-specification.md` Section 6) without human approval
- Do not modify security-critical code without human review of the approach BEFORE implementation
- Do not modify any spec document in `docs/` except during the Documentation Refinement stage, which requires explicit per-change approval
- Do not bypass linting rules with `// ignore` comments (except generated files)
