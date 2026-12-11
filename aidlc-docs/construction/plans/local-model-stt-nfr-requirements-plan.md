# NFR Requirements Plan: Unit 15, Local-Model Speech Engine (S-24; #59 + G10)

**Stage**: Construction, NFR Requirements (Phase 2). Model: Sonnet (Opus only if a security or cross-package contract question comes up).
**Opened**: 2026-12-09, branch `feature/local-model-stt`.
**Inputs**: `construction/local-model-stt/functional-design/handoff-summary.md` (the only Functional Design file loaded in full besides `functional-spec.md`), `construction/spikes/unit15-measurement-spike-report.md`, `inception/requirements/phase2-requirements.md` (NFR-1 to NFR-8), `inception/requirements/phase1-requirements.md` (NFR-1 to NFR-5), the Security Baseline and Property-Based Testing extension rules.
**Constraints**: The design is approved and is not re-derived here. `SttEngine`, `SttResult` and the caption bus do not change. No recognised text in logs or test output (SECURITY-03, NFR-3.3, TP-15).

## Plan checklist

- [x] Step 1. Read the Functional Design handoff, functional spec, spike report and inception NFRs
- [x] Step 2. Assess the five NFR categories (below)
- [x] Step 3. Write this plan and its questions
- [x] Step 4. Collect answers; run the ambiguity analysis (done 2026-12-09; one follow-up on Q4, resolved: 60 minutes, actual temperatures where available)
- [x] Step 5. Written 2026-12-09 in `construction/local-model-stt/nfr-requirements/`, in this project's usual layout: `nfr-requirements.md` (the five categories plus testing, ids `NFR-U15-<cat>-nn` naming the inception requirement), `tech-stack-decisions.md`, `traceability.json`
- [x] Step 6. Security Baseline and PBT compliance checked (section 8 of `nfr-requirements.md`); `handoff-summary.md` written
- [x] Step 7. Completion message and approval gate (2026-12-09)
- [ ] Step 8. On approval, log in `audit.md` and `aidlc-state.md`

## Category assessment

| Category | What this unit contributes | Source | Questions |
|---|---|---|---|
| Performance | Caption delay; decode off the UI thread; thread count; model load time; sustained-session heat | NFR-1.1, Phase 1 NFR-1.2; spike RTF 0.26 to 0.30 on phones | 1, 2, 3, 4 |
| Security | Two dependency records (SECURITY-10); log hygiene; archive handling; licence acceptance | NFR-3.3; FD section 13 | 9 |
| Scalability | Number of Zip Broadcast inputs on one shared recogniser; memory per added stream | Q7 of the unit definition; spike (unmeasured) | 6 |
| Reliability | Memory floor on phones; physical-memory probe; free-space check; low-end Android | NFR-4.1; FD BR2.4 | 5, 7, 8 |
| Observability | What may be logged or exposed (no text, no telemetry) | NFR-3.3, NFR-6.2 | 10 |
| Testing | Dart PBT framework (PBT-09); coverage | NFR-4.2, Phase 2 NFR-7.1, NFR-7.2 | 11 |

Carried-over assumptions (say so if any should differ): 80% coverage per package; the model never leaves the app's private storage; Whistle and the Cactus runtime are out of scope.

---

## Questions

Fill in a letter after each `[Answer]:` tag, or choose "Other" and describe. My recommendation is marked on each.

## Question 1
NFR-1.1 asks for captions in under 1 second. The spike measured when Nemotron's text first appears (its own timestamps): p90 about 0.7 s on the Mac and 0.34 to 0.41 s on the phones, with decode never falling behind live. What target does this unit commit to, and where is it measured?

A) Measured end to end, from the audio chunk reaching the engine to the delivered `SttResult`, in a Build and Test run on the real phones and the Mac. Target: p90 at or below 1.0 s, worst chunk never more than 2.0 s behind live. A miss is a Build and Test finding, not a silent pass. (Recommended)
B) As A, but p50 at or below 1.0 s only (p90 is reported, not gated)
C) Use the spike's engine-reported figures as the evidence; no end-to-end measurement
D) Other

[Answer]: A

## Question 2
Decoding takes 130 to 150 ms per 500 ms chunk on the phones. Where does it run?

A) In a long-lived background isolate that owns the recogniser, so decoding never blocks the user interface. Four threads on phones and desktop, as measured in the spike; the count is a named constant, not a literal. (Recommended)
B) On the main isolate, as the spike harness did. Simpler; risks dropped frames in the caption view during a decode
C) Background isolate, with the thread count chosen at run time from the core count
D) Other

[Answer]: A

## Question 3
Model load takes 1.7 to 2.8 s on the phones (preparing state, BR11.5). What is the budget?

A) Start captioning to "listening" within 4 s on the phones and 3 s on the Mac, measured in Build and Test. Over budget is reported, not blocking. (Recommended)
B) No target; the preparing state is shown and that is enough
C) Hard limit: 3 s on every device
D) Other

[Answer]: A - the UI must show a loading spinner and message about loading the model during this time

## Question 4
The iPhone reached "serious" heat after about 50 minutes of back-to-back runs; the Nemotron French figure was probably inherited heat from Whistle. NFR-1.2 asks for stable 1 to 2 hour sessions. What sustained test is required?

A) Build and Test runs one continuous 90-minute session per phone (iPhone 11 Pro, Pixel 6), from a cold start, screen on and on charge, with real recorded speech played in a loop. Pass: no process kill, no stall (never more than 2.0 s behind live), resident memory rising by no more than 10% after the first 15 minutes, and the heat level recorded. "Serious" is recorded, not a failure. (Recommended)
B) As A, but 60 minutes
C) As A, and "serious" heat is a failure
D) Other

[Answer]: B - record actual temperature values not just a classification (where available)

## Question 5
Nemotron uses about 0.9 to 1.15 GB on the phones. The catalog's hard limit is 3.5 GB of physical memory (Q7). Running out of memory kills the app with no error to catch. What does this unit do about phones below the floor?

A) The catalog limit is the control. Where a device's memory can be read, Automatic filters on it (BR2.4); where it cannot, the limit counts as met and the first-run notice says the model needs about 1 GB of free memory. No allowlist or denylist of phone models. (Recommended)
B) As A, plus a denylist of known-bad device models kept in the catalog file
C) Treat an unreadable memory value as NOT met on phones (fail closed), so those phones use the device recogniser
D) Other

[Answer]: A

## Question 6
How do we read physical memory (and decide the free-space check, Question 7)? Functional Design says either may need a package or a platform channel, each with its own SECURITY-10 record. I will verify the candidate package's platform coverage in the documentation before NFR Design.

A) Use `device_info_plus` for physical memory if it reports it on iOS, Android, macOS, Windows and Linux; where it does not, read the value as unreadable (Question 5, A). No custom platform channel in this unit. (Recommended)
B) Write a small platform channel per platform: more code and review, exact values
C) No memory probe at all in this unit; rely on the catalog limit and Build and Test
D) Other

[Answer]: A - if we need to create a platform channel for any platform where `device_info_plus` does not report, open an issue in the repo

## Question 7
Free disk space before a 475 MB download (about 1.1 GB with the archive and the unpacked files at the same time). BR4.x already fails cleanly with `notEnoughStorage` if a write runs out of space.

A) No pre-check and no new dependency. The confirmation states the space needed (about 1.2 GB free); a write failure stops the install, removes the partial files and says so. (Recommended)
B) A pre-check using a package or platform channel, with its own SECURITY-10 record
C) Other

[Answer]: A

## Question 8
The Pixel 6 has 7.6 GB. The project has no low-end Android phone in its test set. What is the Android memory floor?

A) Keep 3.5 GB as the catalog floor for every platform. Record "not tested on a phone below 4 GB" as an accepted risk in the NFR record and in Build and Test's report; test on a low-end device only if the owner supplies one. (Recommended)
B) Raise Android's floor to 5.5 GB until a low-end phone has been tested
C) Make a low-end Android measurement a gate before this unit merges
D) Other

[Answer]: A

## Question 9
Zip Broadcast opens one stream per audio input on one shared recogniser, and `record` 7 may not open several input devices at once on macOS (unverified). How many inputs does this unit support?

A) Design for up to 4 inputs (a named constant). Build and Test verifies 2 inputs on the Mac, with the real decode cost per added stream recorded. If `record` 7 cannot open two devices at once on macOS, the limit is 1 on that platform and the picker says so, not a silent failure. (Recommended)
B) Support exactly 1 input in this unit; several inputs wait for a later unit
C) No limit in code; the broadcaster decides
D) Other

[Answer]: A

## Question 10
What may the app record about the engine, given NFR-3.3 (no transcript content in logs, telemetry or crash reports) and NFR-6.2?

A) No telemetry and no analytics. Debug-level local logs may carry non-text facts only: engine id, model version, load time, a counter of results, error kind. Never text, file paths of the user's data, or audio. TP-15 enforces this with the root logger at the finest level. (Recommended)
B) As A, plus a local, user-visible "engine diagnostics" screen (load time, decode time, memory)
C) Other

[Answer]: A

## Question 11
PBT-09: which Dart property-based testing approach? Earlier units reuse the existing `test/helpers/pbt.dart` shim in each package, because the real `glados` does not work with this project's Dart 3 setup (Unit 2 record).

**Checked 2026-12-09** (pub.dev API, `flutter pub add --dry-run` in `zip_core`, no files changed): `glados` 1.1.7 (2023-12-04) still requires SDK `<3.0.0`, with no later release. The Broadcast UI record's statement that `glados` is the project's framework and gives shrinking by default is wrong for this repo; no `pubspec.yaml` lists it. Replacements: `kiri_check` 1.4.0 (maintained; stateful testing) needs the `test` package, and no `test` version resolves against Flutter 3.47's pinned `test_api` with `zip_captions`'s `build_runner ^2.16.2`, so it does not install; `ribs_check` needs `test` too; `property_testing` 0.3.2+1 and `dartproptest` 0.2.1 install but have very little adoption (43 and 409 downloads in 30 days, one maintainer each).

A) Keep the shim in `zip_core`, `zip_captions` and `zip_broadcast`; no new framework, no new dependency. The generators in the Functional Design (catalog, device, locale, byte chunks) are added to the shim's helpers. The shim has seeded, reproducible trials but no shrinking (accepted since Unit 2). (Recommended)
B) Add a real framework for this unit
C) Other

[Answer]: A - decided 2026-12-09 after the replacement search: keep the shim. Revisit `kiri_check` if `build_runner` and the Flutter pin ever allow the `test` package.

## Question 12
Two values the Functional Design left provisional (BR6.5 and BR2.7).

A) Capture processing (echo cancellation, noise suppression, gain) is off by default. Label thresholds stay provisional, shown in the catalog's code constants, and Build and Test checks both against the real phones' measurements before they are final. (Recommended)
B) Capture processing on by default (the platform default)
C) Decide both now: I give the values
D) Other

[Answer]: A
