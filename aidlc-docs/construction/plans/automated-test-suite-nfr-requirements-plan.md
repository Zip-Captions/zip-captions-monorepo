# Unit 14 Tier A - NFR Requirements Plan (Part 1: desktop)

**Inputs**: `construction/automated-test-suite/functional-design/`
**Scope**: the `zip_broadcast` desktop suite. Mobile follows.

## Steps

- [x] 1. Analyse the Functional Design
- [x] 2. Collect and analyse the answers below
- [x] 3. Write `automated-test-suite/nfr-requirements/nfr-requirements.md`
- [x] 4. Write `automated-test-suite/nfr-requirements/tech-stack-decisions.md`
- [x] 5. Check extension compliance; present for approval

## Already settled

- No retries, no fixed sleeps, no real data, no outside traffic, no caption text in output (business rules).
- `integration_test` from the SDK, plus the locked `drift` as a dev dependency.
- No scale or availability requirements: this is a test suite.

## Measured baseline

Latest `build-verify.yml` run (2026-12-07): Linux build 3 minutes, Windows 7.5, macOS 7.5. `develop` has no classic branch protection, so no check is enforced there by it.

## Questions

## Question 1
When should the desktop suite run in CI?

A) (Recommended) All three operating systems on every pull request that touches `packages/` or the workspace files, and on pushes to `develop` and `main`
B) Linux on every pull request; macOS and Windows only for pull requests to `main` and on manual runs
C) Only on pull requests to `develop` and `main`, plus manual runs (the `build-verify.yml` triggers)
X) Other (please describe after [Answer]: tag below)

[Answer]: X - all three operating systems on pull requests to develop and main that touches the relevant folders. For example, a pull request to develop that's just documentation or ai-dlc process related docs should not trigger the CI

## Question 2
What is the time budget for each desktop job, including the build?

A) (Recommended) Target 12 minutes, hard timeout 20 minutes; the tests themselves under 3 minutes
B) Target 20 minutes, hard timeout 30 minutes
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 3
Should a red desktop suite block merging?

A) (Recommended) By convention for now: do not merge a red PR. Make it a required check later, once it has stayed stable for about two weeks
B) Make it a required check as soon as it merges
C) Advisory only
X) Other (please describe after [Answer]: tag below)

[Answer]: A and make a note to remember to check the state of the CI later once we've had a chance to run it a few times

## Question 4
What should a failed CI run keep for diagnosis? Test input is synthetic, so none of these can contain real captions.

A) (Recommended) The test log only
B) The test log plus a screenshot at the failure, if it can be done without new packages
X) Other (please describe after [Answer]: tag below)

[Answer]:  A
