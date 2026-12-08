# Contributing Guide

> How we work. For humans and AI agents alike.

**Last Updated:** 2026-12-07

---

## 1. Development Flow

Every piece of work begins with an AI-DLC inception session. Requirements come directly from the `docs/` directory — there is no separate story authoring step.

```
Intent / Roadmap Item --> AI-DLC Inception --> Approved Design --> Branch + Construction --> PR --> Merged
```

| Transition | Who | What happens |
|---|---|---|
| Intent --> Inception | Human or Agent | State intent (`Using AI-DLC, ...`) or ask agent to determine next feature; agent guides through requirements and design — human approves each phase gate |
| Inception --> Approved Design | **Human only** | Human approves the final inception stage (workflow plan, application design, units) |
| Approved Design --> Branch | Agent | Agent creates a feature branch for the unit in the main checkout |
| Branch --> Tests Written | Agent | Agent runs AI-DLC Construction Phase, gets human approval on code generation plan, writes failing tests, commits |
| Tests Written --> Implemented | Agent (autonomous) | Agent implements until all tests pass |
| Implemented --> PR Open | Agent | Agent opens the PR from the feature branch targeting `develop` |
| PR Open --> Merged | **Human only** | Human reviews and merges; branch deleted after merge |

**AI-DLC Inception is a collaborative phase** — the agent proposes, the human approves at each stage gate. **Construction is largely autonomous** once the code generation plan is approved, subject to the stop conditions in Section 7.

---

## 2. Working Environments

Two environments contribute to this repository, and they do different jobs.

| | Primary builder | Support assistant |
|---|---|---|
| Tool | Claude Code, as a VS Code extension | OpenHands, via a scheduled automation |
| Host | The owner's workstation | A separate OpenHands deployment |
| Has device access | Yes — physical Android and iOS devices, emulators, desktop builds | **No.** No Flutter, Dart, Melos or device toolchain |
| Writes code | Yes — implements units, runs the test gates | **No.** Never implements, never pushes a code change |
| Opens PRs | Yes | **No.** It comments and files issues only |
| Merges | Human only | **No.** It cannot merge, and is not configured to |

The support assistant runs in a container that cannot build this project. It therefore cannot run `melos run test`, `melos run analyze`, or any device or emulator check. Its output is always a review comment or an issue, never a commit. **The primary builder's test gates remain the only authority on whether work is done.**

Because the assistant has no device access, anything requiring a physical device, an emulator, or a running app stays with the primary builder and is recorded as a manual check.

### Support assistant lanes

The assistant is opt-in. It acts only when a human puts work in front of it with a label, and it never scans the whole backlog looking for work to do.

| Label | On | What the assistant does | Status |
|---|---|---|---|
| `oh-review` | A pull request | Posts one review comment on that PR | **Live** |
| `oh-scope` | An issue | Posts one comment judging whether the issue is fully scoped and actionable | **Not deployed** |

A weekly documentation drift audit was also designed, to file a single issue when public-facing docs contradict the code without editing them. **Not deployed.** Today exactly one lane is live, `oh-review`; the reason and the full lane list are in `.agent/openhands-factory.md`.

**A review is a comment, never an approval.** The assistant authenticates as the owner's account, and a pull request author cannot approve their own pull request. So its verdict is always published as a comment. This is deliberate: it keeps the human review gate real rather than letting automation stand in for it.

A human adds `oh-review` to request a review; the assistant removes that label once the review it completed has actually been published, and never adds one. It also never edits an issue body. To ask for another review of a head the assistant has already reviewed, comment on the pull request asking for one.

Full detail, including the interaction rules for Claude Code sessions, is in `.agent/openhands-factory.md`.

---

## 3. Branching

One unit of work, one branch, worked in the main checkout.

**Do not use git worktrees.** A worktree duplicates the working tree, the local
test stack and the Docker Supabase volumes, all of which share state — so a
second copy makes it ambiguous which one the running stack and its data belong
to. It also splits the one thing that most needs to be singular: the set of
uncommitted changes you are reasoning about.

One branch at a time follows from the same reasoning. If a second unit must
start before the first PR merges, that is a signal to finish the first unit
rather than to parallelise.

### Creating a Branch

After AI-DLC inception is approved, branch from an up-to-date `develop`:

```bash
git checkout develop && git pull
git checkout -b feature/<feature-name>
```

### Working on the Branch

```bash
melos bootstrap               # Install dependencies
# Run the AI-DLC construction phase here
melos run test                # Tests, analysis, and generation all work normally
melos run analyze
```

### Completing the Branch

Open the PR from the feature branch targeting `develop`, then after it merges:

```bash
git checkout develop
git pull
git branch -d feature/<feature-name>
```

### Listing Branches

```bash
git branch
```

### Naming Convention

Section 5's Gitflow table is the authority on branch names. The short version:

| Branch type | Pattern |
|---|---|
| Feature | `feature/<short-name>` |
| Spike | `spike/<spike-id>-<short-name>` |
| Bug fix | `fix/<description>` |
| Release | `release/v<version>` |
| Hotfix | `hotfix/<description>` |

The story id belongs in the PR description and the commit trail, not the branch name. That
is what every merged branch in this repository actually does — `feature/zip-captions-viewer`
for S-19, `feature/popout-live-captions` for S-21, `feature/mobile-platform-readiness` for
S-22 — and it is what keeps `git branch` readable: a `<story-id>-` prefix repeats information
the PR already carries, and story ids are assigned late enough that a branch would
otherwise be renamed mid-flight.

One branch at a time, in the main checkout. No worktrees.

### Dependencies Between Units

A unit can begin construction if all its dependencies are **fully defined** — their interfaces documented in the inception artifacts. Dependencies do not need to be implemented first; mock their interfaces based on the approved design.

---

## 4. AI-DLC Reference

The method is [AI-DLC 2.0](https://github.com/awslabs/aidlc-workflows), read as documentation from the `ai-dlc` library on the docs-mcp server. Nothing is installed or vendored apart from the project rules. See `aidlc-project-rules/approach.md`.

Refreshing the docs-mcp library changes the method that agents follow, so review upstream changes when you refresh it.

---

## 5. Branching Strategy (Gitflow)

| Branch | Purpose | Created from | Merges into |
|---|---|---|---|
| `main` | Stable, production-ready code. Protected. | — | — |
| `develop` | Integration branch. All feature work merges here. | `main` | `main` (via release) |
| `feature/<short-name>` | One story's work. The story id goes in the PR description, not the branch name. | `develop` | `develop` |
| `spike/<spike-id>-short-name` | Research/investigation. | `develop` | `develop` |
| `fix/<description>` | Bug fixes. | `develop` | `develop` |
| `release/v<version>` | Release stabilization. | `develop` | `main` + `develop` |
| `hotfix/<description>` | Emergency production fix. | `main` | `main` + `develop` |

**Rules:**
- Every story gets its own feature branch
- PRs target `develop`, not `main`
- No direct commits to `main` or `develop`
- Delete feature branches after merge

**Agent instructions:**
```bash
git checkout develop
git pull origin develop
git checkout -b feature/<short-name>
# ... work ...
# Open PR targeting develop, naming the story in the PR description
```

---

## 6. Commit Messages

Agents must use Conventional Commits, scoped with the package name:

```
feat(zip_core): add SttEngine abstract class
test(zip_core): add failing tests for P0-US-003
fix(zip_captions): handle microphone permission denial on iOS
docs: update architecture with transport flow
chore(zip_broadcast): update dependencies
refactor(zip_core): extract audio capture pipeline
```

Humans: Conventional Commits preferred but freeform acceptable.

Melos uses Conventional Commits for automated versioning and changelogs.

---

## 7. Story Lifecycle

AI-DLC inception phase gates are the primary points where the agent pauses for human approval — requirements, user stories, workflow plan, application design, and the code generation plan each require an explicit approval before the agent proceeds.

Within the Construction Phase, agents should also stop and ask when:

### When Agents Should Stop and Ask

- An acceptance criterion contradicts a spec doc or seems untestable
- Implementation requires changing a contract defined in "Boundaries" in AGENTS.md
- A dependency story's interface is unclear or undefined
- The feature scope is too large for a single PR (raise during AI-DLC inception — the Units Generation stage will split it)
- A technical decision with multiple valid approaches needs human input
- The work touches security-critical code (see AGENTS.md, Security-Critical Code section)

### When Agents Should NOT Stop

- Choosing between implementation approaches that do not affect external contracts
- Adding internal helper functions or utilities
- Refactoring existing code (as long as existing tests pass)
- Fixing minor test failures they understand

---

## 8. Code Review

### Automated Checks (CI)

- [ ] `melos run analyze` passes (zero warnings)
- [ ] `melos run test` passes (all packages)
- [ ] Coverage threshold met (80%+ per package)
- [ ] No secrets, credentials, or PII in the code
- [ ] No out-of-scope features

### Review Layers

| Layer | Trigger | Authority |
|---|---|---|
| CI | Every PR touching `packages/**` | Pass/fail on the gates above |
| CodeRabbit | Every non-draft PR, automatically | Advisory comments |
| OpenHands assistant | Only on `oh-review` | Advisory comments, never an approval |
| Human | Always | The only gate that can merge |

CodeRabbit reviews every PR on its own. Ask for the OpenHands assistant's opinion only when
you want a second, more deliberative pass — add the `oh-review` label. Do not expect it on
every PR, and do not treat either automated layer as a merge gate.

A clean review from either automated layer is not evidence toward any gate. The rules for
every review are in `aidlc-project-rules/common/review-contract.md`.

A pull request that changes this file or a GitHub ruleset also runs the Drift Check in
`aidlc-project-rules/construction/documentation-refinement.md`.

### Human Review Focus

- **Story alignment:** Does the implementation satisfy the acceptance criteria?
- **Test quality:** Are tests meaningful? Do they cover edge cases?
- **Spec compliance:** Does the code follow the patterns in `docs/04-technical-specification.md`?
- **Security:** Does any transcript content leak into logs, analytics, or error reports?
- **Dependencies:** Were any new packages added? Are they justified?
- **Package boundaries:** Does `zip_core` contain any Flutter UI code? Do the apps import from each other?

### Extra Scrutiny for Agent-Generated Code

- Dependency additions
- Platform channel implementations
- Encryption/auth code
- Supabase RLS policies

---

## 9. Integration Testing Strategy

### Tier 1: Contract Tests (Automated, No External Dependencies)

Verify that one package's output matches what another package expects. Use shared fixture files in `test-fixtures/` that both packages' test suites reference.

### Tier 2: Simulated End-to-End (Automated)

Chain the full pipeline in a single test with Supabase and external services mocked.

### Tier 3: Smoke Test (Manual, Pre-Release)

Run against local Supabase Docker Compose. Documented checklist covering critical user flows per phase exit criteria.

### Tier 4: Full Integration CI (When Justified)

Automated tests against staging Supabase. Invest in this when Phase 2 (broadcasting) is stable.

---

## 10. Merge Requirements (the `develop` Ruleset)

`develop` is protected by a repository ruleset. The settings currently in force:

| Rule | Setting |
|---|---|
| Branch deletion | Disallowed |
| Force pushes | Disallowed |
| Required approving reviews | **0** |
| Stale review dismissal on push | Enabled |
| Code owner review | Not required |
| Required conversation resolution | Not required |
| Allowed merge methods | Squash only |
| Bypass actors | None |

**Read this carefully: zero approving reviews are required.** Nothing in GitHub will stop
a merge without a human look, so the review gate described in Section 8 is enforced by
convention, not by the platform. An account with admin or maintain permission can merge a
pull request with no approval at all.

Consequences to keep in mind:

- **Do not treat "the checks are green" as approval.**
- **Do not add an automation that can approve, merge, or satisfy a review requirement.**
  The assistant lanes in Section 2 are comment-and-issue only by design, and that should
  stay true if more are added.
- **`docs/BRANCH_PROTECTION.md` documents the rulesets behind this section** and carries the
  same values, read from the same API on the same date. It also records that no status check
  is required, which is why a documentation-only pull request can merge with no checks at all.
  If you change a ruleset, change both documents in the same commit.
- **This section describes `develop` only.** `main` has its own ruleset with **one** required
  approving review. The zero-approval statement above must never be generalised to
  repository-wide policy.

If you want the approval gate to be real, the change is to raise
`required_approving_review_count` on the `develop` ruleset. Because an author cannot
approve their own pull request, that needs a second reviewer identity — a deliberate
decision for the owner, not something an automation should assume.

---

*This document is the authoritative guide for how development proceeds. Read it before starting work.*
