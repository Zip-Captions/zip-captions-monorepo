# AI-DLC Approach

This project follows AI-DLC 2.0 as a written method. Nothing from AI-DLC is installed:
no hooks, command line tool, runtime, agent files or submodule. Agents read the
documentation and apply it by hand.

## Source

The `ai-dlc` library on the docs-mcp (grounded docs) server, indexed from
`awslabs/aidlc-workflows` `main`. Read pages with `read_page` (library `ai-dlc`) under
`https://github.com/awslabs/aidlc-workflows/blob/main/core/`:

| Need | Page |
|---|---|
| How every stage runs | `aidlc-common/protocols/stage-protocol.md` |
| A stage | `aidlc-common/stages/<phase>/<stage>.md` |
| Which stages run by default | `scopes/aidlc-classic.md` |

Read a stage page in full before running that stage, following the continuation hints
for long pages. If the server is unavailable, stop and say so; do not work from memory.

## What to take from the documentation, and what to ignore

Take the method: each stage's purpose, steps, questions, artifact content and approval
gate.

Ignore the machinery. The pages assume an installed engine. Skip every instruction to
run `aidlc` or `bun` commands, report to an engine, use directives, receipts, sensors,
hooks, guards or swarms, or read files under `{{HARNESS_DIR}}`. Where a page names an
agent role, take on that role yourself. Where it requires a recorded approval, ask the
human and log the answer in the audit file.

## Records

Keep the existing layout. Do not create an `aidlc/` workspace or move earlier records.

- State: `aidlc-docs/aidlc-state.md`
- Audit log: `aidlc-docs/audit.md` (append only)
- Inception artifacts: `aidlc-docs/inception/`
- Construction artifacts: `aidlc-docs/construction/<unit>/<stage>/`
- Plans and question files: `aidlc-docs/construction/plans/`

Where a stage page says `<record>/`, read `aidlc-docs/`.

## Stages

Every stage ends with explicit human approval.

- **Inception:** reverse-engineering, practices-discovery, requirements-analysis,
  user-stories, refined-mockups, domain-design, units-generation, contract-design,
  delivery-planning
- **Construction, per unit:** functional-design, nfr-requirements, nfr-design,
  infrastructure-design, code-generation
- **After all units:** build-and-test, then the project's
  [Documentation Refinement](construction/documentation-refinement.md)

Run a conditional stage only when the work warrants it. The ideation and operation
phases are not used.

Earlier records use version 1 names. Workflow Planning corresponds to
delivery-planning, and Application Design to domain-design and contract-design. A unit
already in progress keeps its approved stages and artifacts.

## Project rules

These apply on top of the documentation and win where they differ.

- [AGENTS.md](../AGENTS.md): constraints, boundaries, security pre-approval, branching
- [common/session-protocol.md](common/session-protocol.md)
- [common/review-contract.md](common/review-contract.md)
- [construction/stage-handoff.md](construction/stage-handoff.md)
- [construction/documentation-refinement.md](construction/documentation-refinement.md)
- [extensions/security-baseline.md](extensions/security-baseline.md): blocking
- [extensions/property-based-testing.md](extensions/property-based-testing.md): blocking

The two extension files are unchanged copies from AI-DLC version 1 (MIT No Attribution).
