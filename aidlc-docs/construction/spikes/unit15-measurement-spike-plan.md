# Unit 15 Measurement Spike Plan: Nemotron 3.5 vs Whistle

**Date**: 2026-12-08
**Status**: APPROVED 2026-12-08 by James Petersen ("Approved, run it"). Audio source set by the owner the same day (Method, Audio).
**Unit**: 15, Local-Model Speech Engine (S-24; #59 + G10). Definition approved 2026-12-06 (`inception/application-design/phase2-unit-of-work.md`, Unit 15)
**Answers**: Q2 = A (a bake-off between Nemotron 3.5 streaming and Whistle) and Q3 = A (a short throwaway measurement spike gates NFR Requirements approval). It re-scopes Spike 1.4's Q8 (`spike-1.4-plan.md`, never approved or run). The rest of Spike 1.4 is not part of this spike.
**Inputs**: `stt-model-survey-2026-12-06.md`, `stt-model-survey-2026-12-07-license-and-loading-corrections.md`, issue #75 (HF model scout, both reports), and the research below.

---

## Purpose

Measure both candidates on the project's three devices, with the same audio, so NFR Requirements can set thresholds and pick the primary model on evidence instead of vendor figures. The spike measures and recommends; it does not decide. NFR Requirements sets the thresholds (latency against Phase 1 NFR-1.1 < 1 s, RAM, thermals, download and app size), and the owner approves the choice.

Spike code is throwaway: it lives in `spikes/phase2/unit15/` on branch `spike/unit15-bake-off` and is never merged (Q5:A). This plan and the report go in a docs-only PR.

## Owner decisions (2026-12-08)

1. **Intel Macs**: if the chosen engine has no Intel build, Zip Broadcast shows a banner on Intel Macs saying no speech engine is available there. There is still no device fallback on the desktop (C2). The spike records each candidate's architecture support so Functional Design can specify the banner.
2. **Model hashes**: pin a SHA-256 when the upstream source publishes one, and drop the requirement when it does not. Both candidates publish one today (see Research), so Q10's pinning applies to both.
3. **Parakeet models**: out until they handle multiple languages. Parakeet Unified EN and Parakeet realtime EOU 120M (#75) are English-only and are not measured.

## Research done before the spike (2026-12-08)

| Fact | Evidence | Consequence |
|---|---|---|
| `sherpa_onnx` 2.0.3's Dart API has `OnlineStream.setOption(key, value)`, documented for multilingual Nemotron's `language` key (`ja`, `auto`, ...) | `lib/src/online_stream.dart` lines 70-74 in the pub.dev 2.0.3 archive | The session locale can reach the model per stream. S1 only confirms that it works with `en` and `fr`. |
| `record` 7.2.0 `AudioRecorder.startStream(RecordConfig)` returns `Stream<Uint8List>`; `RecordConfig` takes encoder, sample rate, channels, device and `streamBufferSize` | docs-mcp `record@7.2.0`, indexed 2026-12-08 | The harness uses `startStream` with PCM16, 16 kHz mono, the same as the unit's capture service. |
| Nemotron 3.5 packages carry a SHA-256 for each of the five chunk sizes (80/160/320/560/1120 ms, about 475.3 MB each) | GitHub release `k2-fsa/sherpa-onnx` `asr-models`, asset `digest` field | Q10 pinning applies. The indexed sherpa docs page lists four chunk sizes; the release has five. |
| `whistle.cact` (16,919,407 bytes) has a SHA-256 in Hugging Face's LFS metadata; Cactus runtime binaries have SHA-256s in the release `manifest.json` | HF API tree for `Cactus-Compute/whistle`; `Cactus-Compute/cactus` card | Q10 pinning applies, for a bundled model checked at build time. |
| Cactus native prebuilts are at **4.0.0** (2026-11-05): `libcactus.a` + `cactus.h` for iOS arm64, iOS Simulator arm64, Android arm64/armv7, macOS arm64, Windows x64/arm64, Linux x86-64/arm64. The source repo is tagged up to v4.3.1 (2026-11-29). Licence Apache-2.0, "including the prebuilt runtime binaries" | `Cactus-Compute/cactus` HF card; `cactus-compute/cactus` GitHub tags and README | **No native macOS x86-64 library.** The Python wheels do include a macOS x86-64 shared library, an unproven route for Intel Macs (S5). |
| The Cactus README's "macOS 26 or newer" applies to its MLX language-model tool only; Whistle uses the native engine | `cactus-compute/cactus` README | Not a Zip Broadcast floor. The native library's real minimum is measured in S5. |
| Python usage counts are switched off with `CACTUS_TELEMETRY=0`; the native library's behaviour is not stated | Same README | S3 checks the library path the app would link. |
| `nemotron-labs-unified-asr-0.6b` is a separate model from Parakeet Unified EN (the 12-06 survey conflates them). 25 languages including en, fr, pl, uk; vendor streaming WER better than Nemotron 3.5 | #75; sherpa-onnx PR #4141 (multilingual support) **open, unmerged**, last updated 2026-11-13 | Not runnable through sherpa today. A watch item (S7), not a candidate. The survey needs a correction note. |

## Candidates and configurations

| Candidate | Runtime | Configurations measured |
|---|---|---|
| **Nemotron 3.5 ASR Streaming 0.6B**, int8, multilingual | `sherpa_onnx` 2.0.3 (`OnlineRecognizer`, transducer) | 160 ms and 560 ms chunks. 320 ms is added only if those two fall on opposite sides of the 1 s latency budget. Language forced (`en`, `fr`) and `auto`. Threads 1 and 4. |
| **Whistle** (Cactus 4.0.0) | `libcactus.a` through a minimal `dart:ffi` harness | Default decoder depth (8) and depth 4. Language forced and auto-detect. |

## Devices

| Device | Role |
|---|---|
| Pixel 6 (`25071FDF600953`, Android 17, Google Tensor) | Android phone. CPU only: the Qualcomm NPU path found in #75 does not apply to Tensor. |
| iPhone 11 Pro (iOS 16.3.1, 4 GB) | iOS phone; the RAM risk for a ~650 MB model |
| This Mac (Apple Silicon) | Zip Broadcast reference |

No Intel Mac is assumed. S5 settles Intel support statically.

## Questions

| # | Question | Feeds |
|---|---|---|
| S1 | **Nemotron 3.5 on each device**: time to the first partial, time to commit (the endpoint's final result), real-time factor, peak RAM, behaviour over a 15-minute session (RAM growth, thermal state, throttling), and English and French WER on the shared clips, with the language forced and `auto`. Does `setOption('language', ...)` take effect on each platform? | Q2 choice; NFR latency, RAM and thermal thresholds |
| S2 | **Whistle on each device**: the same metrics as S1. Commit timing follows its two-pass agreement, so record the time to committed text as well as to the pending tail. Includes the effort to link `libcactus.a` on iOS, Android and macOS through `dart:ffi` (per-runner linking or native-assets build hooks). | Q2 choice; integration estimate for Code Generation |
| S3 | **Is the Whistle library network-silent** on the path the app would link? Watch network activity on the Mac during load, transcribe and stream (packet capture with all outbound traffic blocked), and check `libcactus.a` for network symbols. | Go/no-go for Whistle (SECURITY-03: transcripts never leave the device) |
| S4 | **Size**: app-size change on each platform (Whistle bundled; sherpa libraries plus onnxruntime), Nemotron download and unpacked size, and whether the iPhone 11 Pro keeps the app alive under the iOS memory limit during S1. | NFR download and app-size thresholds; Q4 first-run design |
| S5 | **Platform floor for each candidate**: minimum OS versions read from the binaries (`otool -l` `minos` for macOS and iOS; the Android NDK and minSdk), Intel Mac support (Nemotron through onnxruntime; Whistle through the Python wheel's x86-64 library or not at all), and whether Windows and Linux build in CI. | #77 (macOS 12.0 target vs onnxruntime 13.4); the Intel banner; Q8 |
| S6 | **The `sherpa_onnx` 2.0.3 upgrade**: does the federated package set resolve with the current pins? Does it build on iOS with Swift Package Manager? Do its iOS frameworks ship dSYMs? What macOS minimum does its onnxruntime need? | #57, #55, #77; the SECURITY-10 record in Code Generation |
| S7 | **Watch item**: is sherpa-onnx PR #4141 merged at the spike's start and end? Record only; adding Nemotron-Labs Unified to the bake-off is the owner's decision. | Later catalog rows (C3) |

## Method

### Audio

- **Source (owner, 2026-12-08)**: public audio or video from official Canadian sources that publish a transcript with it, so accuracy can be scored. English and **Canadian** French, 30-60 s clips, converted to 16 kHz mono PCM16. Candidates, with their terms as read on 2026-12-08:
  - **House of Commons** (ParlVU video with the Hansard, in both languages). The Speaker's permission allows reproduction "in whole or in part and in any medium" if it is accurate, not presented as official, and **not for commercial purpose**. Two caveats: the Hansard is edited (disfluencies removed), so WER reads high by a similar amount for both engines; and only the floor channel (the original language) is usable, never the interpretation.
  - **canada.ca videos with published transcripts**. The terms allow **non-commercial** reproduction with the title, author and source URL; commercial redistribution needs written permission.
  - **NFB films** are copyrighted, not public domain, and are not used unless a specific title is shown to be openly licensed.
- **Handling that follows from those terms**: the clips are used only for internal measurement. **No audio or transcript is committed to any branch.** The spike branch holds a manifest (source URL, title, author, time range, SHA-256 of the downloaded file) and a fetch script; the audio stays on this Mac. The report cites each source by title and URL.
- **S0 (first spike task)**: pick 4-6 English and 4-6 Canadian French clips from those sources. At least one per language should be conversational, not read, and the set should include more than one speaker. Record the selection in the manifest for the owner to approve before runs start.
- The same clips on every device and engine.
- **Recorded audio is fed at real-time pace** through the same path the capture service will use, so results are repeatable. One live-microphone session per device and engine confirms the `record` path.
- The reference transcripts stay on the spike branch. The harness logs metrics and error counts, **never transcript words** (SECURITY-03).

### Harness

A throwaway Flutter app in `spikes/phase2/unit15/` with one screen per engine:

- feeds a clip or the microphone;
- records timestamps for each partial and each final;
- samples memory (the platform's resident-memory measure) every second;
- records the thermal state (iOS `ProcessInfo.thermalState`, Android `PowerManager` thermal status);
- writes a JSON result file per run, which a script turns into WER and the tables.

It never logs recognised text. Nemotron goes through `sherpa_onnx` 2.0.3. Whistle goes through a minimal `dart:ffi` binding to the Cactus C API (load, stream process, stream stop).

### Runs

- Three runs per configuration; the median is reported.
- The 15-minute session runs once per device and engine, on the best configuration from the short runs.
- WER is scored with the Whisper text normaliser, the same as Spike 1.4.
- Record exact model and runtime hashes, versions, OS builds and device state (charging, temperature at start).

## Exit criteria

1. S1 and S2 measured on all three devices, or a documented blocker for each device that cannot run a candidate (for example, iOS memory termination).
2. S3 answered with a network observation and a symbol check, with a verdict.
3. S4, S5 and S6 answered from builds and binaries, not documentation alone.
4. S7 recorded.
5. A report at `aidlc-docs/construction/spikes/unit15-measurement-spike-report.md`:
   - measurement tables per device;
   - a recommendation for the primary model, stated against the definition's goals (English and Canadian French, true live captions, phones first);
   - the facts NFR Requirements needs to set thresholds;
   - the Intel Mac and macOS-minimum findings for #77 and the banner;
   - follow-ups.
6. A correction note on `stt-model-survey-2026-12-06.md` for the Parakeet Unified / Nemotron-Labs Unified conflation. Written with this plan, not after.

## Priority if time is short

S0 (audio, needed by S1 and S2) → S3 → S1 → S2 → S5 → S4 → S6 → S7. S3 comes first because a Whistle library that is not network-silent ends its candidacy before any measurement. Thermals can drop to 10 minutes on a device that is already throttling.

## Risks

- **iPhone 11 Pro memory**: a ~650 MB encoder on a 4 GB phone may be killed by iOS. If it is, the report records the limit, and 160 ms vs 560 ms makes no difference to it.
- **Whistle on phones has no vendor figures**: all of its published speed numbers are from an M4 Pro CPU.
- **Re-decode streaming**: Whistle's two-pass commit may make committed text lag even with a fast first partial. S2 measures both.
- **FFI effort**: linking a static library on three platforms is real work in a throwaway harness. If one platform blocks, the report records the blocker and measures the others.
- **Single devices**: one device per platform; results are indicative, not a fleet.

## Out of scope

Any production code; changes to `SttEngine` or `SttResult`; Parakeet models (owner, 2026-12-08); Nemotron-Labs Unified beyond S7; Windows and Linux device runs (Q8: CI compile only); web.
