# Handoff: Functional Design -> NFR Requirements
**Unit**: local-model-stt (Unit 15)
**Date**: 2026-12-09

## Decisions Made
- Nemotron 3.5 (int8, 560 ms, `sherpa_onnx` 2.0.3) is the one shipped local engine; the catalog is built for several models (C3).
- The catalog is one JSON file bundled in the app; no run-time catalog request (Q4). Entry shape: identity, files, hard limits, languages, measurements; labels derived, never stored (Q5).
- Explicit engine choice that cannot be used blocks the start with actions; nothing is substituted. Automatic falls back to the device recogniser on phones only, per session (Q1, Q2). Desktop has no fallback.
- Download is foreground and resumable; the archive digest is checked, then per-file hashes are recorded; each start checks sizes only (Q9, Q10).
- Zip Broadcast: an errored input is paused until Retry or session resume; all inputs lost pauses captioning (Q12). One session language (Q13).
- Silence: one setting, whole minutes 1 to 60, default 5; ZC stops, ZB pauses by hand-resume (Q14).
- Intel Macs are offered the model with an untested-hardware banner and no button; the performance-report feature goes in the Backlog beside S-30 (Q15).
- A silent lead-in parameter (default 0.5 s) guards the first word; Build and Test sets the French value (Q16).
- `SttEngine`, `SttResult` and the caption bus do not change. The engine uses `SttErrorSource` with existing kinds.

## Key Entities / Components
| Name | Type | Constraint for Next Stage |
|---|---|---|
| ModelEntry and its parts | Catalog data | Hard limits include 3.5 GB memory (Q7); measurements per language and device class |
| SelectionResult resolver | Pure function in `zip_core` | Deterministic, order-independent (TP-1 to TP-3) |
| Model installer | Service | Streamed extraction with bounded memory; 1.1 times size cap; manifest written last |
| Local engine | `SttEngine` plus `SttErrorSource` | Emits changed text only; flushes on stop; shared recogniser, one stream per input |
| PCM capture service | Service (`record` 7.x) | 16 kHz mono PCM16; handles views and odd-length chunks |
| SilencePolicy | Shared setting | Per-app default and action |

## Constraints
- NFR Requirements must set targets, not re-derive the design: caption delay measured end to end against NFR-1.1; about 1 GB engine memory on phones; the iPhone 11 Pro is a test case, not a promise.
- Both dependency records (SECURITY-10) are needed before Code Generation.
- No recognised text in logs or test output (SECURITY-03, TP-15).

## Open Questions for Next Stage
- Decode off the UI thread, and the thread count (source: spike, RTF 0.26 to 0.30 on phones).
- A sustained-session thermal test from a cold start (source: iPhone reached serious after about 50 minutes).
- A physical-memory probe and a free-space check; both may need a package or platform channel (source: F9, BR2.4).
- Low-end Android memory floor (source: spike open items).
- How many ZB inputs are supported, and whether `record` 7 opens several input devices at once on macOS (source: unverified).
- Capture processing defaults, BR6.5 (source: derived).
- Provisional label thresholds, BR2.7 (source: derived).
- Whether the licence needs an explicit acceptance step (source: OpenMDW-1.1, settled with Infrastructure Design).
- Dart property-based testing framework, PBT-09 (source: extension rule).
