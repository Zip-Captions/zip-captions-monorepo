# On-Device ASR Model Survey, Refresh — 2026-12-06

**Status**: Research note, a refresh of `stt-model-survey-2026-10-25.md`. James Petersen asked for it on 2026-12-06, answering Unit 15 Q2 with "let's check huggingface again". The project has not measured anything here: sizes come from the k2-fsa `asr-models` release listing, and accuracy and speed figures are the vendors'. It feeds Unit 15's Q2 and its measurement spike (Q3).

**Sources checked (2026-12-06)**:
- Hugging Face model API: searches for `streaming asr`, `nemotron asr`, `parakeet streaming`, `moonshine`, `sherpa-onnx streaming` and `unified-asr`, plus the `nvidia` and `nemotron-labs` authors, filtered to models changed since 2026-10-20.
- The asset list of the `k2-fsa/sherpa-onnx` GitHub release `asr-models` (566 assets).
- The `sherpa_onnx` 2.0.3 CHANGELOG on pub.dev.
- The indexed sherpa-onnx docs (docs-mcp).

## What changed since 2026-10-25

| Candidate | Streaming in sherpa? | Languages | Package size | Status for Unit 15 |
|---|---|---|---|---|
| **Nemotron 3.5 ASR Streaming 0.6B** (multilingual) | Yes, a true online transducer (chunks of 80/160/320/560/1120 ms) | 40 locales, including en-US, en-GB and fr-CA | 475 MB `.tar.bz2` (about 650 MB unpacked), packaged 2026-07-09 | **Unchanged: still the only true-streaming multilingual package.** No new official version. Community ports appeared in the last week (GGUF, MLX, TensorRT, CoreML, ja and pt-BR fine-tunes), so it is the reference model of the moment. |
| **Parakeet Unified EN 0.6B** (`nvidia/parakeet-unified-en-0.6b`, also published as "Nemotron-Labs Unified ASR 0.6B") | Yes, through sherpa's buffered RNNT path: streaming builds at 240/560/1120 ms. sherpa 2.0.2 fixed its buffered streaming (#4133) | English only | 501 MB `.tar.bz2`, packaged 2026-05-12 | **New to this survey.** One checkpoint for streaming and offline. An English-accuracy alternative if Nemotron's English disappoints. It is no smaller, and has no French. |
| **Vosk small models as ONNX** (k2-fsa repackaging) | **Unverified.** These are Kaldi-family models, some with `lgraph` variants. The indexed docs do not yet say how sherpa loads them | One model per language: en-US, fr, de, ja, ko, uk, vi, cn and more | en-US 0.15 int8 **30 MB**; fr 0.22 int8 **31 MB**; en-US 0.22 lgraph int8 78 MB | **New (packaged 2026-12-01 to 12-02).** The only small-footprint option with Canadian-relevant English and French. Worth one loading and quality check in the spike before it is considered. |
| Moonshine v2 (tiny and base, per language) | **No.** sherpa runs it as VAD plus offline decode (simulated streaming), not on the online path | One language per model | tens of MB | Unchanged. Its streaming ports (LiteRT, CoreML, WebGPU) are outside sherpa. Not on Unit 15's path. |
| Parakeet TDT 0.6B v3 / Ultra / **Redux** | No (offline) | v3 covers 25 European languages | Redux 328 MB (packaged 2026-11-12) | Relevant only to the parked multilingual unit ("Unit B"). Redux is a smaller option for it. |
| NVIDIA Nemotron 3.5 Transcribe 30B-A4B (2026-12-04) | — | Multilingual | Server-class | Not viable on a device. Noted for any future server-side tier only. |
| Streaming zipformer EN 2023-06-26 / 20M | Yes | English | about 120 MB / tens of MB | Unchanged. The new `rk35xx` builds target a specific NPU and do not apply. |
| X-ASR streaming zipformer zh-en with punctuation | Yes | Chinese and English | 134 MB | No French. Not a fit. |

> **Correction (2026-12-08, from the HF model scout in #75, checked by the agent).** The Parakeet Unified row conflates two models. `nvidia/parakeet-unified-en-0.6b` is English-only, as the row says. `nvidia/nemotron-labs-unified-asr-0.6b` is a **separate, multilingual model** (released 2026-10-27): 25 European languages including en, fr, pl and uk in one checkpoint. Its vendor table shows better streaming WER than Nemotron 3.5 (average 11.85 vs 20.00 at 1.12 s; French 7.58 at 0.56 s). An independent CoreML port reports that int8 loses French accuracy. **sherpa-onnx cannot run it multilingually yet**: the support is PR #4141 (issue #4127), open and unmerged, last updated 2026-11-13 (checked 2026-12-08), and no sherpa model package exists. It is a watch item for Unit 15 (spike S7), not a candidate. Parakeet Unified EN's licence, listed as unread below, is the NVIDIA Open Model License: commercial use allowed, with a "Notice" file attribution. The owner ruled out the English-only Parakeet models until they handle multiple languages (2026-12-08).

## Cactus Compute: Whistle (added on James Petersen's pointer, same day)

Sources: `Cactus-Compute/whistle` and `Cactus-Compute/cactus` model cards on Hugging Face; the Cactus blog posts "Whistle", "Whistle best practices", "Porting Whistle" and "Fine-tuning Whistle" (docs-mcp `cactus-needle`). All figures are the vendor's.

| Property | Whistle |
|---|---|
| Size | **16.9 MB**: one `.cact` file, 2-bit weights, int8 activations. A local fine-tune exports at 4 bits, about 29 MB |
| Languages | en, de, fr, es, it, nl, pl. Auto-detect, or force one with `language=`. A new language can be added by fine-tuning (pt-BR went from 106% to 30.5% WER with about 10 h of FLEURS) |
| Streaming | **Re-decode streaming, not a true online model.** The encoder is not causal. `stream` re-transcribes the buffered audio on each chunk and **commits the words two passes agree on**; committed text never changes, and each step also returns a pending tail. That maps directly onto interim and final `SttResult`. Live mode has no time limit |
| Speed (vendor, Apple M4 Pro CPU) | 11.1 ms to the first token for a 10 s clip, 1,319 tokens/s decode. No phone figures were published |
| Accuracy (vendor) | Ahead of Whisper base on LibriSpeech, SPGISpeech, Earnings-22 and the FLEURS average; behind it on TED-LIUM, AMI and MLS. Casing and punctuation are in the output |
| Extras | Keyword biasing (Aho-Corasick over phrases: speaker names and domain terms), word timestamps, silence detection that returns an empty transcript |
| Licence | **Apache-2.0** for both the model and the runtime (cards' metadata; full text not yet read) |
| Runtime | Cactus 4.0.0: `libcactus.a` plus `cactus.h` for **iOS arm64, iOS Simulator arm64, Android arm64/armv7, macOS arm64, Windows x64/arm64 and Linux x86-64/arm64**. There is no macOS x86-64 build. **There is no Dart or Flutter package**; the pub.dev `cactus` package was last published 2025-12-19 and predates Whistle. Adopting it means a first-party `dart:ffi` plugin that links the static library per platform, through Flutter's native-assets build hooks or per-runner linking. That is Spike 1.4 Q1-Q6, already planned |

> **Correction (2026-12-07, OpenHands support note).** The cell above is wrong on one point: a Flutter package **does** exist — `Cactus-Compute/cactus-flutter` exposes `lib/services/stt.dart` with a `CactusSTT` class (`downloadModel`, `initializeModel`, `transcribe`, plus a PCM-streaming path). It is unusable for this project for a different reason: `downloadModel` resolves the model URL from a hard-coded vendor backend (`Supabase.fetchVoiceModels()` → `https://vlqqczxwyaodtcdmdmlw.supabase.co/rest/v1/whisper`), so the model source is whatever the vendor returns at runtime — no pinned asset, no SHA-256 to verify. That fails Unit 15 Q10 = A on its face. Its telemetry (`Telemetry.init` → `Supabase.registerDevice`) posts a device registration before any transcription and is on by default, though `CactusConfig.isTelemetryEnabled = false` does suppress the log and registration calls; the model-discovery calls have no flag check. The package's last commit is 2025-12-21 and its pub.dev version 1.3.0, so "predates Whistle" stands on the timeline. Full detail in `stt-model-survey-2026-12-07-license-and-loading-corrections.md` §6.

**Why it matters.** At 16.9 MB Whistle can be **bundled in the app**. Captioning would then work offline from the first launch, with no download, no Wi-Fi advice and no device-recogniser fallback at first run. It covers English and French, and its keyword biasing suits classroom and event vocabulary. Against it: re-decode streaming adds commit lag (two agreeing passes), the integration is custom FFI rather than an existing plugin, the vendor's accuracy figures are mostly read-speech benchmarks, and the engine is new (released 2026-10-02).

**Not sherpa.** Issue #59 says "sherpa-onnx local models". Choosing Whistle changes that wording to "local models". The owner pointed at Cactus, so the issue text follows the decision.

## Consequences for Unit 15

- **The primary candidate is unchanged**: Nemotron 3.5 multilingual. It is still the only package that gives English and Canadian French from one true-streaming download, with punctuation, on the existing `SherpaOnnxSttEngine` path.
- **Measure three, not one**: the spike (Q3) should compare
  1. Nemotron 3.5 at 160 ms and 560 ms;
  2. Parakeet Unified EN at 560 ms (English-quality alternative);
  3. Vosk small en-US and fr int8 (footprint fallback), after first confirming that sherpa loads them on the online path.
- **The download is about 475 MB compressed, not 650 MB.** Unpacked storage is still about 650 MB, and RAM on the iPhone 11 Pro (4 GB) remains the main risk.
- `sherpa_onnx` 2.0.x is needed in any case: Nemotron needs 1.13.5 or later, Parakeet Unified streaming is fixed in 2.0.2, and 2.0.2 also fixes an iOS symbol-resolution crash (#4162).
- **Licences are still unread**: OpenMDW-1.1 (Nemotron), the Parakeet Unified card's licence, and the Vosk model licences (Apache-2.0 for most, per Vosk's site, but each model to be confirmed). Reading them is a spike exit item.

> **Correction (2026-12-07, OpenHands support note).** Two of the bullets above need amending, and one claim below them is now verified. Full detail in `stt-model-survey-2026-12-07-license-and-loading-corrections.md`.
> - **"Measure three, not one" names only two Nemotron chunk sizes.** The `asr-models` release actually carries **five** chunk sizes of the multilingual Nemotron 3.5 model — 80, 160, 320, 560 and 1120 ms, each a 475.3 MB `.tar.bz2`. sherpa's own docs note "the larger the chunk size, the higher the accuracy", so latency and accuracy pull in opposite directions across the set. Measuring 160 and 560 only leaves 320 ms unmeasured. Which chunk sizes the bake-off measures is a spike-scope decision, not settled here. (§5)
> - **The Vosk bullet's loading check is now answered.** Vosk small models load through sherpa-onnx's 2026 `kaldi` code path (`offline-model-config.cc`, `kaldi-model-config.h`, `offline-recognizer-kaldi-impl.h`) — but they are **offline** recognizers (one-shot, not a streaming transducer) and the header states a kaldi model "cannot be loaded through a resource manager", so it can only ever be a **downloaded model directory, never a bundled asset**, on any platform. (§3)
> - **The OpenMDW-1.1 licence is now read** and is compatible for a commercial app with a model download; the only distribution obligation is to ship a copy of the agreement plus NVIDIA's notices. Whistle's Apache-2.0 model licence is confirmed from the shipped `LICENSE` file. This discharges the licence half of spike exit item 7a; the Nemotron device runs remain. (§1, §2)
