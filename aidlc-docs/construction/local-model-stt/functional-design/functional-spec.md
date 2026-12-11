# Functional Specification: Unit 15, Local-Model Speech Engine

**Stage**: Functional Design. **Stories**: S-24 (AC24.1 to AC24.12). S-25 to S-30 are out of scope. Entities are in `entities.md`, rules in `rules.md` (cited as BRn.n).
**Contracts**: `SttEngine`, `SttResult` and the caption bus are unchanged. The local engine uses the existing sibling capability `SttErrorSource` and the existing error kinds.
**Notation**: Zip Captions is ZC, Zip Broadcast is ZB.

## 1. Engine resolution (every start)

Inputs: `EngineChoice`, the catalog, `DeviceProfile`, each model's installed state, the session language.

| Step | Action |
|---|---|
| 1 | Read the stored choice; an unknown value is automatic (BR1.1). |
| 2 | Resolve the session language to a model tag per model (section 8). |
| 3 | Build candidates: hard limits pass, language covered (BR3.1). |
| 4 | Apply the decision table below. |
| 5 | Return a `SelectionResult` with a reason (BR3.3). |

| Choice | Situation | Phone | Desktop (ZB) |
|---|---|---|---|
| Automatic | Candidate installed and ready | useLocal (best ranked) | useLocal |
| Automatic | Candidates exist, none installed | useDeviceFallback, offer download | needsDownload (waiting) |
| Automatic | No candidate: hardware | useDeviceFallback, reason deviceBelowRequirements | noEngine, banner BR9.1 |
| Automatic | No candidate: language | useDeviceFallback, reason languageNotCovered | noEngine, message noModelCoversLanguage |
| Automatic | Local engine fails to start | useDeviceFallback for this session, reason localFailedUsingDevice | blocked: retry, check model |
| Local(m) | m ready | useLocal | useLocal |
| Local(m) | m not installed, corrupt, unsupported here, language not covered, or fails to start | blocked with actions, stored choice kept | same |
| Device | Language supported on the device | useDeviceChosen | not valid, read as automatic |

After step 5 the start continues with section 5 (session start). Every outcome satisfies BR1.9.

## 2. First-run offer and download

1. On first launch of either app, show the first-run step once: the size, the licence name and link, Wi-Fi recommended, **Not now** (BR4.1).
2. On Download, show the confirmation: size, licence, Wi-Fi recommended, and the visible warning that the app cannot tell Wi-Fi from mobile data (BR4.2). The user confirms.
3. Start the download (section 3). The screen stays awake while the download view is visible (BR4.3).
4. When the model is ready: ZC and ZB mark it installed; a session already running on the fallback shows modelReadyNextStart (BR1.8); a ZB pending start proceeds (BR4.11).
5. Not now: the first-run step ends. On a phone, the next Start captioning with no model offers the download once per launch and otherwise runs the fallback. On ZB, captioning waits and Start captioning offers the download again.

## 3. Model install: state machine

States: absent, downloading, paused, verifying, extracting, installed, corrupt.

| From | Event | To | Notes |
|---|---|---|---|
| absent | Download confirmed | downloading | https only (BR4.4) |
| downloading | Connection lost or app suspended | paused | Partial file kept |
| paused | Resumed | downloading | Range request; partial from an older modelVersion is discarded (BR4.10) |
| downloading | Cancel | paused | Partial kept; Remove download returns to absent |
| downloading | Last byte received | verifying | |
| verifying | Digest matches, or no digest published | extracting | BR4.5 |
| verifying | Digest differs | absent | Archive deleted; failure integrity; fresh download offered |
| extracting | All entries written, manifest written last | installed | BR4.6, BR4.7; archive deleted |
| extracting | Unsafe entry, size cap hit, or no space | absent | Temporary directory removed; failure unsafeArchive or notEnoughStorage |
| installed | Start-time check finds a missing file or size difference | corrupt | BR5.2 |
| installed | Load fails and a hash differs | corrupt | BR5.3 |
| corrupt | Download again | downloading | Old files removed first |
| installed | Remove (not in use) | absent | BR4.10 |

## 4. Readiness check

1. Manifest present? No: the model is absent.
2. Every listed file present with its recorded size? No: corrupt, not loaded (BR5.2).
3. Initialise the engine (loads the model). Success: ready.
4. Load failure: hash every file against the manifest. A difference: corrupt. All match: loadFailed, handled by BR1.5 or BR1.6 (BR5.3).
5. The Check model action runs the hashes of step 4 on demand, with progress and cancel (BR5.4).

## 5. Session start and the audio pipeline (one input)

1. Resolve the engine (section 1). A blocked, needsDownload or noEngine outcome ends the start with its message and actions.
2. Check microphone permission (existing Unit 10 flow).
3. Show the preparing state while the model loads (about 1.7 to 2.8 s on the phones, BR11.5). Share the loaded recogniser if one exists.
4. Open the capture (BR6.1, BR6.3).
5. Create a stream, set its language tag (BR7.2), feed the silent lead-in (BR10.1).
6. For each captured chunk: convert to samples (BR6.2), give them to the stream, then decode while a step is ready.
7. After decoding, read the current text. Deliver an interim result only when it is non-empty and changed (BR11.1). On an endpoint, deliver a final result and reset the stream (BR11.2).
8. The session manager and recording notifier behave as in Unit 10: results reach the caption bus, the inactivity timer is armed and restarted by each delivered result (BR8.4), the wake lock is held.
9. The engine in use is shown (BR1.7).

**Pause**: feed the tail, deliver the pending text as final, release the stream, close the capture (BR11.3, BR6.3). **Resume**: reopen the capture and begin again at step 5. **Stop**: as pause, then dispose; the recogniser is released when the last stream's engine is disposed (BR11.5).

**Interruption (phone)**: the capture reports interrupted, the session pauses with audioInterrupted, the user resumes by hand (BR6.4).

**Mid-session failure**: the engine reports a lasting error through `SttErrorSource`. ZC stops the session with a notice (BR1.7). The one automatic restart of REL-U2.1 still applies to errors reported as engine errors, as today.

## 6. Zip Broadcast inputs

Per-input state machine:

| From | Event | To |
|---|---|---|
| starting | Capture open, stream created | active |
| starting | Capture or stream fails | error |
| active | Session paused (manual or automatic) | paused |
| paused | Session resumed | active |
| active | Capture lost, permission revoked, native failure | error |
| error | Retry on that input, or session resume | starting |

Session state is derived from the inputs:
- At least one input active: the session is active (BR12.2). Errored inputs show their error and send no results.
- Every input in error: the session pauses with inputLost, the broadcast stays live, viewers see captions paused (FR-7.4), the broadcaster resumes by hand (BR12.3).
- Start with some inputs failing: continue with the rest; with all failing: stay idle with a failure (BR12.4).
- ZB listens to `SttErrorSource` on every engine; today it does not (BR11.6).
- Results are tagged with the input id as today (BR11.4).

## 7. Silence handling

1. One `SilencePolicy` is read by the recording logic of each app (BR8.1).
2. ZC (enabled, stop): the existing timer stops the session after the set minutes (BR8.2).
3. ZB (disabled by default, pause): when enabled, one session-level timer, restarted by any input's delivered result, pauses every input after the set minutes. The state records that the pause was automatic; the dashboard says so; the broadcaster resumes by hand (BR8.3, BR8.4).
4. A changed setting restarts or cancels the timer at once (BR8.5).

## 8. Language resolution

1. Normalise the session locale: lower-case, `_` to `-`.
2. Find an exact `appLocaleId` in the model's languages: use its `modelTag` (en-CA gives en-US).
3. Otherwise find the language part: use that language's `defaultModelTag`.
4. Otherwise the language is not covered (BR1.10).
5. The tag is set on the stream and fixed for the session (BR7.2). ZB uses one language for all inputs (BR7.3).

## 9. Notices

| Notice | Where | When | Rule |
|---|---|---|---|
| noEngineAvailable | ZB banner | No catalog model passes the hard limits and there is no device recogniser | BR9.1 |
| untestedHardware | ZB banner, dismissible until next launch | The applying model has no measurement for this device class | BR9.2, BR9.3 |
| fallbackInUse | Session screen | Device recogniser chosen by Automatic | BR1.7 |
| modelReadyNextStart | Session screen | A model finished downloading mid-session | BR1.8 |
| audioInterrupted | Session screen | Microphone taken on a phone | BR6.4 |
| autoPaused | ZB dashboard | Silence pause | BR8.3 |
| inputLost | ZB dashboard | Every input in error | BR12.3 |

Labels in the picker come from BR2.7: accuracy for the user's language, how quickly captions appear, size, memory, with not yet tested where no measurement exists.

## 10. Choices I derived and want you to check

These are not in your answers. Each is marked D in `rules.md` or follows from findings.

1. **BR9.1 phones**: no banner on phones, because the device recogniser always works there.
2. **BR9.2 scope**: the untested banner applies to any desktop device class without a measurement, so Windows and Linux get it as well as Intel Macs.
3. **BR6.5**: echo cancellation, noise suppression and gain off by default, pending real-device checks.
4. **BR4.3**: Cancel keeps the partial download.
5. **BR4.11**: the pending ZB start proceeds by itself on install.
6. **BR2.4**: a hard limit on an unreadable device value counts as met. Memory in particular has no standard reading in Dart, so NFR Requirements must choose a probe or accept the risk.
7. **BR2.7**: the label tier thresholds are provisional.
8. **Engine ids**: the stored choice and the local engines are identified by model id; the old stored engine id is read as automatic.

## 11. Carried to NFR Requirements and later

- Decode off the user-interface thread; thread count; the sustained-session thermal check from a cold start; the memory floor on a low-end Android phone.
- A free-space check and a physical-memory probe (new dependency or platform channel, each with its SECURITY-10 record).
- How many ZB inputs are supported, and whether `record` 7 opens several input devices at once on macOS (unverified).
- Whether the OpenMDW-1.1 licence needs an explicit acceptance step beyond showing its name and link. Infrastructure Design confirms this with the choice of where the files are hosted.
- The lead-in value for French (BR10.2).

## 12. Testable Properties (PBT-01)

| Id | Component | Category | Property |
|---|---|---|---|
| TP-1 | Automatic selection | Invariant | The chosen model passes every hard limit and covers the session language, for any generated catalog and device |
| TP-2 | Automatic selection | Commutativity | Reordering the catalog entries never changes the result; ties end at modelId (BR3.4) |
| TP-3 | Automatic ranking | Oracle | The ranking equals a simple sort by the BR3.2 key written separately in the test |
| TP-4 | Locale resolution | Idempotence | Resolving an already resolved tag gives the same tag; case and separator variants give the same result; the result is always one of the model's tags |
| TP-5 | Catalog | Round-trip | Serialising then parsing any valid catalog gives an equal catalog; an unknown schema version is rejected |
| TP-6 | Label derivation | Invariant | Monotonic: a lower error rate, delay, memory or size never gives a worse tier |
| TP-7 | PCM conversion | Oracle | For any bytes split into chunks at any offsets, including odd lengths and buffer views, the samples equal converting the whole byte string at once |
| TP-8 | Result emission | Invariant | For any sequence of recogniser texts, no two consecutive delivered results are equal, and none is empty |
| TP-9 | Silence timer | Stateful | A model of the timer (arm, result, pause, setting change) matches the real timer over generated command sequences; repeated identical text never restarts it |
| TP-10 | Silence setting | Idempotence | Clamping a value to 1 to 60 twice equals clamping once |
| TP-11 | Install state machine | Stateful | Over generated sequences of interruption, resume, mismatch and cancel, a model is installed only after a verified, complete extraction with a manifest; no sequence leaves a half-installed model counted as installed |
| TP-12 | Extraction | Invariant | For generated entry names, no extracted path escapes the model directory, and extracted size never exceeds the cap |
| TP-13 | Readiness | Invariant | Removing a file or changing any file's size always yields corrupt |
| TP-14 | Input state machine | Stateful | A model of the per-input states matches the real one; an errored input never delivers a result; all inputs in error always yields a paused session |
| TP-15 | Logging | Invariant | For generated transcript text, no log record from a session contains it (as in Unit 10, with the root logger at the finest level) |

Components with no PBT properties identified: the first-run offer and the banners (display rules, covered by example tests); the download transport itself (an external service call; covered by example tests and the state machine in TP-11). PBT-10: each TP above is paired with example tests for the business-critical paths (AC24.1 to AC24.9) at Code Generation.

## 13. Security Baseline compliance (design level)

| Rule | Status | Note |
|---|---|---|
| SECURITY-01 | Compliant | Model files are app-private and excluded from backups; no data store of ours holds secrets. The platform encrypts app storage at rest |
| SECURITY-02 | N/A here | No network intermediary is added by this unit. Where the model files are hosted is decided at Infrastructure Design |
| SECURITY-03 | Compliant | BR11.7, BR5.5, TP-15: no recognised text or file details in logs |
| SECURITY-04 | N/A | No web endpoint |
| SECURITY-05 | Compliant | The catalog is validated (BR2.1, BR2.2); extraction rejects unsafe entries (BR4.6); the stored setting is clamped (BR8.1) |
| SECURITY-06 | N/A | No access policies |
| SECURITY-07 | N/A | No network configuration |
| SECURITY-08 | N/A | No server endpoint |
| SECURITY-09 | Compliant | Generic user messages (BR13.2); no default credentials |
| SECURITY-10 | Gated | BR13.1: records for sherpa_onnx 2.0.3 and record 7.2.0 approved before Code Generation; a physical-memory probe or free-space check adds more records if they need a package |
| SECURITY-11 | Compliant | Misuse cases covered: a malicious archive (path traversal, links, oversize), a corrupt or swapped model, a failed or truncated download |
| SECURITY-12 | N/A | No authentication |
| SECURITY-13 | Compliant | https only, archive digest checked before extraction, per-file hashes recorded; a same-size swap by someone with access to app storage is accepted (BR5.3, Q10) |
| SECURITY-14 | N/A | Client application; no alerting service |
| SECURITY-15 | Compliant | Fail closed, resources released on error paths, no blank screen (BR1.9, BR13.2) |

No blocking security finding.

## 14. PBT Compliance

| Rule | Status |
|---|---|
| PBT-01 | Compliant: section 12 |
| PBT-02 | Compliant at design: TP-5 (catalog round-trip). Generation at Code Generation |
| PBT-03 | Compliant at design: TP-1, TP-6, TP-8, TP-12, TP-13, TP-15 |
| PBT-04 | Compliant at design: TP-4, TP-10 |
| PBT-05 | Compliant at design: TP-3, TP-7 |
| PBT-06 | Compliant at design: TP-9, TP-11, TP-14 |
| PBT-07 | Deferred to Code Generation (generators for catalog, device, locale and byte chunks are listed as reusable test utilities) |
| PBT-08 | Deferred to Build and Test (seed logging) |
| PBT-09 | Deferred to NFR Requirements (framework selection for Dart) |
| PBT-10 | Deferred to Code Generation (example tests for AC24.1 to AC24.9) |

No blocking PBT finding.

## 15. Derived views

Entity relationships (derived from `entities.md`):

```mermaid
erDiagram
  CatalogDocument ||--|{ ModelEntry : contains
  ModelEntry ||--|| HardLimits : has
  ModelEntry ||--|{ LanguageCoverage : has
  LanguageCoverage ||--|{ LocaleMapping : has
  ModelEntry ||--o{ Measurement : has
  InstalledModel }o--|| ModelEntry : refers
  InstalledModel ||--o{ InstalledFile : has
  InputBinding ||--|| CaptureSession : owns
  InputBinding }o--|| RecogniserHandle : "uses a stream of"
  RecogniserHandle }o--|| ModelEntry : loads
```

Rules summary: see the table at the end of `rules.md`.
