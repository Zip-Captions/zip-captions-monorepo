# Export Compliance Audit, Unit 16 (EXP-01 to EXP-05)

Date: 2026-12-14. Scope: the Zip Broadcast macOS alpha, `app.zipcaptions.broadcast`. This file is a proposal. It does not decide anything: `ITSAppUsesNonExemptEncryption` and `ZB_EXPORT_KEY_STATE` stay as they are (key absent, state `absent`) until James Petersen makes the determination (EXP-05, PLIST-02).

Bundle inspected: the owner's development-signed Release build (macOS 15 build Mac). Non-secret reads only: `nm`, `strings`, `otool -L`, `file`. Nothing was run or built for this audit.

## EXP-01: carried-over items, grep re-run

Unit 11's grep (`aes|gcm|cipher|encrypt|hmac|rsa|ecdsa|privatekey|publickey`, case-insensitive) over `packages/zip_core/lib` and `packages/zip_broadcast/lib`, Dart files, generated and localisation files excluded. Five hits, none code:

| File | Hit | Reading |
|---|---|---|
| `zip_core/.../signaling_codec.dart:223` | "adversarial" | Substring `rsa`; a comment |
| `zip_core/.../signaling_message.dart:8` | "adversarial" | Same |
| `zip_core/.../turn_credentials.dart:19` and `.freezed.dart:20,231` | "base64(HMAC-SHA1(sharedSecret, username)), computed server-side" | A doc comment: the TURN credential is computed on the server. The app only stores and forwards it |

No new hit since Unit 11. `package:crypto` has three importers, all new since Unit 11 (the local speech engine, Unit 15): `local_stt/install/readiness_checker.dart`, `install_worker.dart` and `safe_extractor.dart`. Every use is `sha256` (a stream hash of the downloaded model archive and its files, compared with a published digest). That is the same class as the Unit 11 model-installer hash: integrity hashing, no encryption.

Carried over as ratified, not re-asked: hashing (`crypto` 3.0.7, SHA-256), the OS keychain (`flutter_secure_storage` 9.2.4, macOS `SecItem*` calls), TLS (`supabase_flutter` and HTTP clients), standard JWT signature verification (`dart_jsonwebtoken` 3.4.1, transitive through `gotrue`; no importer in `lib/`), and IETF DTLS-SRTP (`flutter_webrtc` 1.6.2+hotfix.4).

## EXP-02: classified anew

| Item | Version | Source | Classification |
|---|---|---|---|
| `obs_websocket` | 5.2.3+2 | `lib/src/obs_websocket_base.dart:208,210` and `util/util.dart:41-42` (pub cache): `base64(sha256(password + salt))`, then `base64(sha256(secret + challenge))`. Imports `package:crypto`. Transport is plain `ws://` | Authentication hashing only (SHA-256, the OBS WebSocket 5 protocol). No cipher, no TLS implementation. Exempt on the same footing as the carried-over hashing |
| Browser source | n/a | `lib/src/output/browser_source/browser_source_server.dart`: plain HTTP on loopback; the token compare is a string compare. The grep above shows no cryptography in the file | No cryptography |
| `sherpa_onnx` / `sherpa_onnx_macos` | 2.0.3 | `nm` and `strings` on `libsherpa-onnx-c-api.dylib` (see EXP-03): no cryptographic symbols. The only hits are the word "sha256" in an error message (`'...' is not a valid sha256:<hex> URI`) and unrelated C++ names | No cryptography |
| `record` (`record_darwin`) | 7.2.0 (plugin 2.0.0 or 1.2.2 per the build) | Plugin source under `darwin/` has no CryptoKit, CommonCrypto, `SecKey`, AES or encrypt reference. Audio capture through AVFoundation | No cryptography |
| `speech_to_text` | 7.5.0 | Plugin source has none of the same references. The main executable links `Speech.framework` (Apple's own, the OS recogniser) | No cryptography in the plugin; OS-provided framework |
| `local_auth_darwin` | 1.6.1 | Plugin source has none. The main executable links `LocalAuthentication.framework` (Apple's own). Only `isDeviceSupported()` is called (`zip_core/.../device_auth_status_io.dart:11`) | OS-provided; no cryptography |

## EXP-03: native frameworks in the bundle

Every Mach-O file under `Contents/` is universal (arm64 and x86_64). The non-Apple ones are the main executable and seven frameworks or libraries:

| Binary | `nm` / `strings` result | Classification |
|---|---|---|
| `WebRTC.framework` | Contains BoringSSL (`third_party/boringssl/src/crypto/...` source paths in `strings`; `nm` shows DTLS and `SSLCertChain` C++ symbols). This is the stack behind DTLS-SRTP | The carried-over IETF DTLS-SRTP item (EXP-01). See the flag below |
| `libsherpa-onnx-c-api.dylib` | No crypto symbols (the `nm` matches are C++ names such as `ReverseSequence`, `hash_table`, `KeepAspectRatio`; the `strings` matches are the "sha256" error text above) | None |
| `sqlite3.framework` | 0 matches on both | None |
| `flutter_secure_storage_macos.framework` | Imports `SecItemAdd`, `SecItemCopyMatching`, `SecItemDelete`, `SecItemUpdate`; no `CCCrypt` or `SecKey` | OS keychain (carried over) |
| `FlutterMacOS.framework` | 0 matches for the crypto symbols searched | The engine's TLS is the carried-over TLS item |
| `desktop_multi_window.framework` | 0 matches | None |
| `objective_c.framework` | 0 matches | None |
| `Contents/MacOS/zip_broadcast` (main executable, includes the Swift plugins) | Imports no `CCCrypt`, `CCHmac`, `CC_SHA`, `SecKey`, `SecRandom` or CryptoKit symbols; links `LocalAuthentication` and `Speech` | None beyond the above |

## EXP-04: correction

Unit 11's audit table (`internal-alpha-distribution/evidence/group-f-ios-prep.md`, line 54) classes `obs_websocket` as "zip_broadcast dev tooling, not in the shipped binary". That is wrong: it is a runtime dependency (`packages/zip_broadcast/pubspec.yaml:39`, imported at `obs_connection_notifier.dart:8`). It is classified above (authentication hashing only). The Unit 11 file is left as written (history). The correction does not change the iOS answer, because Zip Captions does not ship `obs_websocket`.

## Result and proposal

Every item is exempt on the classification already ratified in Unit 11, and the new items (OBS hashing, the model hash code, the browser source, `sherpa_onnx`, `record`, `speech_to_text`, `local_auth_darwin`) add no cryptography of their own.

**Proposal: `ITSAppUsesNonExemptEncryption = false`**, with `ZB_EXPORT_KEY_STATE="false"` in `tool/macos_release_policy.sh`, committed together, after your determination.

**Flag for your determination (not a new finding).** WebRTC carries its own BoringSSL for DTLS-SRTP, that is, standard algorithms implemented in the app and not through the OS. Apple's question on this reads "standard encryption algorithms instead of, or in addition to, using or accessing the encryption within Apple's operating system". Unit 11 ratified this item as exempt (Unit 11 decision 2, 2026-12-03) and the exemption rests on the app using it only for authentication and standard protocols with no user-data encryption of its own. If you read Apple's question differently for the Mac build, say so and the key is not added. The proposal follows the Unit 11 decision.

Scope note, carried from Unit 11: if a later phase ships the ADR-006 AES-256-GCM transcript encryption, this answer must be re-audited before that build ships.

## Sources

- Apple, "Complying with Encryption Export Regulations" and App Store Connect Help, "Overview of export compliance" (as cited in `group-f-ios-prep.md`, lines 57 and 58).
- Local package sources in the pub cache and the plugin `darwin/` directories named above.
- Commands run: the case-insensitive grep over the two `lib/` trees; `nm`, `nm -u`, `strings -a`, `otool -L`, `file` on the bundle in DerivedData.
