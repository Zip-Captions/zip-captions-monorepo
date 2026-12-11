# Unit 15 NFR Requirements: Local-Model Speech Engine

**Stage**: NFR Requirements. **Stories**: S-24 (AC24.1 to AC24.12). **Design**: `../functional-design/` (approved 2026-12-09), cited as BRn.n and TP-n.
**Answers**: `construction/plans/local-model-stt-nfr-requirements-plan.md` (Q1 to Q12). **Evidence**: `construction/spikes/unit15-measurement-spike-report.md`.
**IDs**: each row is `NFR-U15-<category>-nn` and names the inception requirement it refines (P2 = `phase2-requirements.md`, P1 = `phase1-requirements.md`, both number from NFR-1). The inception numbers collide, so the prefix is kept.
**Notation**: Zip Captions is ZC, Zip Broadcast is ZB. "Floor devices" are the iPhone 11 Pro (iOS 16.3.1, 3.8 GB) and the Pixel 6 (Android 17, 7.6 GB). Targets with a measurement are checked at Build and Test; a miss is reported as a finding, never passed silently.

## 1. Performance

| ID | Refines | Requirement |
|---|---|---|
| NFR-U15-PERF-01 | P2 NFR-1.1, P1 NFR-1.1 | Caption delay is measured end to end, from an audio chunk reaching the engine to the delivered `SttResult`, not from engine self-reports. Target: p90 at or below 1.0 s, and no chunk more than 2.0 s behind live. Measured on both floor devices and on a Mac at Build and Test (Q1) |
| NFR-U15-PERF-02 | P1 NFR-1.3, P2 NFR-1.2 | Decoding runs in one long-lived background isolate that owns the recogniser, so it never blocks the user interface. Four decode threads on every platform, held in one named constant (`localEngineThreads`), not a literal (Q2) |
| NFR-U15-PERF-03 | P1 NFR-1.1 | Start captioning to "listening": within 4 s on the phones and 3 s on the Mac, measured at Build and Test. Over budget is reported, not blocking (Q3). While the model loads, the screen shows a loading spinner and a message saying the model is loading (BR11.5). The install itself shows progress for each step (verifying, unpacking) and may take minutes on a phone (estimate 1.5 to 2.5 minutes for unpacking; added at NFR Design approval, measured at Build and Test) |
| NFR-U15-PERF-04 | P1 NFR-1.2, P2 NFR-1.4 | Sustained session, one per floor device at Build and Test: 60 minutes continuous, from a cold start, screen on, on charge, real recorded speech played in a loop (Q4). Pass: no process kill; no chunk more than 2.0 s behind live; resident memory rising by no more than 10% after the first 15 minutes. Heat is recorded every 5 s as an actual temperature where the platform provides one (Android: battery temperature in degrees Celsius with the thermal status), otherwise as the platform's thermal level (iOS exposes a level only, as far as I know; to be confirmed against the platform documentation at NFR Design). "Serious" is recorded, not a failure |
| NFR-U15-PERF-05 | P1 NFR-1.3, P2 NFR-1.2 | Memory budget for the engine on phones is about 1 GB (spike: 0.9 to 1.15 GB). The iPhone 11 Pro is recorded as the floor device that passed. It is a test case, not a promise (Q7 of Functional Design) |
| NFR-U15-PERF-06 | P1 NFR-1.3 | ZB decode cost per added input is measured and reported at Build and Test (SCAL-01). No separate CPU target is set; the unmeasured cost is the reason (the spike measured one stream) |

## 2. Security

| ID | Refines | Requirement |
|---|---|---|
| NFR-U15-SEC-01 | P2 NFR-3.3, P1 NFR-2.1 | No recognised text, audio or transcript appears in logs, telemetry, crash reports, analytics or test output. TP-15 checks this with the root logger at the finest level (BR11.7) |
| NFR-U15-SEC-02 | P1 NFR-2.1, NFR-2.2 | Audio is processed on the device and never leaves it. Recognition works offline once the model is installed. The only network use added by this unit is the model download, over https (BR4.4), which carries no audio or text |
| NFR-U15-SEC-03 | SECURITY-10 | Exact-version records are approved before Code Generation for `sherpa_onnx` 2.0.3, `record` 7.2.0 and `device_info_plus` (BR13.1, Q6). Locations follow the existing records (`construction/<unit>/functional-design/*-security-10.md`) |
| NFR-U15-SEC-04 | SECURITY-05, -11, -13 | The archive digest is checked before extraction; extraction rejects unsafe entries, links and oversize content with bounded memory (BR4.6); a per-file manifest is written last and sizes are checked at each start (Q10). A same-size swap by someone with access to app storage is accepted |
| NFR-U15-SEC-05 | OpenMDW-1.1 | The model's licence name and a link to a page the project controls are shown at the first-run step, the download confirmation and the picker. Whether an explicit acceptance step is needed is settled at Infrastructure Design with the hosting choice |
| NFR-U15-SEC-06 | SECURITY-01 | Model files live in app-private storage and are excluded from backups |

## 3. Scalability

| ID | Refines | Requirement |
|---|---|---|
| NFR-U15-SCAL-01 | P1 NFR-1.3 | ZB supports up to 4 audio inputs on one shared recogniser, one stream each; the limit is a named constant (`maxBroadcastInputs`). Build and Test verifies 2 inputs on the Mac and records the decode cost per added stream (Q9) |
| NFR-U15-SCAL-02 | (Q9) | If `record` 7 cannot open two input devices at once on macOS, the limit on that platform is 1, the picker says so, and nothing fails silently. The unverified claim is checked at Build and Test |
| NFR-U15-SCAL-03 | Unit definition C3 | The catalog and picker handle several models; one ships. A second model must be a catalog row plus an engine registration, with no change to the selection or install code |

Phase 2 NFR-2.1 (viewer scale) is N/A: this unit adds no transport.

## 4. Reliability

| ID | Refines | Requirement |
|---|---|---|
| NFR-U15-REL-01 | P2 NFR-4.1 | Engine, capture and install failures never crash either app. Each surfaces a specific, user-understandable state, using `SttErrorSource` with existing error kinds (BR1.9, BR13.2) |
| NFR-U15-REL-02 | (Q5) | The catalog's 3.5 GB physical-memory limit is the only control for low-memory phones. Where memory can be read, Automatic filters on it; where it cannot, the limit counts as met (BR2.4) and the first-run notice says the model needs about 1 GB of free memory. No device allowlist or denylist |
| NFR-U15-REL-03 | (Q6) | Physical memory is read with `device_info_plus` only. On any platform where it reports no memory, the value is unreadable (REL-02) and a repository issue is opened for a platform channel; no channel is built in this unit |
| NFR-U15-REL-04 | (Q7) | No free-space pre-check and no new package. The confirmation states about 1.5 GB free is needed (changed from 1.2 GB at NFR Design approval, 2026-12-09: the measured peak is about 1.4 GB). A write that runs out of space stops the install, removes partial files and reports `notEnoughStorage` (BR4.x) |
| NFR-U15-REL-05 | (Q8) | The 3.5 GB floor applies on every platform. "Not tested on a phone below 4 GB" is an accepted risk, recorded here and in the Build and Test report; a low-end Android test is run only if the owner supplies a device |
| NFR-U15-REL-06 | P2 NFR-4.1 | Download is foreground, resumable and verified; an interrupted or corrupt install never counts as installed (TP-11, TP-13) |

## 5. Observability

| ID | Refines | Requirement |
|---|---|---|
| NFR-U15-OBS-01 | P2 NFR-6.2, NFR-3.3 | No telemetry and no analytics. Debug-level local logs carry non-text facts only: engine id, model version, load time, a result counter, error kind (Q10). Never text, audio, or file paths of user data |
| NFR-U15-OBS-02 | P1 NFR-1.2 | Build and Test measurement output (delay, memory, temperature) is written to local reports containing numbers only |

No diagnostics screen is built (Q10 = A). The anonymous performance report stays a Backlog item beside S-30.

## 6. Testing

| ID | Refines | Requirement |
|---|---|---|
| NFR-U15-TEST-01 | P1 NFR-4.1, P2 NFR-7.1 | At least 80% coverage per package |
| NFR-U15-TEST-02 | P1 NFR-4.2, P2 NFR-7.2 | TP-1 to TP-15 are implemented as property tests using the project's `test/helpers/pbt.dart` shim in `zip_core`, `zip_captions` and `zip_broadcast`. The shim has seeded, reproducible trials and no shrinking (accepted since Unit 2). Generators for catalog, device, locale and byte chunks are added to its helpers (Q11) |
| NFR-U15-TEST-03 | P1 NFR-4.4, P2 NFR-7.3 | The engine is testable without a model or a network through the adapter seam and fakes |
| NFR-U15-TEST-04 | (Q12) | Capture processing (echo cancellation, noise suppression, gain) is off by default (BR6.5). The label thresholds (BR2.7) stay provisional code constants. The lead-in value for French (BR10.2) is set from real-phone measurements. Build and Test checks all three |
| NFR-U15-TEST-05 | PBT-08 | Seeds are logged at Build and Test |

## 7. Carried unchanged

Wake lock while captioning (P1 NFR-3.3) and screen on during captioning (project constraint) apply as in Unit 10. The 100 MB download confirmation applies. Whistle and the Cactus runtime are out of scope.

## 8. Extension compliance

| Rule | Status |
|---|---|
| SECURITY-03 | Compliant: SEC-01, OBS-01 |
| SECURITY-05 | Compliant: SEC-04 |
| SECURITY-10 | Gated: SEC-03 (three records before Code Generation) |
| SECURITY-13 | Compliant: SEC-04 |
| SECURITY-15 | Compliant: REL-01, REL-04 |
| Other Security Baseline rules | N/A or unchanged from Functional Design section 13 |
| PBT-09 | Compliant: TEST-02 (shim reused; `glados` 1.1.7 needs SDK below 3.0.0, `kiri_check` does not resolve with Flutter 3.47 and `build_runner ^2.16.2`) |
| PBT-08 | Deferred to Build and Test: TEST-05 |

No blocking finding.
