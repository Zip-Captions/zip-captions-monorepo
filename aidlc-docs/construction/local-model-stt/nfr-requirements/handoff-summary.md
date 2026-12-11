# Handoff: NFR Requirements -> NFR Design
**Unit**: local-model-stt (Unit 15)
**Date**: 2026-12-09

## Decisions Made
- Caption delay is measured end to end: p90 at or below 1.0 s, no chunk more than 2.0 s behind live, on both phones and a Mac (PERF-01).
- Decoding runs in one long-lived background isolate that owns the recogniser; 4 threads, a named constant (PERF-02).
- Load budget 4 s phones, 3 s Mac, reported not blocking; the UI shows a spinner and a "loading the model" message (PERF-03).
- Sustained test: 60 minutes per phone from a cold start; memory rise at most 10% after 15 minutes; actual temperatures where the platform gives them (PERF-04).
- Memory: catalog floor 3.5 GB on every platform; unreadable counts as met; no denylist; `device_info_plus` is the only probe; no free-space pre-check (REL-02 to REL-05).
- ZB supports up to 4 inputs (named constant); 2 verified on the Mac; limit 1 on macOS if `record` 7 cannot open two devices (SCAL-01, SCAL-02).
- No telemetry; non-text debug logs only; PBT reuses the shim, no shrinking (OBS-01, TEST-02).

## Key Entities / Components
| Name | Type | Constraint for Next Stage |
|---|---|---|
| Decode isolate | Component | Owns the recogniser and streams (FFI objects cannot cross isolates); NFR Design defines the message protocol and the restart-after-crash behaviour |
| Model installer | Service | Streamed extraction with bounded memory; decide whether `archive` 3.6.x can stream `.tar.bz2` or another method is needed (F1) |
| Physical-memory probe | Adapter over `device_info_plus` | Confirm per-platform memory fields; unreadable is a valid value |
| Dependencies | `sherpa_onnx` 2.0.3, `record` 7.2.0, `device_info_plus` | One SECURITY-10 record each, approved before Code Generation; remove the `record_platform_interface` override |

## Constraints
- Do not re-derive the approved design. `SttEngine`, `SttResult` and the caption bus do not change.
- No recognised text in logs or test output (TP-15).
- Provisional until Build and Test: capture processing off (BR6.5), label thresholds (BR2.7), the French lead-in (BR10.2).

## Open Questions for Next Stage
- Isolate message protocol, thread-count placement and what happens if the isolate dies (source: PERF-02).
- Streaming extraction method within the memory bound (source: F1).
- Whether `device_info_plus` reports physical memory on all five platforms; a repo issue if not (source: Q6).
- iOS temperature: confirm the platform exposes a level only, and name the sampling API for each platform (source: PERF-04).
- Whether the licence needs an explicit acceptance step (source: OpenMDW-1.1; settled with Infrastructure Design).
- Whether `record` 7 opens two input devices at once on macOS (source: unverified; Build and Test).
