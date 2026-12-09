# Unit 15 Measurement Spike Report: Nemotron 3.5 vs Whistle

**Status**: COMPLETE 2026-12-09, for owner review. S0-S7 answered (S5's Windows/Linux part from published binaries only). **Recommendation: Nemotron 3.5 as the primary local engine** (see Recommendation). The decision is the owner's, at NFR Requirements.
**Plan**: `unit15-measurement-spike-plan.md` (approved 2026-12-08).

## Results on this Mac: real speech (2026-12-08)

Both engines over all six S0 episodes (115 minutes of audio, 18,400 reference words), one engine at a time, every run under the network-denying sandbox. `run_mac.sh`, `score.py` (spike branch). Whistle: 4.0.0 runtime, language `en`/`fr`, 500 ms chunks. Nemotron 3.5: 560 ms model, `en-US`/`fr-CA`, 500 ms chunks, 4 threads. Total run time 35.5 minutes.

### Accuracy (WER, lower is better)

| Episode | Whistle | Nemotron 3.5 |
|---|---|---|
| EN wildfires (26 min, host and two guests) | 15.5% | 15.0% |
| EN aging (19 min) | 13.0% | 13.6% |
| EN GDP (11 min) | 4.4% | 4.7% |
| **English, pooled** | **12.5%** | **12.5%** |
| FR feux de forêt (23 min) | 23.8% | **15.2%** |
| FR vieillissement (22 min) | 25.4% | 26.7% |
| FR PIB (14 min) | 23.9% | 24.2% |
| **Canadian French, pooled** | **24.3%** | **20.8%** |

- **English is a tie.** French favours Nemotron overall, entirely because of one episode; the other two are a tie.
- A sensitivity check (numbers removed and elisions split on both sides) moves no result by more than 2.3 points and changes no ranking. French reads about 10 points higher than English for both engines; the cause (faster colloquial speech, or less verbatim transcripts) is not separated here and affects both engines equally.
- Absolute WER includes intro music and transcript editing; compare engines with each other, not with vendor figures.

### Latency, speed and memory

| Measure | Whistle | Nemotron 3.5 |
|---|---|---|
| When words become stable text: Whistle commit lag; Nemotron token first appearance (median / p90) | EN 740-820 / 1,240-1,440 ms; FR 820-880 / 1,660-1,760 ms | 360-400 / 700-720 ms in both languages |
| Mean decode per 500 ms chunk | EN 72-84 ms; FR 114-132 ms | 50-57 ms |
| Worst chunk | up to 833 ms | up to 148 ms |
| Real-time factor | 0.15-0.26 | 0.10-0.11 |
| Peak memory | 184-300 MB | 1,267-1,468 MB (Python process) |
| Model load | under 10 ms | about 1.1 s |

- **Latency favours Nemotron clearly.** Its text is within NFR-1.1's 1 s at p90 in both languages, on this Mac. Whistle's committed text misses 1 s at p90 even here (1.2-1.8 s); its pending text arrives sooner but can still change. Phones will be slower for both.
- **Memory favours Whistle by about 5x.** Nemotron's 1.3-1.5 GB is the main risk on the iPhone 11 Pro (4 GB).
- Note the two lag measures differ: Whistle words can still change until committed; Nemotron tokens are emitted once and rarely revised. Viewers see Whistle's pending text as interim captions.

### Like-for-like latency (Mac)

The two engines' own timestamps are not comparable (Nemotron timestamps a token close to when it emits it; Whistle's are word ends), so latency was also measured neutrally: for every reference word **both** engines recognised correctly, the time Whistle committed it minus the time Nemotron emitted it. Both times are "audio time at the chunk's end plus that chunk's decode time" (`latency_compare.py`; Nemotron rerun with an emission log).

| Episode | Words compared | Median | p10 | p90 | Whistle later for |
|---|---|---|---|---|---|
| EN GDP | 1,755 | +93 ms | -27 ms | +980 ms | 79% |
| EN aging | 2,458 | +53 ms | -453 ms | +975 ms | 72% |
| EN wildfires | 3,675 | +84 ms | -24 ms | +994 ms | 81% |
| FR PIB | 1,477 | +474 ms | -12 ms | +1,103 ms | 88% |
| FR vieillissement | 2,083 | +474 ms | -17 ms | +1,064 ms | 87% |
| FR feux de forêt | 3,086 | +497 ms | +8 ms | +1,117 ms | 91% |

Nemotron makes words visible sooner in both languages: by a little in English (with a one-in-ten tail near 1 s), by about half a second in French. This is on a fast Mac; on the phones, Whistle's French decoding falls behind real time (below), so the gap there is much larger. Whistle's pending text arrives earlier than its committed text but can still change.

## S1, S2: the phones (2026-12-08)

The harness (`spikes/phase2/unit15/harness`, profile builds) fed the English GDP episode (11:18) and the French PIB episode (13:52) to each engine **at real-time pace**, in the order Whistle EN, Nemotron EN, Whistle FR, Nemotron FR, with 60 s between runs: about 50 minutes of continuous work per phone. Memory is the app's resident size (Dart `ProcessInfo.currentRss`, sampled each second); thermal state from the OS every 5 s. Both phones on charge, screen kept on. No network during runs (files fetched beforehand from the Mac).

- **Pixel 6**: Android 17 (API 37), Google Tensor, 7.6 GB. Nemotron 4 threads.
- **iPhone 11 Pro** (`iPhone12,3`): iOS 16.3.1, A13, 3.8 GB. Nemotron 4 threads.

| Device | Engine | Clip | WER | RTF | Decode per 500 ms chunk: mean / p90 / max | Worst behind live | Peak memory | Thermal, worst |
|---|---|---|---|---|---|---|---|---|
| Pixel 6 | Whistle | EN | 4.7% | 0.37 | 186 / 314 / 513 ms | 22 ms | 363 MB | 0 (none) |
| Pixel 6 | Nemotron | EN | 4.7% | 0.30 | 150 / 212 / 347 ms | 0 | 1,116 MB | 0 (none) |
| Pixel 6 | Whistle | FR | 23.7% | 0.78 | 388 / **656 / 1,122** ms | **7.0 s** | 429 MB | 1 (light) |
| Pixel 6 | Nemotron | FR | 24.1% | 0.26 | 130 / 167 / 302 ms | 0 | 1,150 MB | 1 (light) |
| iPhone 11 Pro | Whistle | EN | 4.5% | 0.57 | 283 / 428 / **630** ms | **0.6 s** | 172 MB | fair |
| iPhone 11 Pro | Nemotron | EN | 4.7% | 0.27 | 135 / 166 / 243 ms | 0 | 898 MB | fair (once) |
| iPhone 11 Pro | Whistle | FR | 23.8% | 0.89 | 446 / **720 / 1,266** ms | **18.0 s** | 230 MB | **serious** |
| iPhone 11 Pro | Nemotron | FR | 24.1% | 0.27 | 134 / 166 / 257 ms | 0 | 945 MB | **serious** |

- **Nemotron keeps up everywhere**, at about a quarter to a third of real time, with a worst chunk of 347 ms. It never fell behind on either phone.
- **Whistle does not keep up in French on either phone.** Decode time exceeds the audio duration for one chunk in ten on the Pixel and more often on the iPhone; captions trail by up to 7 s (Pixel) and 18 s (iPhone), with committed-text delay p90 3.7 s and 14.2 s. In English it is borderline on the iPhone (0.6 s behind at worst; committed-text p90 1.08 s).
- **Memory: Nemotron fits.** The iPhone 11 Pro (the 4 GB risk) ran Nemotron at 898-945 MB with about 1.8 GB still available to the app at the end; iOS did not terminate it. On the Pixel, 1.1-1.15 GB with 4.1 GB available. Whistle uses 4-5x less (172-429 MB).
- **Accuracy is the same on every device** for each engine (within 0.2 points of the Mac), as expected for deterministic decoding; device choice affects speed, memory and heat only.
- **Thermal**: the iPhone reached *serious* during the two French runs. The run order matters: Whistle FR (which ran the CPU near saturation) came straight before Nemotron FR with only 60 s between them, so the Nemotron FR figure is likely inherited heat. NFR Requirements should set a thermal check with a cold start per engine; the Pixel stayed at status 0-1 throughout.
- **Model load**: Nemotron 1.7-2.8 s on the phones; Whistle about 10-20 ms.
- **The Cactus iOS archive's "iOS 27.2" minimum is cosmetic**: it ran on iOS 16.3.1 (S5, iOS half).

## S7: watch item

sherpa-onnx PR #4141 (multilingual Nemotron-Labs Unified): **still open and unmerged** at the end of the spike (checked 2026-12-09, last updated 2026-11-13). No change.

## Recommendation (for NFR Requirements; the owner decides)

**Nemotron 3.5 (int8, 560 ms, through `sherpa_onnx` 2.0.3) as the primary local engine on iOS, Android and Zip Broadcast desktop.**

| Criterion | Nemotron 3.5 | Whistle |
|---|---|---|
| English accuracy | 12.5% pooled (tie) | 12.5% (tie) |
| Canadian French accuracy | **20.8%** pooled | 24.3% |
| Keeps up live on both phones, both languages | **Yes** (RTF 0.26-0.30) | No: French falls 7-18 s behind |
| Time to stable text (Mac, neutral) | **Sooner** (by ~0.1 s EN, ~0.5 s FR) | Later |
| Memory | 0.9-1.15 GB on phones (fits the 4 GB iPhone) | **0.17-0.43 GB** |
| Download / app size | 475 MB download; +28 MB runtime (Android), 26 MB (iOS) | **17 MB bundled**; +2.4 MB runtime |
| First-run experience | Download needed (Q4 onboarding; device recogniser meanwhile on mobile) | **Works offline from first launch** |
| Several streams for Zip Broadcast (Q7) | **Yes** (per-stream objects) | No: one global stream per process |
| Platform floor | iOS 13, macOS 10.14/11 (universal, **Intel too**), Android per-ABI | Binaries labelled iOS 27.2/macOS 26 (cosmetic), **no Intel Mac**, source not public |
| Licence | OpenMDW-1.1 (ship agreement + notices) | Apache-2.0 binaries; runtime source not public |
| Per-stream language | `setOption('language', 'fr-CA')`; **no `en-CA` tag** (map to `en-US`) | `en`/`fr` |

Whistle's real strengths (tiny, instant, bundled, offline from first launch) do not outweigh that it cannot caption French live on the project's phones, and its single global stream conflicts with Q7. It remains a candidate **catalog row** for later (C3), for example an English-only "small and instant" option, once the model-recommendation work (S-25 to S-30) exists to explain the trade-off to users.

### What NFR Requirements should take from this

- Latency: Nemotron's token visibility p90 was 342-412 ms on the phones (own timestamps; see the caveat above) and it never fell behind; set NFR-1.1's check on caption delay measured end to end, not engine self-reports.
- Memory: budget about 1 GB for the engine on phones; record the iPhone 11 Pro as the floor device that passed.
- Thermal: a 50-minute back-to-back run reached iOS *serious*; specify a sustained-session test with the screen on (the project's constraint) and a cold start.
- First run: the 475 MB download makes Q4's onboarding and the mobile fallback necessary; Whistle-style bundling is not available with this choice.
- First-word loss at stream start was seen with synthetic clips; not separately confirmed on the podcasts. Check in Functional Design (a short lead-in may be needed).

### Open items

- iOS memory is the app's resident size; it does not capture memory-mapped model pages fully. An Instruments allocation trace in Build and Test would give the jetsam-relevant footprint.
- One device per platform; a low-end Android phone (not the Pixel 6) is the next risk to check.
- S5's Windows and Linux question rests on published binaries (sherpa-onnx 2.0.3 ships win-x64/arm64 and linux-x64/aarch64); no CI compile was run in the spike.
- Hypotheses from the phones are stored only in the git-ignored `data/results/`; nothing from them is committed.

## S6: the `sherpa_onnx` 2.0.3 upgrade (2026-12-08)

| Question | Answer | Evidence |
|---|---|---|
| Does it resolve with the monorepo's pins? | **Yes**, together with `record` 7.2.0: 17 dependencies change. `sherpa_onnx` 1.12.36 becomes the 2.0.3 federated set (Android per-ABI packages, iOS, macOS, Linux, Windows, web); `record` 5.2.1 becomes 7.2.0 with its platform packages | `flutter pub add sherpa_onnx:2.0.3 record:^7.2.0 --dry-run` in `packages/zip_core` (no files changed) |
| Caveat | The root override `record_platform_interface: 1.2.0` still wins over the 2.2.0 that `record` 7 expects. **Remove it in the same change**, as the Unit 15 definition already says | Same dry run: "record_platform_interface 1.2.0 (overridden) (2.2.0 available)" |
| Does it build on iOS with Swift Package Manager? | **Yes.** `sherpa_onnx_ios` 2.0.3 ships a `Package.swift` and `SherpaOnnxC.xcframework`; the harness builds through SPM with no CocoaPods | Harness `flutter build ios --profile` (Flutter 3.47.9) |
| iOS minimum | **iOS 13.0** (`SherpaOnnxC`), below the app's 15.0 | `otool -l` |
| Do the iOS frameworks ship dSYMs? (#55) | **No.** The xcframework holds the framework only; #55's sherpa half stands | `find … -name '*.dSYM'` in the 2.0.3 package |
| macOS onnxruntime minimum (#77) | **#77 goes away with the upgrade.** 2.0.3 ships one universal `libsherpa-onnx-c-api.dylib` (60 MB) with onnxruntime linked in, minimum **macOS 10.14 (x86_64) / 11.0 (arm64)**, depending only on system libraries. #77's 13.4 floor came from 1.12.x's separate `libonnxruntime.1.23.2.dylib` | `otool -l`, `otool -L`, `lipo -archs` on the 2.0.3 package |
| Intel Macs | **Nemotron runs on Intel Macs** through 2.0.3 (the library is universal). Whistle has no native Intel library (S5) | Same |

**Size on Android arm64** (from the harness APK, uncompressed): sherpa-onnx adds `libonnxruntime.so` 22.2 MB + `libsherpa-onnx-c-api.so` 5.2 MB + `libsherpa-onnx-cxx-api.so` 0.4 MB = **27.9 MB**; the Cactus runtime (`libcactus.so`, libc++ linked in) adds **2.4 MB**, plus Whistle's **16.9 MB** model if bundled. On iOS, `SherpaOnnxC.framework` is **26 MB**; Cactus adds about **1.5 MB** to the executable.

## S0: test audio (selected 2026-12-08, approved by James Petersen the same day)

**Source: Statistics Canada's podcasts**, *Eh Sayers* (English) and *Hé-coutez bien!* (French, with Canadian French hosts and guests). They meet the owner's criteria (an official Canadian source, audio with a published transcript), and their terms are better than the alternatives:

| Source | Terms (read 2026-12-08) |
|---|---|
| **Statistics Canada Open Licence** (podcasts) | Use, reproduce, publish, distribute and **sell**, with a source notice; no endorsement implied. Third parties keep their own rights. |
| House of Commons (ParlVU, Hansard) | Reproduction allowed only if accurate, not presented as official and **not commercial**. Hansard is edited. |
| canada.ca | **Non-commercial** reproduction only. |
| NFB | Copyrighted; not used. |

**Clips: six whole episodes** (about 115 minutes in all, 3 per language), scored end to end against the episode transcript instead of cut into 30-60 s excerpts. That avoids hand alignment, covers multi-speaker conversation, and gives each device a long session for the thermal question.

| Id | Episode | Length | Reference words |
|---|---|---|---|
| `en-ep33-wildfires` | *Eh Sayers* 33, wildfires (host and two guests) | 26:17 | 4,546 |
| `en-ep32-aging` | *Eh Sayers* 32, aging population | 19:29 | 2,892 |
| `en-ep30-gdp` | *Eh Sayers* 30, GDP explained | 11:19 | 1,862 |
| `fr-ep33-feux` | *Hé-coutez bien!* 33, feux de forêt | 22:37 | 4,195 |
| `fr-ep32-vieillissement` | *Hé-coutez bien!* 32, population vieillissante | 21:33 | 2,788 |
| `fr-ep30-pib` | *Hé-coutez bien!* 30, le PIB | 13:52 | 2,142 |

- `spikes/phase2/unit15/manifest.json` (spike branch) records each episode's MP3 URL, transcript URL and the MP3's SHA-256. `fetch_audio.py` downloads, checks the hash, converts to 16 kHz mono PCM16 and extracts the transcript with speaker labels and page furniture removed. Audio and transcripts stay in the git-ignored `data/` folder.
- **Reference caveats**: the transcripts are close to verbatim but lightly cleaned (some fillers dropped), and numbers are written as digits, so absolute WER reads high for both engines alike. Four "Mike :" labels remain in `fr-ep33-feux`, where "Mike" is also spoken; that is negligible against 4,195 words. Music and intros are in the audio and not in the transcript, which counts against any engine that transcribes lyrics.

**Locale finding:** Nemotron defines `<fr-CA>` but **no `<en-CA>`**; English is `<en-US>` or `<en-GB>`. The engine needs a mapping from the app's locale to the model's tags (en-CA → en-US). Whistle takes the bare language (`en`, `fr`).

## S3 and S5: the Cactus runtime binaries (2026-12-08)

Cactus 4.0.0 prebuilt runtime, downloaded from `Cactus-Compute/cactus` on Hugging Face (`releases/4.0.0/`, source commit `d6a669a59f43ffc8f50425fe5043dc61dd457f6f`). Each file matched the SHA-256 in the release's `manifest.json`: `macos-arm64/libcactus.a`, `macos-arm64/cactus.h`, `ios-arm64/libcactus.a`, `android-arm64/libcactus.a`.

### S3, static half: the Whistle library imports no network code

`nm -u` on the macOS and iOS archives (two objects each) and the Android archive:
- no socket, DNS, HTTP, TLS, CFNetwork, `NSURL` or `nw_` imports;
- no `dlopen`/`dlsym`, `system`/`popen`/`posix_spawn`/`fork`/`exec`, and no `getenv`;
- no Objective-C classes and no OS frameworks (Metal, Accelerate, Core ML). The library is self-contained C++ over the C++ standard library.

So the library on its own cannot reach the network, read an environment switch or load other code.

**Runtime half (this Mac, 2026-12-08):** the probe below ran under `sandbox-exec` with a profile that denies all network operations, through load, batch transcription and streaming, on three clips. Every run completed normally and the system log recorded no sandbox denial for the process, so it made no network attempt. **S3 verdict: network-silent on macOS** (static and runtime); iOS and Android static only.

### S5: the prebuilt binaries need the newest OS versions

`otool -l` (`LC_BUILD_VERSION`):

| Archive | Minimum OS | Built with SDK |
|---|---|---|
| `macos-arm64/libcactus.a` | **macOS 26.0** | 27.2 |
| `ios-arm64/libcactus.a` | **iOS 27.2** | 27.2 |

**Consequence:** linked as published, Whistle would not run on the iPhone 11 Pro (iOS 16.3.1). It would also raise Zip Captions' iOS minimum from 15.0 (`IPHONEOS_DEPLOYMENT_TARGET`) to 27.2, and Zip Broadcast's macOS minimum from 12.0 (`MACOSX_DEPLOYMENT_TARGET`) to 26.0.

**Building from source is not possible.** The manifest's source commit (`d6a669a…`) is in no public Cactus repository. The public `cactus-compute/cactus` repo (Apache-2.0) holds only Python, tests and a playground. The native source that is public, `cactus-compute/engine`, is an older SDK (v2.2.2) under a **custom licence**: the grant applies only to individuals for non-commercial use, organisations with under USD 2 M in both funding and annual revenue, educational institutions, and registered non-profits; everyone else needs a commercial licence. The 4.0.0 binaries are Apache-2.0 per the Cactus README, but they cannot be rebuilt by us.

**The minimum is cosmetic on macOS (measured).** The archive's imports are long-standing C and C++ runtime calls only (`mmap`, `pthread_create`, `sysctlbyname`, `stdio`, maths, libc++ containers, aligned `new`), nothing introduced after macOS 10.14. A probe linked with `-mmacosx-version-min=12.0` builds with one linker warning ("built for newer 'macOS' version (26.0) than being linked (12.0)"; the same kind as #77) and **runs correctly on this Mac, macOS 15.7.5**, below the stated 26.0. **iOS is still to be confirmed on the iPhone 11 Pro (iOS 16.3.1) in S2**; the iOS archive has the same import profile, so the same result is expected.

**Android**: `android-arm64/libcactus.a` (one object) imports no network, dynamic-loading or environment functions. It uses emulated thread-local storage (`__emutls_get_address`), which the NDK only emits for API levels below 29, so its minimum is below Zip Captions' API 33.

**Intel Macs:** the manifest lists Python wheel tags `macosx_11_0_x86_64`, so an x86-64 macOS library exists inside the wheel (minimum macOS 11.0 by its tag). Whether it can be linked into a Flutter app is still open (S5).

### Integration note: the Cactus C API has one global model and one stream

`cactus.h` (4.0.0) exposes `cactus_load(bytes, n)`, `cactus_transcribe(...)`, `cactus_stream_transcribe_process(pcm, samples, language, keywords, out, cap)` and `cactus_stream_transcribe_stop(out, cap)`. **No call takes a model or stream handle.** There is one loaded model and one stream per process.

**Consequence for Zip Broadcast (Q7: one shared recogniser per model, one stream per input):** with Whistle, Zip Broadcast can caption only one input at a time unless the runtime is changed or run in separate processes. Nemotron through sherpa-onnx has per-stream objects (`OnlineRecognizer.createStream`), so it meets Q7 as designed. S2 records this as an integration finding. It affects Zip Broadcast only; Zip Captions has one input.

The function names have changed since Spike 1.4's plan (`needle_*` there, `cactus_*` in 4.0.0). Cactus's own guide confirms the model: "The native API owns one process-global model and conversation, so run one worker process per fine-tune when several models must stay loaded at once."

## First Whistle measurements (this Mac, macOS 15.7.5, Apple Silicon; indicative only)

A throwaway C probe (`whistle_probe.c`, to be moved to the spike branch) loads `whistle.cact` (SHA-256 matches Hugging Face) through `libcactus.a`, transcribes a clip in one call, then streams it in 500 ms chunks with `cactus_stream_transcribe_process`. **The clips are synthetic, made with macOS `say`** (English: the default voice; French: Amelie, a Canadian French voice), so accuracy here is not a result; S0's real clips will be. Clip text is a fixed test script, not user speech.

| Measure | 8 s English | 7 s French | 165 s English |
|---|---|---|---|
| Model load | 7.9 ms | 4.9 ms | — |
| Batch decode, real-time factor | 0.007 | 0.009 | — |
| Streaming call time per 500 ms chunk | mean 34 ms, worst 62 ms | mean 43 ms, worst 76 ms | mean 70 ms, worst 136 ms |
| Commit lag (audio time when a word is committed minus the word's end) | median 720 ms, max 1,198 ms | — | median 760 ms, p90 1,220 ms, max 3,520 ms |
| Peak resident memory | 63 MB | 62 MB | 159 MB |

- **Streaming cost levels off.** Call time grows over the first few seconds (Whistle re-decodes its buffer) but stays between 40 and 136 ms across the 165 s run, so a long session does not fall behind.
- **Commit lag is the risk to watch.** On a fast Mac, half the words take over 0.75 s from being spoken to being committed, and one in ten over 1.2 s. The pending tail arrives with every call, so interim text is fast. Whether committed text meets NFR-1.1 (< 1 s) on phones is S2's main question.
- English batch output was word-perfect with punctuation. French had substitutions on the synthetic voice; not conclusive.

## First Nemotron 3.5 measurements (same Mac, same clips)

`sherpa-onnx-nemotron-3.5-asr-streaming-0.6b-560ms-int8-2026-06-11` (download SHA-256 matches the GitHub release digest; 666 MB unpacked, encoder 658 MB) through the `sherpa_onnx` 2.0.3 Python package, under the same network-denying sandbox (no denials logged). A throwaway probe (`nemotron_probe.py`) feeds 500 ms chunks and records when each token first appears against its own timestamp.

| Measure | 8 s English, 1 thread | 8 s English, 4 threads | 165 s English, 4 threads |
|---|---|---|---|
| Model load | 1,130 ms | 1,035 ms | 1,047 ms |
| Decode per 500 ms chunk | mean 90 ms, max 126 ms | mean 48 ms, max 65 ms | mean 49 ms, max 74 ms |
| Real-time factor | 0.21 | 0.11 | 0.10 |
| Token first-appearance lag | median 680 ms, p90 920 ms, max 1,060 ms | same | median 420 ms, p90 780 ms, max 1,160 ms |
| Peak resident memory (Python process) | 1,433 MB | 1,207 MB | 1,544 MB |

- **Memory is Nemotron's risk.** About 1.2-1.5 GB resident on the Mac, against Whistle's 63-159 MB. On a 4 GB iPhone 11 Pro this is the main S1 and S4 question.
- **Latency is comfortable on the Mac**: tokens appear within the 1 s budget at p90, and decode cost does not grow over a long session.
- **Language values**: the model's tokens define 39 locale tags (`<fr-CA>`, `<fr-FR>`, `<en-US>`, `<en-GB>`, ...). On real recorded French (the model's own `test_wavs/fr.wav`, resampled to 16 kHz), `fr`, `fr-FR`, `fr-CA` and `auto` all transcribe correctly; only `fr-CA` kept the first word "Ne". Whistle transcribed the same clip perfectly. The app should pass the full locale (`fr-CA`).
- **Synthetic speech is not a valid test input.** On the `say` Amelie clip, Nemotron returned nothing for `fr` and `fr-FR` and English-like gibberish for `fr-CA` and `auto`, while handling real French well. S0's real recordings are required for any accuracy result.
- **Possible first-word loss at stream start**: Nemotron dropped the first word of the English clip ("Good") and, except with `fr-CA`, of the French test clip ("Ne"). To check on real audio; if it holds, the engine needs a short lead-in at session start.
