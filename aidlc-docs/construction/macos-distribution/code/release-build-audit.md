# Release Build Audit, Unit 16 (REL-03, OBS-01, NET-01, NET-02)

Sections are added as each audit step is done. Every line is pass, fail or not verified, with the macOS version and build. No team ID, identity, token, password or transcript text appears here.

## NET-02: does `Supabase.initialize` send anything with no stored session?

**Decision (2026-12-14): no change to `main.dart`.** With no stored session the call makes no request, so the alpha build keeps `Supabase.initialize` as it is. Source facts (P-01), `supabase_flutter` 2.17.2 and `gotrue` 2.27.2 from `pubspec.lock`:

| Fact | Source |
|---|---|
| `initialize` builds the client and calls `SupabaseAuth.initialize`, then `recoverSession()` | `supabase_flutter-2.17.2/lib/src/supabase.dart:151-160` |
| With no persisted access token, `SupabaseAuth.initialize` skips `setInitialSession` and only calls `notifyAllSubscribers(AuthChangeEvent.initialSession)`, a local stream event | `supabase_auth.dart:97-125` |
| `recoverSession()` reads local storage and returns when there is no persisted session; it calls the network only through `auth.recoverSession(persisted)` | `supabase_auth.dart:143-155` |
| The auto-refresh tick returns at once when there is no current session or no refresh token | `gotrue-2.27.2/lib/src/gotrue_client.dart:1351-1362` |
| The realtime client is created but not connected at construction; `connect` is reached from channel subscription and from the app-lifecycle handler only when channels exist | `supabase.dart:284-295`; no `connect` call in `supabase_client.dart` |
| The deep-link observer reads the initial link and exchanges a session only when the link carries auth parameters | `supabase_auth.dart:258-300` and `_defaultIsAuthCallbackDeeplink` |
| `AuthNotifier.build` reads `currentUserId` and listens to `authStateChanges` synchronously, with no network round trip | `zip_core/lib/src/providers/auth_notifier.dart:15-29` |

**Evidence test**: `test/supabase_initialize_network_test.dart` runs `Supabase.initialize` as `main()` does (same URL and key constants, empty local storage) under a recording HTTP client, `HttpOverrides` and `IOOverrides.socketConnect`, waits for the lazy recovery and the first refresh tick, and asserts zero attempts. It passes. If it ever fails, the alpha build must stop initialising the backend client (D4).

**Limits of this evidence**: the test uses an empty local storage, so it does not read the keychain (a local call, not a network path), and the macOS app-links plugin is not present under the test binding. The signed-build run (step 16) is where a launch with no stored session is observed on the real app; the Console check (step 17) looks for any outbound attempt.

## NET-01: the notice path

Covered by `test/screens/alpha_notice_test.dart` (4 tests Red, then Green with the implementation): sign-in and Go live stay visible and inert, show the one notice, call no service, and a recording HTTP and socket double sees zero connections while both screens open and every control is tapped. The sign-in and broadcast screens treat a stored session as signed out while no backend is available.

(REL-03 and OBS-01 lines follow after the owner's signed-build run, steps 14 to 18.)

## F7 observation: Release-only automatic signing from the command line (step 14, first attempt, 2026-12-14)

- `flutter build macos --build-name 0.1.0 --build-number 1` **failed** with Xcode's message: "Runner has conflicting provisioning settings. Runner is automatically signed, but code signing identity [a named Apple Development certificate] has been manually specified. Set the code signing identity value to "Apple Development" in the build settings editor, or switch to manual signing."
- **Cause**: the Release `CODE_SIGN_IDENTITY` held a named certificate (chosen from Xcode's menu), which conflicts with `CODE_SIGN_STYLE = Automatic`.
- **Fix**: the value must be the generic `Apple Development`. This also keeps a personal certificate name out of the committed project file. GUARD-01 S4 (set, not empty, not `-`) accepts it. The earlier statement in the session that a named identity was fine was wrong; Amendment 2's point (the exported copy carries an Apple Distribution signature, whatever the archive used) is unaffected.

## Step 14 retry and step 15: the owner's Release build, read with values masked (2026-12-14)

Build: `flutter build macos --build-name 0.1.0 --build-number 1`, Release, Release-only automatic signing with `CODE_SIGN_IDENTITY = "Apple Development"`. **It succeeded** (F7: Release-only automatic signing works from the command line once the identity is the generic one). Read with `codesign -dvv` (Authority, TeamIdentifier and Identifier masked in the same pipeline), `codesign -d --entitlements - --xml` (key names only; non-boolean values masked) and `plutil`.

| Item | Observed |
|---|---|
| Signature kind (first Authority) | Apple Development. Expected for a command-line Release build; the exported copy is the one that must be Apple Distribution (GUARD-02 A1, trial export) |
| Embedded provisioning profile | absent (Contents/embedded.provisionprofile). Expected for this build; GUARD-02 A5 requires it on the export |
| Entitlement keys present | `app-sandbox`, `network.client`, `network.server`, `device.audio-input` (all true, the four ENT-01 keys) **and `com.apple.security.get-task-allow` (true)** |
| `Info.plist` | `LSMinimumSystemVersion` 13.0; `LSApplicationCategoryType` productivity; `CFBundleShortVersionString` 0.1.0; `CFBundleVersion` 1; `CFBundleIdentifier` `app.zipcaptions.broadcast` |

**`get-task-allow` is not in `Release.entitlements`** (S7 and S8 pass on the source). Xcode adds it to a development-signed build so a debugger can attach. It must be absent from the exported, distribution-signed app (ENT-02, GUARD-02 A3). That is **observed, not yet verified**: the trial export (step 32) shows whether the export drops it. If the export keeps it, Code Generation stops for a decision.

## Step 16 (in progress): the owner's launch of the Release build, 2026-12-14

Build: development-signed command-line Release build (see above), macOS version of the build Mac. Observed by the owner through the app's own screens, and by the AI as file names and sizes only inside the app's sandbox container (no file contents read).

| Line | Result | Notes |
|---|---|---|
| Launch | pass | Starts to the Home screen |
| Alpha notice | pass | Account and Go live both show "Not available in this alpha" |
| Model download and its storage (REL-03) | pass | The owner accepted the download offer. The container holds `Library/Application Support/app.zipcaptions.broadcast/speech_models/nemotron-3_5-streaming-560ms-int8/` (669 MB) with `manifest.json`, so download, verification, extraction and the final write all worked in the sandbox with the entitlements above. No file-access entitlement was needed (R11 confirmed for this path) |
| Saved transcripts storage (REL-03) | pass (storage only) | `Documents/transcripts.db` with `-shm` and `-wal` files exists in the container and the WAL is non-empty (sizes only), so the database is created and written inside the sandbox. No file-access entitlement was needed |
| Saved transcript opens in the app (GATE-05) | **fail: delivery gap against S-05** | Story S-05 (`inception/user-stories/stories.md`, lines 196-215) lists `zip_broadcast` and requires a session history screen: transcripts listed with date, duration and word count, search, and TXT/SRT/VTT export. Only `zip_captions` has one (`history_screen.dart`). Zip Broadcast's `/history` has been a placeholder (`_HistoryPlaceholder`, `routing/zb_router.dart`) since PR #15 (Unit 6), although its recording screen navigates there after a session with transcripts on. The Unit 14 plan noted the placeholder. The owner saw no entry. Storage itself works (database and WAL created and written in the sandbox). **Decision (owner, 2026-12-14): a future unit, filed as issue #87. The Zip Broadcast macOS alpha is blocked until #87 is resolved.** |
| Browser source in the signed sandboxed build (REL-03, BSRC) | pass | Owner switched it on; I probed from outside with curl. Listening on loopback only (`127.0.0.1`, one socket), so the `network.server` entitlement works in the sandbox. `GET /` with the right Host: 200 with the CSP (per-response nonce), `X-Frame-Options: DENY`, `Referrer-Policy`, `Cache-Control: no-store`, `nosniff`. Host `localhost:<port>`: 200. Host `evil.example:<port>` and a wrong port: 403. `/captions` from the loopback connection opens the event stream with no token (by design, loopback is exempt; the token guards non-loopback requests, which cannot reach a loopback-only socket). Observation, not a failure: the event-stream response carries `X-Frame-Options: SAMEORIGIN` and `no-cache`, not the page's stricter set. Safari rendering and live captions are not yet checked |
| OBS password kept after quit and relaunch (keychain, ENT-04) | **fail** | Owner (2026-12-14): after quitting and relaunching the signed build, the OBS password was not saved and the connection test failed (the first test, before the quit, passed). The log held no error line. Likely cause: `flutter_secure_storage` 9.x macOS uses the data-protection keychain by default, which needs `keychain-access-groups`. **ENT-04 remedy applied (decided in advance in the NFR):** `keychain-access-groups` = [`$(AppIdentifierPrefix)app.zipcaptions.broadcast`] added to `Release.entitlements`, nothing else; the guards, policy file and 83 tests updated first (12 Red). **ENT-03 evidence row**: need = the OBS password and the sign-in session must persist; observed failure = the signed build above; smallest entitlement = the app's own group. The keychain check must be re-run on a rebuilt signed build |
| OBS password kept after relaunch, re-run after the ENT-04 remedy (REL-03, keychain) | **pass** | Rebuilt with the keychain group: first the command-line build failed (no profile: `flutter build` cannot create one), then `xcodebuild -allowProvisioningUpdates` made the profile, the app would not launch ("No matching profile found": this Mac was not registered), then `-allowProvisioningDeviceRegistration` with the "My Mac" destination registered it. The signed app's entitlements: the four ENT-01 keys, `keychain-access-groups` with one entry (the app's own), the two profile keys, and the dev-signing `get-task-allow`; profile embedded. After quit and relaunch the owner saw the OBS password saved and the connection test passing. The ENT-04 remedy is confirmed necessary and sufficient for the keychain |
| OBS connection test (real OBS 33.0.3, WebSocket server with a password) | pass | Owner: the connection test passed in the signed sandboxed build, before and after the remedy |
| Console check, OBS password (OBS-01, step 17) | pass (password) | Owner ran `log show --last 30m` for `zip_broadcast` after the OBS session and searched for the real password: count 0. The test-sentence search needs a captioning session and is not yet done |
| Pop-out window (REL-03) | pass | Owner (2026-12-14), signed sandboxed build: the pop-out opens from its screen control and returns to the main window |
| External display (REL-03) | pass | Owner (2026-12-14), signed sandboxed build: the captions window appears on the external display and can be switched back to the main screen |
| Download offer wording | **finding, fixed 2026-12-14 (owner: "Yes, fix the Mac wording now"; the Zip Broadcast strings now say "A wired or Wi-Fi connection is recommended." and "This is a large download. If your connection is metered, for example a phone hotspot, data charges may apply."; not yet seen on screen)** | "This app cannot tell whether you are on Wi-Fi or mobile data. Mobile data charges may apply." and "Wi-Fi is recommended." are shown on the Mac. They are phone wording from the shared offer (`zb_model_copy.dart`, `modelOfferWifiAdvice`, `modelOfferConnectionWarning`) |

## Step 32: trial export, no upload (owner, 2026-12-15)

Build 0.1.0 (1), SHA of the working tree: uncommitted (the runbook's "git status clean" check was skipped because the unit is uncommitted). Nothing was sent to Apple.

| Line | Result | Notes |
|---|---|---|
| `flutter clean && flutter build macos --build-name 0.1.0 --build-number 1` (F7) | pass | The command-line build now succeeds with Release-only automatic signing, because the profile that `xcodebuild -allowProvisioningUpdates` made earlier is cached. Before that profile existed it failed with "No profiles for ... were found" |
| Product > Archive (Any Mac) | pass | The Organizer lists 0.1.0 (1). One Xcode Cloud prompt appeared and was dismissed with "Remind me later" |
| Distribute App > Custom > App Store Connect > Export | pass | Options as run: internal testing only ON, upload symbols ON (not specified by the runbook; in an Export it only bundles symbols), manage version and build number OFF, automatic signing |
| Export shape (F15) | recorded | A **`.pkg` installer**, not a bare `.app`: `zip_broadcast.pkg` (about 98 MB), `DistributionSummary.plist`, `ExportOptions.plist`, `Packaging.log`. `pkgutil --expand-full` is needed to reach the app: it expands to `app.zipcaptions.broadcast.pkg/Payload/zip_broadcast.app`, plus `Distribution`, `ExtraSignatures` (WebRTC and sherpa-onnx xcframework signatures) and `Symbolication`. The package is signed by a 3rd Party Mac Developer Installer certificate (name masked). The three `.plist`, `.log` and `.pkg` names are covered by the `.gitignore` patterns added in step 23 |
| Export location | deviation | Xcode wrote `Runner 2026-12-15 18-31-22/` at the repository root, not `packages/zip_broadcast/build/macos-export/1/`. It is ignored by git (all four files match the patterns) and was left in place. The runbook should say to choose the folder in the save dialog, or the owner moves it |
| `project.pbxproj` lines (F6) | pass | The diff holds only the Unit 16 edits (bundle IDs, deployment target 13.0, Release identity and team). Archive and Export wrote nothing new |
| GUARD-02 on the exported app (expanded by me into the scratchpad, profile never opened) | **pass** | `GUARD-02 passed (9 checks)`: Apple Distribution signature, the exact entitlement set, profile file present, Info.plist values, every Mach-O universal with a minimum macOS at or below 13.0 |
| Distribution entitlement key set (ENT-02, ENT-03 evidence) | **verified** | Keys: `app-sandbox`, `network.client`, `network.server`, `device.audio-input` (all true), `keychain-access-groups` (one entry), `com.apple.application-identifier`, `com.apple.developer.team-identifier`. **`get-task-allow` is absent**, so the development-signing key does not reach the export (the open item from step 15 is closed) |
| Info.plist of the export | pass | `LSMinimumSystemVersion` 13.0, `CFBundleShortVersionString` 0.1.0, `CFBundleVersion` 1, `ITSAppUsesNonExemptEncryption` false |
