# Unit 14 Tier A - Functional Design Plan (Part 1: desktop)

**Unit**: Unit 14, Automated Test Suite, Tier A (approved 2026-12-06)
**Scope of this plan**: desktop first (`zip_broadcast`, SDK `integration_test`). Mobile (`zip_captions`, Patrol) gets its own question round after this one.
**Inputs**: `inception/application-design/phase2-unit-of-work.md` (Unit 14); `construction/automated-test-suite/patrol-security-10.md` (section 5 binds the mobile part).
**Stories**: none new.

## Steps

- [x] 1. Read the unit definition and the SECURITY-10 record
- [x] 2. Survey the `zip_broadcast` seams, existing test helpers and CI workflows
- [x] 3. Collect and analyse the answers below; raise follow-ups if any are unclear
- [x] 4. Write `automated-test-suite/functional-design/domain-entities.md` (test world: launch composition, fakes, isolated storage)
- [x] 5. Write `automated-test-suite/functional-design/business-logic-model.md` (the flow catalogue: steps and observable outcomes per flow)
- [x] 6. Write `automated-test-suite/functional-design/business-rules.md` (determinism, no transcript text, app flows only, isolation, pass criteria)
- [x] 7. Check Security Baseline and Property-Based Testing compliance; present for approval

No `frontend-components.md`: the unit adds no UI.

## What the code shows

1. `main.dart` initialises Supabase and secure session storage, so tests cannot call it. They must compose `ProviderScope` + `ZipBroadcastApp` themselves with overrides.
2. The shell always registers the transcript writer, which opens a file database in the application documents directory. Settings use `SharedPreferences`; the OBS password uses secure storage. Unisolated tests on a developer Mac would read and write the real app's data.
3. In debug builds `sttEngineFactoryProvider` returns `FakeSttEngine`, which emits on timers. `test/helpers/mock_stt_engine.dart` emits only when the test tells it to.
4. Go Live needs auth, broadcast identity, ICE servers, signaling and transport. All are providers; only some have fakes today, local to `broadcast_screen_test.dart`.
5. `/history` in `zip_broadcast` is a placeholder screen.
6. The existing widget harness replaces the pop-out window service with a recorder, so no automated test opens a real second window today.

## Questions

Fill in the letter after each `[Answer]:` tag. Recommendations are marked.

## Question 1
Which flows must the first `zip_broadcast` desktop suite cover?

A) (Recommended) Core: launch and navigation; Start, Pause, Resume, Stop with captions on screen; start failure message; Go Live to End with the full unwind; Go Live failure; signed-out overlay; settings that persist; audio input add, edit, remove; external display and pop-out controls
B) Smoke only: launch, navigation, one Start/Stop, one Go Live/End
C) A, plus the OBS and browser source outputs (see Question 5)
X) Other (please describe after [Answer]: tag below)

[Answer]:  A

## Question 2
How far should the external display and pop-out tests go? A real second window runs its own Flutter engine. I expect it to start from the test file's entry point, which would need extra dispatch code in the tests; this is not yet verified.

A) (Recommended) Controls and state only, with a recording window service. Real windows stay a manual check
B) A, plus a time-boxed trial of one real open/close test on macOS; keep it only if it is reliable
C) Real windows required on all three platforms
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 3
How should a desktop test keep away from real data?

A) (Recommended) Everything in memory or faked: in-memory `SharedPreferences` and transcript database, fake secure storage. Nothing is read from or written to disk
B) Real storage plugins pointed at a temporary directory, so persistence plugins are exercised on each OS. Note: `SharedPreferences` and the macOS keychain cannot simply be redirected
C) A for most tests, plus one test per OS that writes a real transcript database in a temporary directory
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 4
Which speech engine drives the desktop tests?

A) (Recommended) The controllable `MockSttEngine`: the test decides when results and failures happen, so there are no timing waits
B) The debug `FakeSttEngine`, as the app runs in debug today
C) A, plus one smoke test on `FakeSttEngine`
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 5
OBS and browser source output: the browser source is a real local web server; OBS needs an OBS WebSocket server.

A) (Recommended) Browser source: real server on localhost, the test connects as a client and counts messages. OBS: existing mock target, UI states only
B) Both faked; test the switches and status only
C) Leave both to the existing unit and integration tests
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 6
The unit definition also lists `zip_captions` desktop (macOS, Linux, Windows) non-captioning flows. The project instructions say Zip Captions does not ship on desktop, and CI no longer builds it there.

A) (Recommended) Drop it from Tier A and amend the unit definition
B) Keep it on macOS only
C) Keep it on all three, as the definition says
X) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 7
A test finds a real defect in `zip_broadcast`. The unit says production code does not change. What happens?

A) (Recommended) Stop and ask each time; if you do not want it fixed in this unit, record an issue and mark the test skipped with the issue number
B) Small fixes (a missing key, an obvious bug) go into this unit's PR and are listed in it; anything larger is asked
C) Never fix here: always record an issue and skip
X) Other (please describe after [Answer]: tag below)

[Answer]: A
