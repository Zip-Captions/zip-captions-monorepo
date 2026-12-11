# Functional Design Plan: Unit 15, Local-Model Speech Engine (S-24; #59 + G10)

**Stage**: Construction, Functional Design (Phase 2)
**Opened**: 2026-12-08, branch `feature/local-model-stt` (stacked on `feature/unit15-spike-report`)
**Inputs**: `inception/application-design/phase2-unit-of-work.md` (Unit 15), `construction/spikes/unit15-measurement-spike-report.md`, `inception/user-stories/phase2-stories.md` (S-24), `aidlc-state.md`
**Constraints**: `SttEngine` and `SttResult` do not change (a needed change is a stop-and-ask). No transcript text in logs (SECURITY-03). The decisions in the unit definition (Q1-Q12, C1-C4b, the 2026-12-08 addition and the 2026-12-09 Q2 decision) are not reopened here. S-25 to S-30 are out of scope.

## Plan checklist

- [x] Step 1. Analyse unit context (definition, spike report, S-24, current speech, catalog, session and broadcast code)
- [x] Step 2. Create this plan
- [x] Step 3. Generate questions (below)
- [x] Step 4. Collect answers, check for ambiguity and contradictions, ask follow-ups (answered 2026-12-09; three follow-ups below)
- [x] Step 5. First-word-loss check (done 2026-12-09, throwaway script outside the repo). English: 0 of 37 fresh streams lost the first word against a 1.0 s lead-in. French: 2 of 39 did, and the rest of the comparison was too noisy to settle. **Decision (James Petersen): the design carries a lead-in parameter** (a short silent lead-in fed to each new stream, default 0.5 s), and Build and Test measures French on the real phones and sets the value
- [x] Step 6. Read `extensions/security-baseline.md` and `extensions/property-based-testing.md` (2026-12-09)
- [x] Step 7. Confirm a summary of the answers with James Petersen (confirmed 2026-12-09)
- [x] Step 8. Written 2026-12-09: Write `entities.md`, `rules.md`, `functional-spec.md`, `frontend-components.md` and `traceability.json` in `construction/local-model-stt/functional-design/`. S-24's criteria have no ids, so number them `AC24.n` in order of appearance
- [x] Step 9. Included: Testable Properties (PBT-01) and the Security Baseline and PBT compliance summaries
- [x] Step 10. Done (by me, as the architecture role: every rule traced, every reference resolves): Architecture review pass over the artefacts, then `handoff-summary.md`
- [x] Step 11. Completion message and approval gate (2026-12-09)
- [x] Step 12. Approved 2026-12-09; logged in `audit.md` and `aidlc-state.md`

## Design coverage

| Topic | Questions | Already fixed by the definition |
|---|---|---|
| Engine-selection policy | 1, 2, 3 | Picker contents; Automatic's fallback rule; active engine always shown; no silent mid-session switch |
| Catalog schema | 4, 5, 6 | Field groups from the 2026-12-08 addition; several models designed for, one shipped |
| Automatic ranking | 7 | Filter by hard limits and language, rank, one-line reason |
| Download, verification, storage | 8, 9, 10 | Size shown, Wi-Fi recommended, 100 MB confirmation, SHA-256 where upstream publishes one |
| Readiness check | 10 | Present, hash verifies, loads |
| PCM capture | 11, 12 | `record` 7.x, PCM16 16 kHz mono, desktop input selection, screen on |
| Per-stream language | 13 | `setOption('language', ...)`; en-CA maps to en-US |
| Silence setting | 14 | Flag and minutes (default 5); per-app default and action |
| Intel banner | 15 | Banner when no engine can run |
| First-word loss | 16 | Check it in this stage |

## Findings from the code read (2026-12-08)

Read from source, not run.

| # | Finding | Evidence |
|---|---|---|
| F1 | **The existing extraction would very likely run a phone out of memory.** It decompresses the whole `.tar.bz2` into memory and then decodes the tar from those bytes. Nemotron unpacks to 666 MB, on top of about 1 GB for the engine. The design must require extraction with bounded memory. | `sherpa_model_manager.dart:286-306` |
| F2 | **The existing decode loop would defeat the silence rule.** Every 100 ms it re-sends the current text as a new result, and every result re-arms the inactivity timer. The design must emit a result only when the text changes. | `sherpa_onnx_stt_engine.dart:107-110, 187-204`; `recording_state_notifier.dart:85-110` |
| F3 | The engine has no endpoint detection: results become final only at stop. The adapter seam has no `isEndpoint`, `inputFinished` or language option. The seam is internal, so extending it changes no contract. | `sherpa_onnx_stt_engine.dart`; `online_recognizer_adapter.dart` |
| F4 | `feedAudio` converts `pcm16Bytes.buffer.asInt16List()`, which ignores the list's offset and length. A chunk that is a view into a larger buffer would feed wrong samples. | `sherpa_onnx_stt_engine.dart:124` |
| F5 | The catalog entry has one locale, no hard limits, no measurements, and requires a checksum. It is replaced, not extended. | `sherpa_model_catalog.dart` |
| F6 | The catalog is fetched from `cdn.zipcaptions.app/models/catalog.json`. I have not checked that anything is hosted there. | `catalog_constants.dart:10-11` |
| F7 | A mid-session local-engine failure would go unnoticed in **both** apps: `SherpaOnnxSttEngine` does not implement `SttErrorSource`. Zip Broadcast also never listens for it, because it drives the engines itself. The design must add both. | `sherpa_onnx_stt_engine.dart:19`; `broadcast_recording_notifier.dart:72-105` |
| F8 | Engine selection today is "stored id, else first registered", with a silent fallback when the stored id is not registered. No screen sets the id. | `stt_engine_provider.dart`; `active_engine_id_provider.dart` |
| F9 | No connectivity or free-disk-space package is among the dependencies seen. Either feature would need a new dependency or a platform channel. | `zip_core/pubspec.yaml` search |

F1 to F4 are rules the design will carry without a question.

**Re-evaluated 2026-12-08 against the open PRs (#78, #79, #80), assumed merged:** none changes anything under `packages/` or any `pubspec.yaml`, and all three are already in this branch's history, so F1 to F9 stand. F7 was widened to both apps. F1 to F4 and F7 are latent: `SherpaOnnxSttEngine.initialize()` returns `false` in production and neither app registers the engine, so no shipped build reaches them. This unit is what would expose them.

---

## Questions

Fill in a letter after each `[Answer]:` tag, or choose "Other" and describe. My recommendation is marked on each.

## Question 1
The user has explicitly picked an engine (a local model, or Device recogniser) and it cannot be used for this session: the model was deleted or fails verification, it does not cover the session's language, or it fails to initialise. What happens?

A) Captioning does not start. A message says why and offers the actions that apply: download again, change language, or "Use Automatic for this session". The stored choice is kept. (Recommended: an explicit choice is never substituted without a tap.)
B) Fall back as Automatic would, with a visible notice naming both engines
C) Reset the stored choice to Automatic, with a notice
D) Other

[Answer]: A

## Question 2
Under Automatic on a phone, the local model is installed but fails to initialise. The definition says the device recogniser takes over, labelled. For how long is the failure remembered?

A) Not at all: every session tries the local model again. The model is only marked bad if its files fail verification. (Recommended)
B) Skip the local model until the app restarts
C) Skip it until the user re-selects it or reinstalls the model
D) Other

[Answer]: A

## Question 3
A model download finishes while a session is running on the device recogniser. When does the local model take over?

A) At the next start. The running session says the model is ready. (Recommended)
B) Offer a "switch now" action that restarts the session
C) Switch automatically at the next pause
D) Other

[Answer]: A

## Question 4
Where does the catalog come from? The definition wants one versioned, machine-readable source that the app and a later web page both read. Infrastructure Design still decides where the model files are hosted.

A) A JSON file in the repository, bundled in the app as an asset. No catalog request at run time; a new model or a new measurement needs an app release. The later page reads the same file. (Recommended: one model ships, and the pinned hashes cannot be changed by a server.)
B) Remote only, from the CDN URL, cached (today's code). The app cannot offer anything until that file has been fetched once.
C) Bundled, with an optional remote copy that replaces it when newer
D) Other

[Answer]: A

## Question 5
The proposed catalog entry is below. Is this the right shape?

| Group | Fields |
|---|---|
| Identity | model id, display name, runtime (`sherpa-onnx`), model version, licence name and notice text |
| Files | download URL, download size, unpacked size, SHA-256 (optional), bundled or downloaded |
| Hard limits | platforms, architectures, minimum OS per platform, minimum physical memory, storage needed during install |
| Languages | per supported language: the app locales covered, the model's language tag for each, a default tag |
| Measurements | per language and device class: word error rate, caption delay, real-time factor, peak memory, date, test set |
| Labels | not stored: derived from the measurements by rules in `zip_core`, then localised from ARB strings |

A) Yes (Recommended)
B) Yes, but store the plain-language labels in the catalog instead of deriving them
C) Other (say what to add or remove)

[Answer]: C - instead of the full license notice text, I would prefer  the license name and a link to the notice text that users can follow in the identity fields

## Question 6
Nemotron 3.5 lists 39 locale tags, but the spike measured only English and Canadian French. Which languages does the catalog say the model covers?

A) Every language the model supports. Measured ones show their labels; the rest say "not yet tested". (Recommended: otherwise Zip Broadcast has no engine at all for, say, Spanish, because the desktop has no fallback.)
B) English and French only. Other languages use the device recogniser on phones and have no engine on the desktop.
C) English, French and a named list you give, each checked by the owner first
D) Other

[Answer]: A

## Question 7
Two hardware rules for Automatic. First, the minimum physical memory for Nemotron. The 4 GB iPhone 11 Pro (3.8 GB reported) passed; running out of memory kills the app instead of raising an error the fallback could catch. Second, the order used to rank models that pass the filters, which matters only once there are two.

A) Minimum 3.5 GB. Rank: installed first, then accuracy for the session's language, then caption delay, then lower peak memory, then smaller download; unmeasured ranks after measured. (Recommended)
B) Minimum 3.5 GB. Rank: accuracy first, even if that model still needs downloading
C) Minimum 5.5 GB (6 GB-class phones and up), same ranking as A. This excludes the iPhone 11 Pro.
D) Other

[Answer]: A - our iPhone11 is a test case for what's possible, not what's promised. the device has no other installed apps that are in any use, so it's a best-case scenario for that hardware

## Question 8
When is the download first offered?

A) A first-run step with the size, "Wi-Fi recommended" and "Not now", then again at Start captioning while no model is installed (on a phone, "Not now" starts the device recogniser and the offer is not repeated until the next app launch). Settings always has it. (Recommended)
B) Only at the first Start captioning, then in Settings
C) First-run step and Settings only
D) Other

[Answer]: A

## Question 9
How does a 475 MB download behave?

A) In the foreground, resumable after interruption, with the screen kept awake while the download view is visible. The user can leave the view and keep using the app. No cellular detection: the confirmation shows the size and says Wi-Fi is recommended. No new dependency. (Recommended)
B) As A, plus a warning when on cellular (adds a connectivity package and its SECURITY-10 record)
C) A true background download that survives the app being suspended (adds a background-download dependency and native setup)
D) Other

[Answer]: A - be sure that the copy includes a warning that the app does not know if you are using wifi or a data connection somewhere that's visually obvious

## Question 10
The readiness check says the model is present, its hash verifies and it loads. Hashing about 650 MB at every start would add seconds. When is the full hash checked?

A) The published SHA-256 is checked on the downloaded archive. At install, the app records a SHA-256 and size for each extracted file. Each start checks presence and sizes only; the full per-file hashes run if the load fails, or from a "Check model" action. (Recommended)
B) Full per-file hashes before every session
C) Full per-file hashes once per app launch, in the background, plus the size check before each session
D) Other

[Answer]: A

## Question 11
On a phone, something takes the microphone mid-session (a call, another app, an audio route that disappears). What does Zip Captions do?

A) Pause the session with a notice; the user resumes by hand. (Recommended: it keeps the transcript session whole and never captions without the user seeing it.)
B) Stop the session with a notice, as for a mid-session engine failure
C) Pause, then resume automatically when the microphone returns
D) Other

[Answer]: A

## Question 12
In Zip Broadcast, one of several inputs is lost (unplugged) while live. What happens?

A) That input shows an error and the others keep captioning. If it was the last one, captioning pauses, the broadcast stays live, and the broadcaster resumes by hand. (Recommended)
B) Any lost input pauses all captioning
C) As A, but the app reopens the input by itself when it reappears
D) Other

[Answer]: A - any input with an error should also be effectively "paused" by the error state.

## Question 13
Nemotron takes a language per stream, so Zip Broadcast inputs could each have their own (for example one English and one French speaker). The app has one recognition language today. Which does this unit build?

A) One session language for all inputs; the engine sets it on each stream. Per-input language is recorded as a later feature. (Recommended)
B) A language choice per audio input in this unit
C) Other

[Answer]: A

## Question 14
What values may the silence minutes take, in both apps?

A) Whole minutes from 1 to 60, default 5. A change applies at once to a running session by restarting the timer. (Recommended)
B) A fixed choice list: 1, 2, 5, 10, 30
C) Whole minutes from 1 to 60, applying from the next session
D) Other

[Answer]: A

## Question 15
Nemotron's library runs on Intel Macs, but it has not been measured on one. The banner appears when no catalog model passes this computer's hard limits. What happens on an Intel Mac?

A) Offer the model, labelled "not tested on this kind of computer". The banner appears only where limits really exclude every model, such as too little memory. (Recommended)
B) Exclude Intel from the model's architectures until measured, so Intel Macs get the banner
C) Other

[Answer]: A - record a future improvement that will allow users to report anonymous system performance, and add a call to action in the warning banner that asks a user to accept or decline. Once a response is recorded, the call to action never re-appears in the banner

## Question 16
The spike saw possible first-word loss at stream start, on synthetic audio only. How is it settled?

A) Before the design: a short throwaway test on this Mac with real speech from the spike's local audio, cut to start on a word, comparing no lead-in with a short silent lead-in. It also checks the first word after an endpoint reset. Only counts are recorded, never text. The design then states the result. (Recommended)
B) Always add a short silent lead-in to every new stream, and verify it in Build and Test
C) Leave it to Build and Test, and add a lead-in only if it shows there
D) Other

[Answer]: A

---

## Follow-up answers (2026-12-09)

Raised by the ambiguity analysis (Step 4) and answered by James Petersen.

- **Q5, licence link target:** a page we control (in the repo or on our site), so it cannot change under us. Shown on the download confirmation and in the picker. The licence text stays out of the catalog.
- **Q12, an errored input:** it stays paused (no capture, no recognition) and shows its error until the broadcaster taps Retry on that input or resumes the whole session. Nothing reopens by itself.
- **Q15, Intel notice:** this unit shows an "untested hardware" banner on Intel Macs ("not tested on this kind of computer"), built from the same component as the no-engine banner, with no button. The anonymous performance report, its accept-or-decline call to action and the never-show-again memory are a later feature, recorded in the Backlog beside S-30.
- **Q16, first-word check:** the model and the `sherpa_onnx` 2.0.3 package may be downloaded into the session scratchpad, run offline, and deleted afterwards.

## Carried to later stages

- **NFR Requirements**: thread count and keeping decode off the UI thread; sustained-session thermal check from a cold start; the memory limit on a low-end Android phone; free-space check before download (F9); how many Zip Broadcast inputs are supported, and whether `record` 7 can open several input devices at once on macOS (unverified).
- **Infrastructure Design**: where the model files are hosted (upstream GitHub release or project CDN).
