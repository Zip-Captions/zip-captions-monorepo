# Unit 14 Tier A - Functional Design Plan (Part 2: mobile)

**Unit**: Unit 14, Automated Test Suite, Tier A (approved 2026-12-06)
**Scope of this plan**: `zip_captions` on the Android emulator and iOS Simulator, with Patrol.
**Inputs**: `inception/application-design/phase2-unit-of-work.md` (Unit 14); `construction/automated-test-suite/patrol-security-10.md` (section 5 is binding); the desktop functional design.
**Stories**: none new.

## Steps

- [x] 1. Survey the `zip_captions` start-up, engine registration and permission path
- [x] 2. Collect and analyse the answers below; raise follow-ups if any are unclear
- [x] 3. Write the mobile test world, flow catalogue and rules in `automated-test-suite/functional-design/`
- [x] 4. Check Security Baseline and Property-Based Testing compliance; present for approval

No `frontend-components.md`: the unit adds no UI.

## What the code shows

1. The unit definition expects permission dialogs to be tested with the debug fake engine. **That cannot work**: `FakeSttEngine.requiresMicrophone` is false, so the app never asks for the microphone.
2. Transcripts are now saved only on a device with a screen lock (PR #69). A fresh emulator or Simulator reports none, so History would stay empty.
3. `runZipCaptions` initialises Supabase, secure storage and the real database. `minSdk` is 33.
4. On iOS the app shows its own speech explainer before the first start.

## Questions

Fill in the letter after each `[Answer]:` tag. Recommendations are marked.

## Question 1
Which engine drives the mobile tests, given finding 1?

A) (Recommended) A scripted test engine, kept in the test code, that says it needs the microphone. The real system dialogs appear, results are controlled by the test, and no production code changes
B) The debug fake engine, and no permission tests in Tier A
C) The real platform recogniser (this contradicts the determinism principle)
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 2
How should History tests get past the screen lock requirement?

A) (Recommended) Override the device check in the test, as the desktop suite does, with one test that overrides it to "no lock" and expects nothing saved
B) Set a real PIN or biometric enrolment on the emulator and Simulator in CI, so the real check runs
C) A, plus one Android-only test with a real PIN
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 3
Which platforms run in CI on every PR?

A) (Recommended) Android first and proven, then add the iOS Simulator in the same unit if its run time is acceptable (you decide on the measured number)
B) Both are required from the start
C) Android only in this unit; iOS later
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 4
Which flows must the first mobile suite cover?

A) (Recommended) Permission grant, deny, and blocked with Open settings and Try again; Start, Pause, Resume, Stop with captions; History row and transcript view; stop notices and the empty session; navigation; settings that persist
B) Smoke only: launch, grant permission, one Start and Stop
C) A, plus the broadcast viewer join screens with faked transport
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 5
How should the app be started in a test?

A) (Recommended) Compose it in the test with overrides, as on desktop: no Supabase, in-memory storage and database
B) Run the real `runZipCaptions` on the throwaway emulator, replacing only the engine and device check (this needs a small production seam)
X) Other (please describe after [Answer]: tag below)

[Answer]: A
