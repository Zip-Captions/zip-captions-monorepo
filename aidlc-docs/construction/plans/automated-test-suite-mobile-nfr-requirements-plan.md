# Unit 14 Tier A - NFR Requirements Plan (Part 2: mobile)

**Inputs**: `construction/automated-test-suite/functional-design/mobile-*.md`; the desktop NFR requirements; `patrol-security-10.md`.

## Steps

- [x] 1. Analyse the Functional Design
- [x] 2. Collect and analyse the answers below
- [x] 3. Write `automated-test-suite/nfr-requirements/mobile-nfr-requirements.md` and `mobile-tech-stack-decisions.md`
- [x] 4. Check extension compliance; present for approval

## Carried over from desktop (say so if any should differ)

- Runs on pull requests to `develop` and `main` that can change the result (`packages/zip_captions/**`, `packages/zip_core/**`, workspace files, its workflow), plus manual runs. Documentation never triggers it.
- A red suite is not merged, by convention; whether it becomes required is decided after stable runs.
- No retries. A failed run keeps the test log only. No secrets, read-only token, pinned actions and versions.

## Questions

## Question 1
What is the time budget for the Android job, including the build?

A) (Recommended) Target 20 minutes, hard timeout 30 minutes. An emulator boot plus a Gradle build is slower than desktop
B) Target 12 minutes, hard timeout 20 minutes, as on desktop
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 2
Which Android versions should CI run? The app's minimum is API 33.

A) (Recommended) One emulator at API 34
B) Two: API 33 (the minimum) and the newest stable
C) One at API 33
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 3
How should CI run the emulator?

A) (Recommended) The community action `ReactiveCircus/android-emulator-runner`, pinned to a commit SHA. It is a new third-party action, so this answer is its approval
B) Our own workflow script using the Android SDK tools: no new action, more code to maintain
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 4
The approved Patrol record requires proof that release builds contain no Patrol code. How often?

A) (Recommended) A CI check on the Android release build whenever dependencies or Android build files change, plus a recorded manual iOS check before this unit merges
B) A recorded manual check on both platforms before this unit merges only
X) Other (please describe after [Answer]: tag below)

[Answer]: A
