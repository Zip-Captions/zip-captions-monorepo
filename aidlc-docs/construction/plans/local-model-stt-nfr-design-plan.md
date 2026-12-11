# NFR Design Plan: Unit 15, Local-Model Speech Engine (S-24; #59 + G10)

**Stage**: Construction, NFR Design (Phase 2). Model: Sonnet (Opus only if a security or cross-package contract question comes up).
**Opened**: 2026-12-09, branch `feature/local-model-stt`.
**Inputs**: `nfr-requirements/handoff-summary.md` and `nfr-requirements.md`, `functional-design/functional-spec.md` (sections 1 to 8) and the code read below.
**Constraints**: The approved design and NFRs are not re-derived. `SttEngine`, `SttResult` and the caption bus do not change. Design only: short interface-level snippets (15 lines at most), no implementation.

## Plan checklist

- [x] Step 1. Read the NFR Requirements handoff and the code the open items touch
- [x] Step 2. Check the open items that need facts (below)
- [x] Step 3. Write this plan and its questions
- [x] Step 4. Collect answers; run the ambiguity analysis (all five answered A, no ambiguity; Q5 measured 2026-12-09)
- [x] Step 5. Written 2026-12-09 in `construction/local-model-stt/nfr-design/`: `nfr-design.md`, `logical-components.md`, `traceability.json` (all 28 `NFR-U15-*` mapped), `security-10-dependency-records.md` (three drafts for approval)
- [x] Step 6. Security Baseline and PBT compliance checked (section 8 of `nfr-design.md`); `handoff-summary.md` written
- [x] Step 7. Completion message and approval gate (2026-12-09)
- [ ] Step 8. On approval, log in `audit.md` and `aidlc-state.md`

## Facts checked for this stage (2026-12-09)

Read from source or documentation, not run on a device.

| # | Open item | Finding | Evidence |
|---|---|---|---|
| N1 | Bounded-memory extraction | The existing code decodes the whole bzip2 stream into one in-memory list, then the tar from those bytes. `archive` 3.6.1, already a direct dependency, has `BZip2Decoder.decodeStream(input, output)` writing to any `OutputStreamBase`, an `OutputFileStream`, and tar entries that expose `rawContent` as a stream. Bounded memory is therefore possible with no new package. Pure-Dart bzip2 speed on a 475 MB archive is **not measured** | `sherpa_model_manager.dart:286-306`; `archive-3.6.1/lib/src/bzip2_decoder.dart:18`, `io/output_file_stream.dart`, `tar/tar_file.dart` |
| N2 | Physical-memory fields | `device_info_plus` reports `physicalRamSize` on Android and iOS, `memorySize` on macOS and `systemMemoryInMegabytes` on Windows. It reports nothing on Linux. Units differ and are confirmed at Code Generation | pub.dev API documentation pages, 2026-12-09 |
| N3 | Decode loop | The engine runs a 100 ms timer on the main isolate and sends every non-empty text as a result (findings F2, F3, F4 of Functional Design). The new design replaces the timer with decoding driven by fed audio inside the isolate | `sherpa_onnx_stt_engine.dart:107-110, 187-209` |
| N4 | Temperature | The spike harness already reads the iOS thermal state natively. For Android, the host can read battery temperature and the thermal service with read-only `adb shell dumpsys` calls, so nothing needs to ship in the app | Spike report (thermal column); platform behaviour to be confirmed in the design |

---

## Questions

Fill in a letter after each `[Answer]:` tag, or choose "Other" and describe. My recommendation is marked on each.

## Question 1
How is the model archive extracted within a bounded amount of memory (NFR-U15-SEC-04, finding F1)? All the heavy work (digest, bzip2, tar, per-file hashes) runs in a background isolate with progress messages in either case.

A) Stream the bzip2 into a temporary `.tar` file on disk, delete the archive, then read the tar entry by entry, copying each file in small blocks to the model directory. Peak disk is about 1.4 GB (the archive and the tar together, then the tar and the files together). Memory stays at a few blocks. Uses only `archive` and `dart:io`. (Recommended)
B) Feed the bzip2 stream straight into a small tar reader of our own, so no intermediate tar exists. Peak disk is about 1.15 GB. More custom parsing in a security-sensitive path (headers, long names, links), so more to review and test.
C) Ask Infrastructure Design to host the model files one by one with pinned hashes, so there is no archive and no extraction. Moves the problem to hosting and changes Functional Design's digest rule.
D) Other

[Answer]: A

## Question 2
Decode takes 130 to 150 ms per 500 ms chunk on the phones, so the isolate normally keeps up. What happens when it falls behind live (a hot phone, a background task, a slow Windows or Linux machine)?

A) Keep a bounded queue of 5 s of audio. If the isolate is more than 5 s behind, drop the oldest audio, show a visible "captions are behind" notice, and clear it when caught up. A session never ends because of a slow patch, and nothing is dropped silently. (Recommended)
B) As A, but stop the session with an error when the isolate is more than 5 s behind for 30 s in a row (the device is too slow)
C) Unbounded queue: never drop audio; captions simply lag more and more
D) Other

[Answer]: A

## Question 3
Linux has no physical-memory value in `device_info_plus` (N2). Zip Broadcast on Linux needs one for the hard limit (BR2.4).

A) Read `MemTotal` from `/proc/meminfo` with `dart:io`, behind the same probe as the other platforms. No package and no platform channel, so no repository issue is needed. If the file cannot be read, the value is unreadable (counts as met). (Recommended)
B) Treat Linux as unreadable and open a repository issue for a platform channel, as agreed for any platform the package does not cover
C) Other

[Answer]: A

## Question 4
How is temperature recorded in the 60-minute test (NFR-U15-PERF-04) without shipping anything extra in the app?

A) A Build and Test harness, never shipped and kept out of release builds. Android: the host samples battery temperature and the thermal status every 5 s with read-only `adb shell dumpsys` calls while the app runs normally. iOS: the harness reads the thermal state through the same native code the spike used. The harness is not merged into the app packages. (Recommended)
B) A debug-only probe inside the app, behind a build flag, writing numbers to a local file
C) Other

[Answer]: A

## Question 5
Pure-Dart bzip2 on a 475 MB archive is unmeasured (N1). If it takes many minutes on a phone, Question 1's choice or the hosting format changes. When do we find out?

A) Now, in this stage: download the real archive once into the session scratchpad on this Mac, time the digest, bzip2 and tar steps in a throwaway script, and delete the files afterwards. A Mac is faster than a phone, so I record the ratio from the spike (about 2 to 3 times slower on the phones) as an estimate, and Build and Test measures the real phones. (Recommended)
B) At the start of Code Generation, as its first step, with the real installer
C) Accept the risk: show progress and measure only at Build and Test
D) Other

[Answer]: A
