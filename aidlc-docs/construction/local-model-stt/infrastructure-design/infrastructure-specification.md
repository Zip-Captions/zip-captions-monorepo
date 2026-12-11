# Unit 15 Infrastructure Specification

**Stage**: Infrastructure Design. **Inputs**: `../nfr-design/` (approved 2026-12-09), `../nfr-requirements/`, `../functional-design/`. **Answers**: `construction/plans/local-model-stt-infrastructure-design-plan.md` (Q1 to Q5 and Follow-ups 1 to 3, 2026-12-10).
**Scope**: this unit adds no server, database, queue or cloud resource. Its infrastructure is the model's source, the platform permissions and entitlements, one bundled file and one repository page. Where the unit definition said "macOS verified, Windows and Linux compiled in CI", the existing CI already does the compiling (see `cicd-pipeline.md`).

## 1. Deployment

| Facet | Choice | Rationale |
|---|---|---|
| Compute model | None added. Recognition runs on the user's device in the app process (a background isolate, NFR Design section 1) | Offline-capable, no audio leaves the device (NFR-U15-SEC-02) |
| Networking, egress | One new outbound use: an https download of the model archive from the catalog's URL list. Today's single URL is the upstream GitHub release asset (Q2 = A). The download code refuses any non-https URL and any host not present in the bundled catalog. No inbound networking | Smallest surface; the pinned SHA-256 makes the host untrusted for content |
| Networking, Android | Add `android.permission.INTERNET` to Zip Captions' **main** manifest. It is needed for the model download and for joining a broadcast (Q1). Add a network security configuration: cleartext not permitted, system certificate authorities only. Replace the manifest comment "no INTERNET" (BR-U10-32) with the reason for the permission | Q1 = A. Without it a release build cannot reach the network at all (finding I1) |
| Networking, iOS | No permission needed. App Transport Security's default (https only) is kept | |
| Networking, macOS (Zip Broadcast) | `network.client` already in both entitlement files; no change | I2 |
| Microphone, macOS (Zip Broadcast) | Add `com.apple.security.device.audio-input` to `Release.entitlements` and `DebugProfile.entitlements`, and `NSMicrophoneUsageDescription` to the macOS `Info.plist`. Proposed text: "Zip Broadcast uses the microphone to turn speech into live captions on this Mac. It doesn't send your audio anywhere." | Unit definition scope item 7; the App Sandbox blocks capture without it |
| Microphone, other platforms | Android `RECORD_AUDIO` and iOS strings already exist (Unit 10). Windows and Linux need no manifest entry | I2 |
| Deployment floors | Unchanged: iOS 15.0, macOS 12.0, Android minSdk 33. `sherpa_onnx` needs iOS 13 and macOS 11 | I3 |
| Storage, model | App-private support directory per platform (`path_provider`), excluded from backups. About 0.7 GB installed; install peak about 1.4 GB (NFR Design section 0) | NFR-U15-SEC-06 |
| Storage, catalog | One JSON file bundled as an asset in `packages/zip_core` (`assets/models/catalog.json`, listed under `flutter: assets:` in `zip_core`'s pubspec, read as `packages/zip_core/assets/models/catalog.json`). It is the single source the apps read and a later web page can read from the repository. Fields as Functional Design Q5, plus a list of download URLs per file set. Digests are 64 hex characters, URLs are https | Functional Design Q4 |
| Storage, old catalog URL | The constant `catalogUrl` (`cdn.zipcaptions.app/models/catalog.json`) points at a host that does not exist (I4). It and the code that fetches the catalog are removed in this unit | Finding F6 |
| Licence page | `docs/licences/nemotron-3.5.md` in this repository: the OpenMDW-1.1 agreement, NVIDIA's notices and the model source. Linked from the first-run step, the download confirmation and the picker by its GitHub address on the default branch. The same text is registered with Flutter's `LicenseRegistry` so the app's licences screen shows it (Q3 = A, Q4 = A) | I6; Functional Design Q5 follow-up |
| Environments | Debug and profile builds keep their own `INTERNET` manifests; the main manifest now carries it for release too. No staging or production services exist | |
| IaC | None. Configuration lives in the manifests, entitlements, `Info.plist`, the catalog file and the workflow files | |
| Sizing | Install size grows about 28 MB on Android arm64, 26 MB on iOS, 60 MB on macOS (spike S6). Download 475 MB; disk peak about 1.4 GB | Spike report |

## 2. Infrastructure services

| Service | Role | Configuration | Notes |
|---|---|---|---|
| GitHub release asset `k2-fsa/sherpa-onnx`, release `asr-models`, file `sherpa-onnx-nemotron-3.5-asr-streaming-0.6b-560ms-int8-2026-06-11.tar.bz2` | File host for the model | 475,271,763 bytes; SHA-256 `c6bf5e0df765f9d5b43bc9e0536d4b4b3e7d40bdf5ecf13e45f134c51c05ae3a`; resumable by range request | Third party. We do not redistribute the model, so the agreement-and-notices obligation of OpenMDW-1.1 is met by the licence page and in-app licences list. Availability is not monitored (Follow-up 2 = B); see section 4 |
| `zipcaptions.app` | Not used by this unit | | Q4 = A chose a repository page |
| Supabase, Coturn, signaling | Not touched | | |

## 3. Platform configuration changes (the whole list)

| # | File | Change |
|---|---|---|
| 1 | `packages/zip_captions/android/app/src/main/AndroidManifest.xml` | Add `INTERNET`; add `android:networkSecurityConfig="@xml/network_security_config"`; replace the BR-U10-32 comment |
| 2 | `packages/zip_captions/android/app/src/main/res/xml/network_security_config.xml` (new) | `cleartextTrafficPermitted="false"`; `trust-anchors` system only |
| 3 | `packages/zip_broadcast/macos/Runner/Release.entitlements`, `DebugProfile.entitlements` | Add `device.audio-input` |
| 4 | `packages/zip_broadcast/macos/Runner/Info.plist` | Add `NSMicrophoneUsageDescription` |
| 5 | `packages/zip_core/pubspec.yaml` | `sherpa_onnx` 2.0.3, `record` 7.x, `device_info_plus` (after the SECURITY-10 approvals); catalog asset entry. Root `pubspec.yaml`: remove `record_platform_interface: 1.2.0` override |
| 6 | `packages/zip_core/assets/models/catalog.json` (new) | The catalog |
| 7 | `docs/licences/nemotron-3.5.md` (new) | Licence page |
| 8 | Play Console data-safety answers (not a file) | Record the new permission; nothing collected, nothing shared. Done by the owner at release; listed so it is not forgotten |
| 9 | Play Console and App Store Connect | No change needed for iOS. For Android, the privacy copy that says the app has no network access, if any exists, is updated by the owner |

## 4. Accepted risks recorded here

- **Upstream availability is unmonitored.** If the upstream asset is renamed or removed, downloads fail with a clear error until an app release updates the catalog or adds a mirror URL. The unit's fallback on phones is the device recogniser; Zip Broadcast waits. The OpenHands weekly check (`openhands-model-check-spec.md`) is the intended monitor; if it cannot be deployed, no substitute is built (Follow-up 2 = B).
- **A third-party host serves 475 MB per install.** GitHub's terms and rate limits apply; at alpha scale this is not a concern. A project mirror is a catalog data change if it ever is.
- **The Android `INTERNET` permission is broader than the app's use** (Android has no per-host permission). The restriction to catalog hosts and https is enforced in code, tested (TP-12 family), and reviewed; the permission itself cannot be narrowed.

## 5. Shared infrastructure

None. Zip Captions and Zip Broadcast share code through `zip_core` but each keeps its own model directory and settings; nothing is provisioned in common.
