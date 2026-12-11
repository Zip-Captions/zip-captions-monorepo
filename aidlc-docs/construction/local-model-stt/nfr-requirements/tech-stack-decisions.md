# Unit 15 Tech Stack Decisions

| Area | Decision | Rationale and notes |
|---|---|---|
| Speech runtime | `sherpa_onnx` 2.0.3, exact pin; replaces 1.12.36 | Spike S6: resolves with the monorepo, builds on iOS through Swift Package Manager, iOS minimum 13.0, universal macOS library (Intel too). The upgrade removes #77's macOS floor. Not dSYM-shipping (#55 stands) |
| Model | Nemotron 3.5 streaming, int8, 560 ms | Owner decision 2026-12-09 (Q2); catalog built for several models, one ships |
| Capture | `record` 7.2.0 (PCM16, 16 kHz, mono); remove the root `record_platform_interface: 1.2.0` override in the same change | The override still wins over the 2.2.0 that `record` 7 expects. Whether `record` 7 opens several input devices on macOS is unverified (SCAL-02) |
| Memory probe | `device_info_plus` (12.4.0 resolves in `zip_core` by dry-run, 2026-12-09), version fixed at the SECURITY-10 record | Q6. Its per-platform physical-memory fields are not yet verified; NFR Design confirms them. Unreadable values count as met; a platform channel needs a repo issue, not code |
| Decode isolation | `dart:isolate`, one long-lived isolate per recogniser; no new package | Q2. FFI recogniser objects cannot cross isolates, so the isolate owns the recogniser and the stream objects; NFR Design defines the message protocol |
| Download | Existing `dio`, resumable, foreground | No background-download or connectivity package (Functional Design Q9) |
| Hashing and extraction | Existing `crypto` and `archive`; extraction must use bounded memory | The current code decompresses the whole archive into memory (F1). Whether `archive` 3.6.x can stream `.tar.bz2` within the bound, or another approach is needed, is a NFR Design question |
| Free-space check | None; no new package | Q7 |
| Wake lock | Existing `wakelock_plus` | Unchanged |
| Property-based testing | Existing shim `test/helpers/pbt.dart` in each package; no new dependency | Q11. `glados` 1.1.7 (2023-12-04) needs SDK below 3.0.0. `kiri_check` 1.4.0 does not resolve (needs `test`; conflicts with Flutter 3.47's `test_api` pin and `zip_captions`'s `build_runner ^2.16.2`). `property_testing` and `dartproptest` resolve but have almost no adoption. Revisit `kiri_check` if the pins ever allow |
| Rejected | Whistle and the Cactus runtime; per-platform memory channels; a connectivity package; a free-space package; telemetry | Out of scope or not needed (Q5 to Q10) |

New dependencies in this unit: `device_info_plus`. Changed: `sherpa_onnx`, `record`. Each needs its SECURITY-10 record before Code Generation.
