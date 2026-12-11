# Unit 15 NFR Design: Local-Model Speech Engine

**Stage**: NFR Design. **Requirements**: `../nfr-requirements/nfr-requirements.md` (`NFR-U15-*`, approved 2026-12-09). **Design**: `../functional-design/` (BRn.n, TPn). **Answers**: `construction/plans/local-model-stt-nfr-design-plan.md` (Q1 to Q5, all A).
**Constraint**: design only. `SttEngine`, `SttResult` and the caption bus do not change. Components are named in `logical-components.md`.
**Notation**: Zip Captions is ZC, Zip Broadcast is ZB.

## 0. Measured for this stage (Q5)

One throwaway run on this Mac (Apple Silicon, `dart run`, so JIT, not a compiled release), 2026-12-09, with the real archive `sherpa-onnx-nemotron-3.5-asr-streaming-0.6b-560ms-int8-2026-06-11.tar.bz2` (475,271,763 bytes; its published SHA-256 matched). `archive` 3.6.1, streaming, with resident memory sampled after each step (not continuously). The script and files were kept in the session scratchpad and are not committed.

| Step | Time on the Mac | Resident memory after | Notes |
|---|---|---|---|
| SHA-256 of the archive, streamed | 3.9 s | | |
| bzip2 to a `.tar` file on disk | 42.0 s | 252 MB | 684,589,056 bytes |
| Copy tar entries in 1 MiB blocks | 1.4 s | 275 MB | 14 files; the largest is 657,601,403 bytes, copied without loading it |

Estimate for the phones, not measured: the spike's decode times were 2.6 to 3 times slower on the phones than on this Mac, which puts the bzip2 step at roughly 1.5 to 2.5 minutes. A release build compiles ahead of time and should be faster than this JIT run. Build and Test measures the real phones. Consequence: the install shows progress for each step (verifying, unpacking) and may take minutes; it is not a delay the user waits on in silence.

## 1. Performance design

**Decode isolate** (NFR-U15-PERF-02). One long-lived background isolate, the `RecogniserHost`, owns the loaded model, the recogniser and every stream. The recogniser objects hold native pointers and never cross isolates. The main isolate holds a `RecogniserClient` and nothing native. One host exists per loaded model; there is no second copy of a model in memory.

Protocol (interface level; payloads carry no transcript except `result`):

```
main -> host:  load(modelDir, threads)            host -> main: loaded | loadFailed(kind)
               openStream(streamId, languageTag)                streamOpened
               feed(streamId, pcm: TransferableTypedData)       fed(streamId, audioSeconds)
               finishStream(streamId)  // flush, final          result(streamId, text, isFinal)
               closeStream(streamId)                            behind(streamId, seconds) | caught up
               dispose                                          streamError(streamId, kind) | hostError(kind)
```

- **Decode is driven by fed audio, not a timer** (N3). After each fed block the host decodes while a step is ready, then reads the stream's text. It sends a `result` only when the text is non-empty and differs from the last one sent for that stream (BR11.1, TP-8). An endpoint produces a final result and a stream reset (BR11.2). This removes the 100 ms re-send that would keep the silence timer armed (finding F2).
- **Threads**: `localEngineThreads = 4`, a named constant in `zip_core`, passed in `load`. One decode runs at a time; with several ZB streams the host serves them round robin, one block each, so no input starves.
- **Audio path**: the capture service delivers PCM16 bytes. Conversion to samples respects the view's offset and length, and carries an odd trailing byte into the next chunk (finding F4, TP-7). The samples go to the host as `TransferableTypedData` (no copy). The host converts to float samples.
- **Lead-in**: on `openStream` the host feeds `leadInSeconds` of silence (default 0.5 s, BR10.1). The French value is set at Build and Test.
- **Language**: `openStream` carries the model tag; the host calls `setOption('language', tag)` once. It is fixed for the stream (BR7.2).
- **Load and preparing state** (PERF-03): the engine reports "preparing" from `load` to `loaded`. ZC and ZB show a spinner and a message saying the model is loading. The 4 s (phones) and 3 s (Mac) budgets are measured from Start captioning to listening, and reported if exceeded.
- **End-to-end delay measurement** (PERF-01): the engine stamps each `feed` with the time the chunk reached `RecogniserClient` and each delivered `result` with the time it left it; the Build and Test harness (section 5) computes the distribution. The stamps hold numbers only.

**Install pipeline** (finding F1, Q1 = A). Download runs on the main isolate with `dio` (foreground, resumable by range request). When the last byte arrives, one worker isolate runs the rest and posts progress messages:

1. Digest the archive, streamed (about 4 s on the Mac). A mismatch deletes the archive (state `verifying` to `absent`).
2. Stream the bzip2 into a temporary `.tar` file with `BZip2Decoder.decodeStream` and `OutputFileStream`. Delete the archive when the tar is complete.
3. Read the tar entry by entry. Each regular file is copied in 1 MiB blocks into `<model>.tmp/`, hashing as it is written. Nothing larger than a block is held in memory.
4. Write the manifest (relative path, size, SHA-256 per file) **last**, then rename `<model>.tmp` to the final directory, then delete the tar (BR4.6, BR4.7).

Peak disk is about 1.16 GB during step 2 (archive and tar) and about 1.37 GB during step 3 (tar and files). Peak extra memory is a few blocks plus the isolate's own baseline (275 MB resident measured on the Mac; this includes the Dart runtime). The engine is not loaded during an install, so the roughly 1 GB engine budget and the install never overlap.

## 2. Security design

- **No transcript in logs** (SEC-01): one logging helper, `localSttLog(event, {fields})`, is the only way the new code logs. Its field values are numbers, booleans and enum names, never free strings, so a transcript cannot be passed by mistake. The package analyser rule `avoid_print` stays on. TP-15 runs a session with the root logger at the finest level and asserts that no record contains the generated text.
- **Offline and local audio** (SEC-02): the host isolate has no network code. The only network use added is the https download on the main isolate. Audio and results never leave the process except as the existing `SttResult` to the caption bus.
- **Archive safety** (SEC-04, BR4.6, TP-12): extraction accepts only regular files and directories. A symbolic link, hard link, device entry, absolute path, `..` component or backslash separator rejects the whole archive as `unsafeArchive` (the existing code silently strips parts; the new code does not). Entry count and total size are capped by the catalog (1.1 times the unpacked size). Every resolved path must stay inside the temporary directory; this is checked after resolution, not only on the string.
- **Digest before extraction**, per-file hashes recorded in the manifest, sizes checked at each start, hashes run on load failure or on the Check model action (Q10 of Functional Design).
- **Storage** (SEC-06): model files live in the app-private support directory, excluded from backups. Existing `path_provider` locations are used.
- **Dependency records** (SEC-03): drafts for `sherpa_onnx` 2.0.3, `record` 7.2.0 and `device_info_plus` are in `security-10-dependency-records.md`, for approval before Code Generation.
- **Licence** (SEC-05): shown by name and link where Functional Design says. Whether acceptance is required is decided at Infrastructure Design.

## 3. Scalability design

- **One recogniser, many streams** (SCAL-01): the host keeps a map from stream id to native stream. `openStream` is refused with `streamError(tooManyStreams)` beyond `maxBroadcastInputs = 4` (a named constant in `zip_core`). ZC uses one stream.
- **macOS multi-device limit** (SCAL-02): `PcmCaptureService` reports whether it can open an additional input device at once. A platform that cannot gets a limit of 1, the input picker states it, and the Build and Test report records what `record` 7 did on the Mac.
- **Catalog-driven** (SCAL-03): selection, install and readiness take a `ModelEntry` and know nothing model-specific. A second model is one catalog row plus an entry in the engine registry. A property test (TP-1, TP-2) runs the selection with generated catalogs of several entries.

## 4. Reliability design

**Falling behind** (Q2 = A). The host keeps a per-stream queue of fed audio. It decodes from the front. If the queue holds more than 5 seconds of audio (`maxBehindSeconds = 5`, a named constant), it drops the oldest audio down to 5 seconds, sends `behind(streamId, seconds)` once, and sends "caught up" when the queue empties. ZC and ZB show a visible "captions are behind" notice while behind. A session is never ended because of a slow patch, and nothing is dropped without a notice. Build and Test reports any `behind` event.

**Host failure.** The client listens to the isolate's exit and error ports. An unexpected exit or an exception reaches the engine as a lasting error through `SttErrorSource` (BR1.7). ZC stops the session with a notice; the one automatic restart of REL-U2.1 applies and creates a new isolate and reloads the model (about 2 to 3 s). A crash in native code ends the whole process; nothing in this design can catch it, and the project already accepts that for any native engine.

**Install durability** (REL-06, TP-11). The state machine of Functional Design section 3 is persisted by its files: a partial download keeps its `.download` file and the model version it started from; a temporary directory exists only during an unpack and is deleted on any failure and at the next launch; the manifest is written last, so a directory without a manifest is never counted as installed.

**Physical-memory probe** (REL-02, REL-03, Q3 = A). `PhysicalMemoryProbe` returns bytes or null (unreadable). Sources: `device_info_plus` `physicalRamSize` on Android and iOS, `memorySize` on macOS, `systemMemoryInMegabytes` on Windows (N2), and on Linux the `MemTotal` line of `/proc/meminfo` read with `dart:io`. Units are converted in one place and confirmed at Code Generation. Any read failure returns null, which counts as met (BR2.4). No platform channel is built, so no repository issue is needed.

**Free space** (REL-04). No pre-check. The confirmation names the space needed: **about 1.5 GB free** (the measured peak is about 1.4 GB, plus a margin). This replaces the 1.2 GB written in the approved NFR Requirements; see section 7. A write that fails for lack of space stops the install, deletes the temporary files and reports `notEnoughStorage`.

**Load failure.** Handled as Functional Design section 4: sizes at each start, hashes on load failure, then `corrupt` or `loadFailed`.

## 5. Observability design

- **Logs** (OBS-01): through `localSttLog` only. Events and their numeric fields: `modelLoadStarted`, `modelLoaded(ms)`, `streamOpened`, `resultCount(n)` at stream close, `behind(seconds)`, `hostError(kind)`, `installStep(step, ms)`, `installFailed(kind)`. No text, no paths of user data, no audio.
- **No telemetry, no analytics, no diagnostics screen.**
- **Build and Test harness** (OBS-02, Q4 = A): never shipped, kept out of `packages/` and out of release builds. Android: the host Mac samples battery temperature (degrees Celsius) and the thermal status every 5 s with read-only `adb shell dumpsys` calls while the app runs normally. iOS: a harness-only native reader of the thermal state, as the spike used (a level, not degrees, as far as I know; confirmed at Build and Test). The report holds numbers only.

## 6. Testing design

| Area | Properties (Functional Design) | Test seams |
|---|---|---|
| Selection and ranking | TP-1, TP-2, TP-3 | Pure function; generators for catalogs and devices |
| Locale, catalog, labels | TP-4, TP-5, TP-6, TP-10 | Pure functions; round-trip of the JSON catalog |
| PCM and emission | TP-7, TP-8 | Pure conversion over generated chunk splits; the host's emission rule behind a fake recogniser adapter |
| Silence timer, inputs | TP-9, TP-14 | Models of the timer and of the per-input states compared with the real ones over generated command sequences |
| Installer | TP-11, TP-12, TP-13 | A file-system fake and generated archives and entry names |
| Logging | TP-15 | A session through the fake host with the root logger at the finest level |

- The shim (`test/helpers/pbt.dart`) is reused in all three packages (TEST-02). Generators for catalog, device, locale and byte chunks are added to its helpers, once in `zip_core` and copied the way the shim already is. Failures are reproduced from the logged seed; there is no shrinking. Where a sequence generator is used (TP-9, TP-11, TP-14), the test prints the whole failing sequence.
- The host and the engine are tested without a model through the existing adapter seam. `RecogniserHost`'s logic (queue, emission, round robin) lives in a plain class that runs in the test's isolate; the isolate wrapper around it is thin and has its own small example tests (TEST-03).
- Example tests (PBT-10) for AC24.1 to AC24.9 are listed in the Code Generation plan.
- Build and Test (TEST-04, TEST-05): capture-processing defaults, label thresholds and the French lead-in are checked against the phones; seeds are logged.

## 7. Changes to approved NFR Requirements

- **NFR-U15-REL-04**: the free-space figure in the confirmation changes from "about 1.2 GB" to **"about 1.5 GB"**, from the measured peak in section 0. Applied to `nfr-requirements.md` when this stage is approved.
- **NFR-U15-PERF-03** adds, from this stage's measurement: the install shows progress per step and may take minutes on a phone (an estimate until Build and Test).

No other requirement changes.

## 8. Extension compliance

| Rule | Status |
|---|---|
| SECURITY-03 | Compliant: `localSttLog` typed fields; TP-15 |
| SECURITY-05 | Compliant: archive entry rules (section 2) |
| SECURITY-10 | Gated: three drafts for approval in `security-10-dependency-records.md` |
| SECURITY-11 | Compliant: unsafe archive, swapped model, truncated download, host crash and full disk are designed for |
| SECURITY-13 | Compliant: digest before extraction, per-file manifest, https only |
| SECURITY-15 | Compliant: fail closed on unsafe archives; resources released on every failure path; no silent audio drop |
| Other Security Baseline rules | N/A or unchanged from Functional Design section 13 |
| PBT-09 | Compliant: the shim (NFR Requirements TEST-02) |
| PBT-07 | Designed: generators listed in section 6; built at Code Generation |

No blocking finding.
