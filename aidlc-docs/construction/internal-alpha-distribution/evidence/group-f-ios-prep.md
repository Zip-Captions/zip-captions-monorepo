# Unit 11d Group F iOS preparation (F2 scene, F3 export compliance, F1 team ID), 2026-12-03

**Machine**: owner's Apple-silicon Mac. Toolchain: Flutter 3.47.9 (revision `c197ca5199`), Dart 3.13.7 — same checkout as the Alpha 1 Android gate and the M-C smoke. Branch `feature/internal-alpha-distribution` at `abfa514`. No new dependencies. Nothing signed: no `flutter build ipa`, no `codesign`, no `xcodebuild -exportArchive`, no signing step of any kind (P-03, plan §2 rules 1-2); `flutter build ios --no-codesign` is the only iOS build run. The local Supabase stack was NOT started. No iPhone attached — per NFR-U11-IOS-05 the physical-iOS gate stays **pending**; this milestone does not declare Alpha 1.

**Owner decisions followed literally** (run config `.agent/u11-completion-run-config.md`, 2026-12-03): decision 1 (commit `DEVELOPMENT_TEAM`, resolution chain a→b→c) and decision 2 (export compliance "answer accurately", operationalised as the three-command audit + classification; add `ITSAppUsesNonExemptEncryption = false` only if every item is exempt).

## Result

**F2 PASS (no change needed), F3 PASS — key added (every item exempt), F1 PASS — `DEVELOPMENT_TEAM` committed, `xcodebuild -list` parses, `flutter build ios --no-codesign` green. No BLOCKED items.**

## F2 — UIScene adoption: PASS, verified, nothing changed

Manifest: `packages/zip_captions/ios/Runner/Info.plist` carries `UIApplicationSceneManifest` with `UISceneDelegateClassName = FlutterSceneDelegate` (the engine-provided class), `UIApplicationSupportsMultipleScenes = false`, configuration `flutter`, `UISceneStoryboardFile Main`.
Delegate wiring: `Runner/AppDelegate.swift:6` — `@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate`; `didFinishLaunchingWithOptions` defers to `super`; plugin registration and the app's method channels live in `didInitializeImplicitFlutterEngine` (`AppDelegate.swift:18-40`) via `engineBridge.pluginRegistry` / `engineBridge.applicationRegistrar.messenger()`. There is no custom `SceneDelegate.swift` — per the Flutter breaking-change doc that is the correct migrated shape: a custom SceneDelegate is optional and, if created, must subclass `FlutterSceneDelegate`; using `FlutterSceneDelegate` directly in the manifest is the documented target (`Info.plist` XML in the guide matches ours key-for-key).

docs-mcp citation (platform claim, not memory): `flutter-breaking-changes` → `https://docs.flutter.dev/release/breaking-changes/uiscenedelegate` — "Landed in version: 3.38.0-0.1.pre In stable release: 3.38"; "As of the Flutter 3.41 release, `UIScene` support is the default for iOS apps, and eligible apps are migrated automatically"; "if your project uses a custom `AppDelegate` … conform your `AppDelegate` to the `FlutterImplicitEngineDelegate` protocol and move the `GeneratedPluginRegistrant` registration to `didInitializeImplicitFlutterEngine`" — exactly the code above. The build host is Xcode 26.0.1 (Build 17A400; Xcode 27 not present), so the hard launch-fail is not yet in force here; the run verifies adoption rather than relying on it.

Simulator run (debug — allowed for M-D F2 by the run-config device policy):

| Step | Result | Evidence |
|---|---|---|
| Simulator state found | `iPhone 17` (UDID `3A0EDA8C-…B92547`) **Shutdown** | `xcrun simctl list devices` |
| Boot + `open -a Simulator` | booted | `simctl boot` OK |
| `flutter run -d "iPhone 17"` (debug) | app launched and attached | VM Service `http://127.0.0.1:61516/…` advertised; `supabase_flutter: INFO: ***** Supabase init completed *****` (offline-tolerant init, consistent with M-B/M-C observations) |
| Home screen renders | PASS | `flutter-agent-lens` widget tree: `UncontrolledProviderScope` [bootstrap.dart:110] → `ZipCaptionsApp` [bootstrap.dart:112] → `MaterialApp` [app.dart:21] → GoRouter `Navigator` → `ZcAppShell` [zc_router.dart:22] → `PopOutScope`/`BackButtonListener` → `Scaffold` + `AppBar` [zc_app_shell.dart:280-281], bottom nav with the app's own tab labels Captioning / History / Settings (app copy; no transcript text) |
| No red screen / runtime errors | PASS | VM Service runtime-error stream: "No runtime errors found"; no `ErrorWidget` observed in the tree |
| Screenshot | saved | `f2-home-iphone17.png` in session scratchpad `m-d-ios/` only (never the repo) |
| Scene-delegate callback fired (real adoption, not just the key) | PASS | The app's plugin registrations and method channels are created only inside `didInitializeImplicitFlutterEngine`, which the engine's `FlutterSceneDelegate` invokes under the scene lifecycle; the running session registered `GeneratedPluginRegistrant` (Supabase init + shared_preferences read completed, mic-capable UI rendered), so the callback executed |

One warning recorded (plugin-side, not an app defect): `Plugin LocalAuthPlugin uses deprecated application lifecycle events … request UIScene lifecycle support` (flutter-run.log:146) — the app itself is adopted; `local_auth_darwin 1.6.1` still uses application-lifecycle events. Flutter logs it as future-required; no action this unit.

## F3 — export compliance audit: every item exempt ⇒ key added

Commands run (owner decision 2, operationalised):
1. `rg '^  [a-z_0-9]*crypto[a-z_0-9]*:' pubspec.lock` (Melos workspace: single root lock; `packages/*/pubspec.lock` do not exist) → only `crypto` (3.0.7, transitive; pubspec.lock:244ff).
2. `dart pub deps --style=compact` in each of zip_core, zip_captions, zip_broadcast — crypto-relevant entries below.
3. `git grep` of `package:<crypto-family>/` imports across the three packages' `lib/` trees.
4. Supplementary: repo-wide grep for `aes|gcm|cipher|encrypt|hmac|rsa|ecdsa|privatekey|publickey` in the three `lib/` trees → **zero implementation hits**; matches are comments only (e.g. `turn_credentials.dart:19` notes the TURN HMAC-SHA1 is "computed server-side" by coturn). The ADR-006 AES-256-GCM transcript encryption is **not implemented** in this codebase (later-phase scope), so no non-exempt data-at-rest crypto ships.

Classification table (package → where used → classification → rationale + citation):

| Package (lock version) | Where used | Classification | Rationale + citation |
|---|---|---|---|
| `crypto` 3.0.7 | Direct dep of zip_core; only lib/ import `zip_core/lib/src/services/catalog/sherpa_model_manager.dart:6`, used at `:265` (`sha256` stream-hash integrity check of a downloaded model). Also transitive (uuid, google_fonts, sqlite3 build hooks, web_socket_channel, supabase_common, gotrue, build tools) | Exempt — hashes only | pub.dev/documentation/crypto/latest: "A set of cryptographic hashing functions for Dart. The following hashing algorithms are supported: SHA-1 … SHA-512/256, MD5, HMAC". Hashing/HMAC are integrity/authentication primitives, not encryption for confidentiality. Owner classification 2a. |
| `flutter_secure_storage` 9.2.4 | `zip_core/lib/src/services/auth/secure_desktop_local_storage.dart:1`, `zip_broadcast/lib/src/providers/broadcast_providers.dart:3` | Exempt — OS Keychain | pub.dev README: "Uses Keychain for iOS/macOS … platform-specific secure storage solutions". The RSA-OAEP+AES-GCM cipher table in that README is the **Android** implementation (v10+); the iOS path is the system Keychain (OS-provided crypto). Owner classification 2b. Note: the iOS Runner registers `FlutterSecureStoragePlugin` (`GeneratedPluginRegistrant.m:92`) although the app's own lib/ code reaches it only via zip_core's desktop storage/auth services. |
| `supabase_flutter` 2.17.2 (and `supabase` 2.16.1, `gotrue` 2.27.2, `postgrest`, `storage_client`, `functions_client`, `realtime_client`) + `http` 1.6.0 + `dio` 5.9.2 | zip_captions `lib/src/bootstrap.dart:9`; zip_core auth/signalling/broadcast/TURN services (`supabase_auth_service.dart:7`, `supabase_signaling_service.dart:3`, `supabase_turn_credential_service.dart:1`, etc.); zip_broadcast `main.dart:9` | Exempt — TLS | Owner classification 2c ("Supabase/HTTP = TLS"). Transport to the self-hosted Supabase is HTTPS/WSS; Dart's `dart:io HttpClient` runs on the Flutter engine's bundled BoringSSL — a published, standard TLS 1.2/1.3 implementation (the engine binary is Apple-notarised Flutter's own). Apple's "Complying with encryption export regulations" treats HTTPS-style use as "typically … exempt"; recorded here as a docs claim, cited below. |
| `dart_jsonwebtoken` 3.4.1 → `pointycastle` 4.0.0 | **No lib/ imports in any of the three packages.** Transitive only: `gotrue 2.27.2` depends on `dart_jsonwebtoken` (deps line), which depends on `pointycastle`. Actual behaviour in this build, from the pub-cache sources: `gotrue/lib/src/helper.dart:11` "Decodes a JWT token without performing validation" and `:55` payload-decode variant (no crypto); `gotrue/lib/src/gotrue_client.dart:1782` `JWT.verify(token, signingKey.publicKey)` — RS256/ES256 verification against the Supabase Auth server's JWKS endpoint (`:1725-1743`) | Exempt category — authentication / digital signatures, standard published algorithms | This is the audit's one non-OS crypto implementation and was verified, not classified from memory: dart_jsonwebtoken pub.dev README — "JSON Web Tokens are an open, industry standard RFC 7519 method", supported-algorithms table = HS256/384/512, RS/PS 256/384/512, ES256/256K/384/512, EdDSA (the JWA algorithm set, RFC 7518); pointycastle pub.dev README — "A Dart library for encryption and decryption … ports of Bouncy Castle … expected results … taken from … standards", i.e. published standard algorithms. Its **only** reachability from the app is gotrue's auth-token decode/verify ⇒ authentication/digital signatures, which the owner's decision already rules exempt ("Supabase/gotrue … = TLS"); it performs no data-at-rest or data-in-transit encryption for the app. EAR cross-check (see citations): not "non-standard cryptography" (published IETF algorithms), and no "custom or changeable cryptography" — the app exposes no cipher/algorithm choice to users (15 CFR §740.17(b)(2)(i)(C)(2) criteria for the non-exempt classification request are not met). |
| `archive` 3.6.1 | Only `sherpa_model_manager.dart:5` (`import 'package:archive/archive_io.dart'`), used at `:287-289` (`BZip2Decoder`, `TarDecoder`) to unpack the model archive after the SHA-256 check | Not encryption — compression only | Decompression of BZip2/Tar; no encrypted-zip or password path exists in the used code. pub.dev/documentation/archive: "Encode and decode zip, tar, bzip2, gzip … archives". No exempt/non-exempt question arises. |
| `flutter_webrtc` 1.6.2+hotfix.4 | zip_core webrtc services (`peer_connection_factory.dart:3`, `peer_connection_handle.dart:1`, `web_rtc_broadcast_transport.dart:4`, `web_rtc_viewer_transport.dart:4`, `selected_candidate_route.dart:1`); no lib/ import in zip_captions/zip_broadcast (the app does not open peer connections itself), but the native plugin **is linked** into the iOS binary: `GeneratedPluginRegistrant.m:93` registers `FlutterWebRTCPlugin`; `WebRTC` SPM product appears in `xcodebuild -list` | Exempt category — IETF-standard transport crypto (DTLS-SRTP) | RFC 8827 (WebRTC Security Architecture, IETF Proposed Standard) §6.5: "Implementations MUST support SRTP … MUST support DTLS and DTLS-SRTP … All data channels MUST be secured via DTLS. All implementations MUST support DTLS 1.2 with the TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256 cipher suite … The DTLS-SRTP protection profile SRTP_AES128_CM_HMAC_SHA1_80 MUST be supported"; §6.5: "When DTLS-SRTP is used, the API MUST NOT permit the JS to obtain the negotiated keying material". IETF-adopted standard protocols (the ASC overview names IETF as a recognised standards body), app has no key management and users cannot change the cryptography. Same exempt category as the owner's TLS classification for transport. |
| `uuid` 4.5.3 | zip_core (`peer_id.dart:1`, `transcript_writer_target.dart:4`, etc.), zip_broadcast (recording notifier, browser source server) | Not encryption | Depends on `crypto` for the CSPRNG feeding v4 UUID generation — random number generation, no cipher. |
| `google_fonts` 6.3.3 | zip_captions `bootstrap.dart:6`, `settings_screen.dart:5`, `appearance_panel.dart:4`; zip_core overlay/caption widgets; zip_broadcast `main.dart:6` | Exempt — hashes | Uses `crypto` to hash font bytes for its asset cache keys (dependency line `[crypto flutter http path_provider]`); hashing only. |
| `web_socket_channel` 3.0.3 / `realtime_client` | zip_core signalling (Supabase Realtime) | Exempt — TLS | WebSocket handshake hashes (SHA-1 per RFC 6455) over a `wss://` TLS transport. |
| `sqlite3` 3.8.0 (via drift) | History storage in zip_core | Not encryption | `crypto` appears in its dep list only in the build-hook context (`hooks code_assets native_toolchain_c`); no encryption extension (no SQLCipher) is used. |
| `build_runner` 2.16.2, `riverpod_generator`, `analyzer`, `build_daemon`, `obs_websocket` (zip_broadcast dev tooling), `http_mock_adapter` | dev_dependencies only | Not in the shipped binary | Build-time/test tooling; not linked into `Runner.app`. |

Citations used for the platform/behaviour claims (docs-mcp `search_docs`/`read_page`/`fetch_url`, plus webfetch where the library is not indexed):
- Apple, "Complying with Encryption Export Regulations" (developer.apple.com/documentation/security/complying_with_encryption_export_regulations): "Set the value to `NO` if your app—including any third-party libraries it links against—doesn't use encryption, or if it only uses forms of encryption that are exempt from export compliance documentation requirements… the use of encryption that's built into the operating system—for example, when your app makes HTTPS connections using URLSession—is exempt".
- App Store Connect Help, "Overview of export compliance" (developer.apple.com/help/app-store-connect/manage-app-information/overview-of-export-compliance): non-standard cryptography = "algorithms or protocols that have not been adopted or approved by a duly recognized international standards body (e.g., IEEE, IETF, ISO, ITU, ETSI, 3GPP, TIA, and GSMA) and haven't otherwise been published" — the algorithms above are all IETF/RFC standards.
- 15 CFR §740.17 (eCFR, License Exception ENC): the classification-request triggers that would defeat exemption are §740.17(b)(2)/(b)(3) items — proprietary/"non-standard cryptography" and "Custom or changeable cryptography … can be easily changed by the user" ((b)(2)(i)(C)(2)) — none apply; standard-algorithm mass-market software needs no documentation upload.
- crypto / flutter_secure_storage / dart_jsonwebtoken / pointycastle / archive package documentation (pub.dev, fetched above).
- RFC 8827 §6.5 (rfc-editor.org) for the WebRTC DTLS-SRTP claim.

**Determination**: every item falls in Apple's exempt forms (OS Keychain, OS/engine TLS-family transport, hashing/HMAC, and authentication/digital-signature use of standard published algorithms). No symmetric/asymmetric **data** encryption outside OS-provided crypto or TLS exists in the shipped code — grep-proven above. Per owner decision 2 the key was added:

`packages/zip_captions/ios/Runner/Info.plist`:
```xml
<!-- Export compliance answer per NFR-U11-IOS-04 and owner decision 2 of .agent/u11-completion-run-config.md (2026-12-03): every linked crypto-family dependency is exempt (Dart crypto = hashes only, flutter_secure_storage = OS Keychain, Supabase/gotrue/HTTP = TLS plus auth-only standard JWT signature verification, WebRTC = IETF-standard DTLS-SRTP). -->
<key>ITSAppUsesNonExemptEncryption</key>
<false/>
```
`plutil -lint packages/zip_captions/ios/Runner/Info.plist` → `OK`.

Scope note: this determination covers the alpha's current dependency set. If a later phase ships the ADR-006 AES-256-GCM transcript encryption, the export-compliance answer must be re-audited before that build ships (that implementation would be outside OS-provided crypto and is exactly the case owner decision 2 rules BLOCKED-for-key).

**RATIFIED (James Petersen, 2026-12-03, in-session): the exemption stands — the key stays; the first-upload confirmation remains open as the Part 1 D checklist row.** Original item, raised as NEEDS JAMES: the key-add above classifies gotrue's transitive `dart_jsonwebtoken`+`pointycastle` JWT signature verification (authentication/digital signatures, standard RFC 7518 algorithms) as exempt rather than invoking decision 2's catch-all ("any symmetric/asymmetric implementation outside OS-provided/TLS ⇒ BLOCKED, add nothing"). The review round 1 verified the exemption is grounded (Apple ASC non-standard-crypto definition, 15 CFR §740.17(b)(2)(i)(C)(2), Part 772 authentication definition) and judged it approve-with-ratification. If the literal catch-all reading is preferred, delete the `ITSAppUsesNonExemptEncryption` key and answer compliance manually at upload.

## F1 — DEVELOPMENT_TEAM: committed for Runner Debug+Release

Resolution chain (owner decision 1, in order):
1. `security find-identity -p codesigning` — verbatim:
   ```
   Policy: Code Signing
     Matching identities
     1) 0BFD3514BD040E00D22E63D6A1D0E7E1850F6DBF "Apple Development: James Petersen (73Z57WZZ6P)"
        1 identities found

     Valid identities only
        0 valid identities found
   ```
   One identity, not currently valid; the parenthesised token `73Z57WZZ6P` is the certificate's key-ID field in the Apple Development naming scheme — it matches no team ID in step 2 or in the run config, so step (a) yields **no usable team ID** (recorded rather than guessed; the run config pre-checked 0 identities, the count changed to 1 since — noted as an environment observation).
2. `defaults read com.apple.dt.Xcode IDEProvisioningTeamByIdentifier` — verbatim (account UUID `A4C99EFC-…`): two teams registered: `teamID = 6RFWZWPM8H; teamName = "Solutions Zip"; teamType = Company; isFreeProvisioningTeam = 0` and `teamID = F28TQK668N; teamName = "James Petersen (Personal Team)"; teamType = "Personal Team"; isFreeProvisioningTeam = 1`. Step (b) yields a paid team whose ID equals the owner string; the free Personal Team is not the alpha's team.
3. Owner-provided: `TEAM_ID = 6RFWZWPM8H` (run config decision 1c, developer.apple.com Account overview card, 2026-12-03).

All usable evidence converges on **6RFWZWPM8H** (the paid "Solutions Zip" Company team) — used exactly as decided; nothing re-interpreted.

Edit: `packages/zip_captions/ios/Runner.xcodeproj/project.pbxproj` — `DEVELOPMENT_TEAM = 6RFWZWPM8H;` inserted in alphabetical key position in exactly **two** build configurations: `Runner` target `Debug` (line 684) and `Runner` target `Release` (line 707) — the blocks carrying `INFOPLIST_FILE = Runner/Info.plist` + `PRODUCT_BUNDLE_IDENTIFIER = app.zipcaptions.captions`. `rg -c DEVELOPMENT_TEAM` = 2. RunnerTests, both Profile configurations and the project-level configurations are untouched (diff confirms). No other iOS build-setting change; setting the key signs nothing.

### Gates

`xcodebuild -list -project packages/zip_captions/ios/Runner.xcodeproj` — parses cleanly (exit 0), verbatim tail:
```
Information about project "Runner":
    Targets:
        Runner
        RunnerTests

    Build Configurations:
        Debug
        Release
        Profile

    If no build configuration is specified and -scheme is not passed then "Release" is used.

    Schemes:
        app-links
        file-selector-ios
        flutter-webrtc
        FlutterFramework
        FlutterGeneratedPluginSwiftPackage
        local-auth-darwin
        package-info-plus
        Runner
        share-plus
        shared-preferences-foundation
        speech-to-text
        url-launcher-ios
        wakelock-plus
        WebRTC
```

`flutter build ios --no-codesign` (in `packages/zip_captions`) — PASS, verbatim tail (full log: scratchpad `m-d-ios/build-ios.log`):
```
Warning: Building for device with codesigning disabled. You will have to manually codesign before deploying to device.
Building app.zipcaptions.captions for device (ios-release)...
The following plugins do not support Swift Package Manager for ios:
  - flutter_secure_storage
  - permission_handler_apple
  - record_darwin
  - sherpa_onnx_ios
This will become an error in a future version of Flutter. Please contact plugin maintainers to request Swift Package Manager adoption.
Running pod install...                                             791ms
Running Xcode build...
Xcode build done.                                           51.3s
✓ Built build/ios/iphoneos/Runner.app (74.2MB)
```

`flutter run -d "iPhone 17"` (debug Simulator) — result and evidence in the F2 table; ended with `Lost connection to device.` after the run was terminated.

## Cleanup

- `flutter run` (pid 87281) terminated; app terminated on the device; `pgrep -fl "flutter run"` → none. (Pre-existing `flutter_tester` processes from an unrelated project under `/private/tmp/owntone-night` were left untouched — not started by this run.)
- `flutter-agent-lens` VM Service and DTD connections disconnected.
- Simulator: found **Shutdown**, used booted, returned to **Shutdown** (`xcrun simctl shutdown` → verified `(Shutdown)`).
- Screenshots and logs stay in the session scratchpad (`m-d-ios/`): `f2-home-iphone17.png`, `flutter-run.log`, `build-ios.log`. Nothing in the repo.
- No transcript text anywhere in this file (SECURITY-03: app-copy tab labels only).
