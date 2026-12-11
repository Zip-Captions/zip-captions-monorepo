# Unit 15 Dependency Records (SECURITY-10)

**Unit**: Unit 15, Local-Model Speech Engine.
**Dependencies**: `sherpa_onnx` (changed), `record` (changed), `device_info_plus` (new). All three go in `packages/zip_core/pubspec.yaml`.
**Status**: **APPROVED 2026-12-10 by James Petersen** ("approved the dependency records"), all three. Code Generation may change `pubspec.yaml` as recorded, **subject to the "Approval obligations" at the end**: the "to check" items are completed first, with anything unexpected reported as a blocking finding before the pubspec change.
**Precedent**: `construction/automated-test-suite/patrol-security-10.md`.

Checked on 2026-12-09: pub.dev package metadata and scores; for `sherpa_onnx` and `record`, the spike's dry-run on the monorepo (Unit 15 spike report, S6); for `device_info_plus`, a `flutter pub add device_info_plus --dry-run` in `packages/zip_core`. Items marked **to check** are not yet read from the released archives and are checked at Code Generation before the pubspec change, with any surprise reported as a blocking finding.

---

## 1. `sherpa_onnx` 1.12.36 to 2.0.3

| Question | Finding |
|---|---|
| Why | The only runtime for the chosen model. Nemotron 3.5 needs 1.13.5 or later; 2.0.3 was the version measured in the spike |
| Version | **2.0.3** (2026-11-22). Pin exactly in the pubspec (`sherpa_onnx: 2.0.3`), because it is a federated set of native-binary packages. Latest on pub.dev is **2.0.4**; it was not measured. Moving to it is a separate, deliberate change |
| Publisher and source | `github.com/k2-fsa/sherpa-onnx/tree/master/flutter`. No verified publisher badge on pub.dev. 131 likes, 148,671 downloads in 30 days, 140 of 160 points |
| Licence | Apache-2.0 (pub.dev tag). The **model** is separate: OpenMDW-1.1, handled by Functional Design (name and link shown) |
| Lockfile change | 17 dependencies change together with `record` (spike S6): `sherpa_onnx` becomes the 2.0.3 federated set (Android per-ABI packages, iOS, macOS, Linux, Windows, web), plus `ffi` |
| Native code | Prebuilt `libsherpa-onnx-c-api` and onnxruntime for each platform, shipped inside the platform packages: Android arm64 adds about 27.9 MB, iOS `SherpaOnnxC.framework` is 26 MB, macOS is one universal 60 MB library (minimum macOS 10.14 x86_64 and 11.0 arm64). iOS minimum 13.0. Builds on iOS through Swift Package Manager |
| Permissions and network | None added by this package. **To check**: that the released archives contain no network code (the spike's S3 did this check for a different runtime, Cactus, not for sherpa) |
| Known gaps | The iOS frameworks ship no dSYMs (issue #55 stands) |
| Residual risk | A compromised release would ship native code. Bounded by the exact pin, the committed lockfile, review of the changelog on each upgrade, and the fact that the engine takes no network input and runs on audio and a hash-verified model |

## 2. `record` 5.2.1 to 7.2.0

| Question | Finding |
|---|---|
| Why | Raw PCM capture (`startStream`, PCM16 16 kHz mono) on Android, iOS, macOS, Windows and Linux. `record` is declared today but imported nowhere |
| Version | **7.2.0** (2026-11-11), latest on pub.dev. Requires Dart 3.12 and Flutter 3.44 or later; ours are Dart 3.13.7 and Flutter 3.47.9. Use `^7.2.0`, with the lockfile pinning the exact resolution |
| Publisher and source | Publisher `cow-level.ovh`, `github.com/llfbandit/record`. 902 likes, 1,833,376 downloads in 30 days, 160 of 160 points. Licence BSD-3-Clause |
| Lockfile change | `record` plus its platform packages (`record_android`, `record_darwin`, `record_linux`, `record_windows`, `record_web`) and `record_platform_interface` 2.2.0. **The root override `record_platform_interface: 1.2.0` must be removed in the same change**, or it still wins over the version `record` 7 expects (spike S6) |
| Permissions | Microphone only, already declared by Unit 10 for the mobile apps. Zip Broadcast on macOS needs the `com.apple.security.device.audio-input` entitlement and `NSMicrophoneUsageDescription`; both are scoped to Unit 15 in the unit definition |
| Network and telemetry | **To check**: none expected; confirm in the released archives |
| Residual risk | A compromised release could capture audio. Bounded by the lockfile pin, the changelog review on upgrade, and the fact that the app already requests the microphone and the user sees the captioning state. Unverified: whether `record` 7 opens two input devices at once on macOS (Build and Test) |

## 3. `device_info_plus` (new), 12.3.0

Evaluated at 12.4.0 and pinned to 12.3.0: see the amendment at the end. The findings below are those of the 12.4.0 evaluation.

| Question | Finding |
|---|---|
| Why | Reads physical memory for the catalog's hard limit (BR2.4). No existing dependency does |
| Version | Resolves to **12.4.0** (2026-03-30) in `zip_core` by dry-run today. Latest on pub.dev is 13.3.0; why the workspace does not take it was **not investigated** (likely a shared constraint). Use `^12.4.0` with the lockfile pin |
| Publisher and source | Publisher `fluttercommunity.dev`, `github.com/fluttercommunity/plus_plugins`. 3,043 likes, 5,078,782 downloads in 30 days, 150 of 160 points. Licence BSD-3-Clause |
| Lockfile change | The dry-run reported three dependencies changed in the workspace: `device_info_plus` 12.4.0, `device_info_plus_platform_interface` 7.0.3 and one more, **to identify** from the full dry-run output before approval. The package depends on `ffi`, `file`, `flutter_web_plugins`, `meta`, `web`, `win32`, `win32_registry` |
| What it reads | Physical memory only: `physicalRamSize` (Android, iOS), `memorySize` (macOS), `systemMemoryInMegabytes` (Windows). Linux has no value and uses `dart:io` on `/proc/meminfo` instead. No other field is used or stored |
| Permissions and network | None expected. **To check** in the released archive |
| Residual risk | The package exposes more device identifiers than this unit uses (for example identifiers on some platforms). The unit reads one number and never logs, stores or sends the rest; a code review rule and a test (TP-15's logging check covers logs) enforce this |

## "To check" results (2026-12-10, before the pubspec change)

Read from the released packages in the pub cache (sources and native binaries) and from `flutter pub add --dry-run`.

| Item | Result |
|---|---|
| Network code in `sherpa_onnx` 2.0.3 | None in Dart or platform sources. The macOS, iOS, Android arm64 and Linux x64 libraries import no networking symbols. The web package's wasm loader fetches its module; neither app ships a web build |
| Network code in `record` 7.2.0 and its platform packages | None |
| Network code in `device_info_plus` 12.4.0 | None |
| Permissions added | Only `RECORD_AUDIO`, from `record_android`, already declared |
| Third dry-run change | `win32_registry` 2.1.0. `device_info_plus` 13.x is blocked because `share_plus` 11 needs `win32` 5 |
| Unexpected, D1 | `record_linux` 2.2.0 runs `parecord`, `pactl` and `ffmpeg`; PCM streaming needs `parecord` (`pulseaudio-utils`). **Accepted by James Petersen 2026-12-10**: a Linux requirement; a missing program is an input error with a message |
| Unexpected, D2 | Windows `onnxruntime.dll` registers an ETW telemetry provider, as the 1.12.x version in use does. **Accepted by James Petersen 2026-12-10** while Windows is compiled only. Backlog: turn ONNX Runtime telemetry off before a Windows release |

## Approval obligations

1. Before the pubspec change: complete each **to check** item and report anything unexpected as a blocking finding.
2. Remove the `record_platform_interface: 1.2.0` override in the same change as `record` 7.2.0.
3. Pins: `sherpa_onnx: 2.0.3` exact; `record: ^7.2.0`; `device_info_plus: 12.3.0` (amended, below); the committed `pubspec.lock` pins the resolution.
4. Each upgrade is a separate change with its changelog read and this record's version line updated.
5. `device_info_plus` is used through `PhysicalMemoryProbe` only; no other code imports it.

## Amendment (2026-12-10): `device_info_plus` pinned to 12.3.0

**Approved by James Petersen 2026-12-10.** Replaces the `device_info_plus` version in section 3 and obligation 3: the pin is `12.3.0`, exact.

- **Reason**: 12.4.0 calls `isiOSAppOnVision`, which needs the iOS 26.1 SDK. The release Mac has Xcode 26.0.1 and its App Store offers no update, so the iOS app did not build.
- **Checked**: 12.3.0 reports `physicalRamSize` on Android and iOS, the value the unit reads, and does not call `isiOSAppOnVision`. Same publisher, repository and licence as section 3.
- **Revisit**: the pin can be raised once the release Mac has an SDK of 26.1 or later.
