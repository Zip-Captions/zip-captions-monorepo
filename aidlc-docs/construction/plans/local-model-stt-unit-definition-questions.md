# Unit Definition Questions: Local-Model Speech Engine (#59 + G10)

**Raised**: 2026-12-06, from GitHub issue #59 (high priority). James Petersen directed that the unit for #59 also covers G10, the missing desktop engine in Zip Broadcast.
**Unit definition**: `aidlc-docs/inception/application-design/phase2-unit-of-work.md`, section "Unit 15: Local-Model Speech Engine (PROPOSED)".
**How to answer**: put a letter after each `[Answer]:` tag. Where none fits, choose the last option (Other) and describe what you want. The recommended option comes first in each list and is marked.

These questions settle the unit's shape before Functional Design starts. The detailed questions (state machines, error mapping, catalog schema, UI copy) belong to Functional Design and are not asked here.

---

## Question 1
What number and position does this unit take?

Unit 14 exists. The parked multilingual unit is unnumbered, and its OQ-1 says it takes the next free number when it is approved. One branch at a time applies.

A) **(Recommended)** Unit 15. It runs after Unit 14's Tier A desktop tests, then Tier A mobile, have merged, so the engine swap lands with an app-level regression net. Unit 15 then runs before the Zip Broadcast macOS distribution work, Unit 12 and Unit 13.
B) Unit 15, starting now. Unit 14 Tier A follows it.
C) Unit 15, interleaved: Unit 14 Tier A desktop first, then Unit 15, then Unit 14 Tier A mobile.
D) Other (please describe after [Answer]: tag below)

[Answer]:  A

## Question 2
Which model is the primary local model?

These are vendor figures, not yet measured on our devices.
- Nemotron 3.5 ASR Streaming 0.6B int8: about 650 MB; 40 locales including en-US, en-GB and fr-CA; punctuation and capitalisation; a true streaming transducer on the existing `SherpaOnnxSttEngine` path; needs `sherpa_onnx` 1.13.5 or later.
- `sherpa-onnx-streaming-zipformer-en-20M` (small): tens of MB; English only, trained on LibriSpeech; no punctuation; upper-case output.

A) **(Recommended)** Nemotron 3.5 multilingual at the 560 ms chunk size, subject to the measurement gate in Question 3. One model covers English and Canadian French. If the measurements fail on a target device, the fallback candidate is the English-only Nemotron or a smaller zipformer, decided from the measurements.
B) The small English zipformer as the default, with Nemotron as an optional larger download.
C) The English-only Nemotron 0.6B (2026-04-25 build) first, with multilingual later.
D) Other (please describe after [Answer]: tag below)

[Answer]: D - let's check huggingface for new models and options that have the featureset we need. Cactus-compute are doing interesting things.

### Question 2 (revised 2026-12-06, after the Hugging Face and Cactus check)
The refresh is in `aidlc-docs/construction/spikes/stt-model-survey-2026-12-06.md`. Two candidates have the feature set: local, streaming captions in English and Canadian French, with punctuation.

| | Nemotron 3.5 ASR Streaming 0.6B (sherpa-onnx) | Whistle (Cactus) |
|---|---|---|
| Size | 475 MB download, about 650 MB on disk | **16.9 MB**, small enough to bundle in the app |
| Streaming | True online transducer | Re-decode streaming: commits words once two passes agree |
| Languages | 40 locales, including en and fr-CA | 7, including en and fr |
| Integration | Existing `sherpa_onnx` Flutter plugin (upgrade to 2.0.x) | **New first-party `dart:ffi` plugin** over `libcactus.a` (all our platforms except Intel Macs) |
| Licence | OpenMDW-1.1 (unread) | Apache-2.0 |
| Extras | Language set per stream | Keyword biasing, word timestamps |

Which candidate does the unit pursue?

A) **(Recommended)** A bake-off, both measured in the Question 3 spike on the Pixel 6, the iPhone 11 Pro and this Mac. The measures are first-partial and commit latency, real-time factor, peak RAM, 15-minute thermals, and accuracy on the same English and French test clips. The spike report picks the primary model against thresholds set at NFR Requirements. If Whistle wins, it is bundled and Question 4's download step only applies to an optional larger model. Parakeet Unified EN and the Vosk-ONNX small models stay as noted alternatives, measured only if both leaders fail.
B) Whistle as the primary, bundled in the app. The spike only confirms it on the three devices, and Nemotron becomes an optional larger download later.
C) Nemotron 3.5 as the primary (the original recommendation). Whistle is recorded for a later unit.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

> **Note on Question 4.** You answered Question 4 "A" (download onboarding, device recogniser meanwhile). If Question 2 ends with a bundled Whistle, captioning works with a local model from the first launch. Question 4's download step would then only offer an optional larger model, and the first-run fallback to the device recogniser would not be needed. Question 4 is revisited when the spike report lands; nothing is changed now.

## Question 3
How are the vendor numbers verified before the design depends on them?

Spike 1.4's Q8 already plans to measure Nemotron on phones but was never approved or run. The target devices are the Pixel 6 (Android 17), the iPhone 11 Pro (iOS 16.3.1, the TestFlight gate phone) and this Mac.

A) **(Recommended)** Re-scope Spike 1.4 Q8 into a short throwaway measurement spike run before NFR Requirements is approved. It records RTF, first-partial latency, peak RAM, thermals over 15 minutes, and app-size and download impact on all three devices. It also covers reading the OpenMDW-1.1 licence text (Spike 1.4 exit item 7a). Spike code never merges (the Q5:A precedent).
B) No spike: NFR Requirements drafts on the vendor figures, flagged (the Unit 5 / Spike 2.1 precedent), and the device pass in Build and Test verifies them.
C) Run the full Spike 1.4 plan (Whistle, Parakeet, Nemotron) first.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 4
What happens the first time a user starts captioning with no model installed?

The owner's stated expectation (#59) is captioning with a downloaded local model and no Apple Dictation prerequisite.

A) **(Recommended)** An onboarding step offers the model download (size shown, Wi-Fi recommended, the existing 100 MB confirmation gate). While the download runs or if it is declined, captioning uses the device recogniser, clearly labelled as the fallback. Captioning switches to the local model at the next session after the download finishes.
B) Bundle a small model in the app so captioning works offline from the first launch, with the larger model offered as an upgrade.
C) Captioning is blocked until the model is downloaded. No fallback at first run.
D) Silent fallback to the device recogniser, with the model offered later from Settings.
E) Other (please describe after [Answer]: tag below)

[Answer]: A for all environments, not only iOS, but android, mac, windows and linux as well.

## Question 5
When does Zip Captions on mobile fall back to the device recogniser?

A) **(Recommended)** Only when there is no installed local model that covers the session's locale, or when the local engine fails to initialise (corrupt model, out of memory). The fallback stays fail-closed on-device (Unit 10 Amendment 02). The screen shows which engine is active. A mid-session local-engine failure stops the session with a notice rather than switching engines silently.
B) As A, but a mid-session failure switches to the device recogniser automatically and keeps captioning.
C) The user chooses the engine in Settings; there is no automatic fallback.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 6
Can the user pick the engine by hand?

A) **(Recommended)** Not in this unit. Selection is automatic (Question 5). Settings shows the active engine and offers model management (download, delete, storage used). A manual override is a Backlog item.
B) Yes: a Settings picker with Automatic, Local model and Device recogniser.
C) Other (please describe after [Answer]: tag below)

[Answer]: B, and ensure the design allows us to spec multiple options that the user can choose from

## Question 7
How does Zip Broadcast handle several audio inputs?

Zip Broadcast creates one engine per audio input (`sttEngineFactory(sourceId)`). One recogniser per input would load the about-650 MB model once for each input.

A) **(Recommended)** One shared `OnlineRecognizer` per loaded model, with one stream per input. The model's memory is paid once, and each input keeps its own `SttEngine` instance and results. Functional Design defines the sharing and its lifecycle.
B) One recogniser per input; simplest, and memory grows with each input.
C) Limit Zip Broadcast to one captioned input in this unit.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 8
Which desktop platforms does this unit deliver for Zip Broadcast?

A) **(Recommended)** macOS is delivered and verified on this Mac (the Zip Broadcast alpha target). Windows and Linux compile and pass CI with the engine registered; on-device verification there waits for a later unit.
B) macOS, Windows and Linux, all verified on real machines.
C) macOS only; Windows and Linux keep the debug fake.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 9
Does Zip Broadcast get the 5-minute stop-after-silence rule (Unit 10 Amendment 05, Backlog BR-U10-54)?

The Backlog entry says the next unit that changes Zip Broadcast's recording decides.

A) **(Recommended)** No. A broadcast runs until the broadcaster ends it; long quiet stretches are normal in an auditorium. The dashboard already shows when captions are inactive.
B) Yes, the same rule as Zip Captions.
C) Yes, but as a broadcaster setting that is off by default.
D) Other (please describe after [Answer]: tag below)

[Answer]: A, but let's include an option that users can enable for an automatic pause-after-silence and a configurable time input with a default of 5 that sets the number of minutes of silence before automatic pause.

## Question 10
Where are model files downloaded from?

This is settled at Infrastructure Design. The question records the default the design starts from.

A) **(Recommended)** The k2-fsa GitHub release assets, with every file's SHA-256 pinned in the in-app catalog and verified before the model is used (supply-chain control, Security Baseline). A self-hosted mirror is a later option behind the same catalog.
B) A project-controlled mirror (for example Supabase Storage on the staging or production backend) from the start.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 11
Which dependency upgrades does this unit carry?

The unit is the first code to import `record` and the first production use of `sherpa_onnx`. Both upgrades also add Swift Package Manager support for two of the four plugins in #57.

A) **(Recommended)** Upgrade `sherpa_onnx` from 1.12.36 to 2.0.x (Nemotron needs 1.13.5 or later) and `record` from 5.2.1 to 7.x (this also removes the `record_platform_interface` override in the root `pubspec.yaml`), each with a SECURITY-10-style record. `permission_handler_apple` and `flutter_secure_storage` stay in the separate dependency-hygiene change.
B) Do all four #57 plugin upgrades in this unit.
C) A separate prerequisite change upgrades `sherpa_onnx` and `record` before this unit starts.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 12
What happens to the parked on-device multilingual STT unit (Parakeet TDT v3, simulated streaming)?

Its own 2026-10-25 revision proposal already suggested splitting it: a "Unit A" that activates the sherpa streaming engine (this unit) and a "Unit B" that keeps Parakeet as an optional accuracy tier.

A) **(Recommended)** This unit is that "Unit A". The parked unit becomes "Unit B": it stays parked and unnumbered, and is revisited only if the measurements show Nemotron's Dutch, Polish or German accuracy is not good enough. Its Functional Design artifacts stay as written.
B) Close the parked unit; this unit replaces it entirely.
C) Fold Parakeet into this unit as a second engine.
D) Other (please describe after [Answer]: tag below)

[Answer]: A
