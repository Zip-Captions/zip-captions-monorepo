# Branch Protection Rules

> **Last Updated:** 2026-12-07
>
> This document records what is configured, and how to check it. **The configuration is
> the source of truth, not this file.** Read the values with the commands below before
> acting on anything written here.

Zip Captions uses GitHub **repository rulesets**, not the classic
*Settings > Branches > Branch protection rules* screen. The two are separate systems: a
ruleset does not appear in the classic branch-protection list, and editing the classic list
will not change a ruleset.

## Check the live configuration

```bash
# List rulesets (ids and names only)
gh api repos/Zip-Captions/zip-captions-monorepo/rulesets --jq '.[] | "\(.id) \(.name) \(.enforcement)"'

# Read one ruleset's rules, including its review requirements
gh api repos/Zip-Captions/zip-captions-monorepo/rulesets/<id>
```

The list endpoint returns `rules: null` and empty targets, so an individual ruleset must be
fetched by id to see the rule parameters.

`GET .../branches/<branch>/protection` returns **403** for this repository's token and
reports nothing useful. Use the rulesets endpoints instead.

## Current state

Both rulesets were read from the API on 2026-12-07.

| Rule | `main` (ruleset `14392072`) | `develop` (ruleset `14392089`) |
|---|---|---|
| Enforcement | Active | Active |
| Branch deletion | Disallowed | Disallowed |
| Force pushes (`non_fast_forward`) | Disallowed | Disallowed |
| Required approving reviews | **1** | **0** |
| Dismiss stale reviews on push | Enabled | Enabled |
| Code owner review | Not required | Not required |
| Required conversation resolution | Not required | Not required |
| Required reviewers | None | None |
| Last-push approval required | No | No |
| Approval for unattributed changes | Required | Required |
| Allowed merge methods | Squash only | Squash only |
| Bypass actors | None | None |

**The `develop` ruleset requires zero approving reviews.** Nothing in GitHub prevents an
account with admin or maintain permission from merging a `develop` pull request with no
approval at all. The review gate on `develop` is therefore a **convention, not
enforcement**. `CONTRIBUTING.md` Section 10 states the same values and the same caveat.

`main` does require one approval, so the zero-approval statement above must never be
generalised to the repository.

## No required status checks

Neither ruleset requires a status check. That is deliberate given how the workflows are
triggered: `.github/workflows/ci.yml` and `build-verify.yml` are both path-filtered to
`packages/**`, `pubspec.yaml`, `pubspec.lock` and `melos.yaml`, so a documentation-only pull
request produces no checks at all. A required-check rule would block those pull requests
permanently, because a check that never runs never reports success.

`docs/03-roadmap.md` lists adding `analyze` and `test` as required status checks as future
work. If that happens, add it to both rulesets and record it here with the exact check name
as it appears in the workflow's `name:` field.

## Changing this configuration

Ruleset changes are made in **Settings > Rules > Rulesets**, or via
`PATCH /repos/{owner}/{repo}/rulesets/{id}`. To make the `develop` review gate real, raise
`required_approving_review_count` on ruleset `14392089`. Because a pull request author
cannot approve their own pull request, that requires a second reviewer identity — a
deliberate decision, not a settings tweak. See `CONTRIBUTING.md` Section 10.

Whatever the setting, an automation in this repository must never be able to approve or
merge. The OpenHands support assistant posts comments only; see `.agent/openhands-factory.md`.

## History

This file originally documented classic branch protection rules for both branches, with one
required approval on each. That never matched the configuration: the repository is governed
by rulesets, and `develop` has required zero approvals throughout. Rewritten on 2026-12-07
to describe the rulesets that actually exist.
