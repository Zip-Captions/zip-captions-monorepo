# Session Protocol — Project Override

**Purpose**: Reduce token overhead at session start by loading documentation only when
it is needed.

---

## Rule 1: Lean Session Resume

When `aidlc-state.md` exists and shows a specific in-progress unit and stage:

**Load immediately:**
- `aidlc-docs/aidlc-state.md`
- The current unit's handoff summaries (see `construction/stage-handoff.md`)
- The current stage's documentation page (see `../approach.md`)

Load other AI-DLC pages only when the situation requires them.

**Load when the current stage makes them applicable:**
- Extension rule files (security-baseline, property-based-testing) — load at the first
  stage where they impose constraints (Functional Design or NFR Requirements), then
  keep in context for all subsequent stages in the unit.

---

## Rule 2: Vault-First Codebase Orientation

Before reading any source file or `docs/` document to understand a component:

1. Check whether `~/Documents/ai-dlc-vault/_vault_index.md` has been read this session.
   If not, read it now using the `obsidian-mcp` `read_note` tool.
2. Find and read the vault note for the relevant package or file using `search_notes`
   (keyword search), `search_by_tag` (e.g. `dart`, `directory`, `documentation`),
   or `read_note` (direct path lookup).
3. Only open the source file directly when making changes or when the vault note
   does not answer the specific question.

This rule does not apply when the file has been modified in the current session or in
the most recent PR — for recently changed files, prefer the source.
