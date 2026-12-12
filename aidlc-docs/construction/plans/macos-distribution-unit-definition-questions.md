# Unit Definition Questions: macOS Distribution (Zip Broadcast Alpha)

**Raised**: 2026-12-11. The roadmap order the owner set on 2026-10-31 puts the Zip Broadcast alpha on macOS after the Zip Captions alpha. Its two prerequisites were the desktop speech engine (G10, delivered by Unit 15, PR #82) and macOS distribution (this unit).
**Unit definition**: to be added to `aidlc-docs/inception/application-design/phase2-unit-of-work.md` once these questions are answered.
**How to answer**: put a letter after each `[Answer]:` tag. Where none fits, choose the last option (Other) and describe what you want. The recommended option comes first in each list and is marked.

These questions settle the unit's shape before its first Construction stage. Detailed questions (the exact entitlement set, the runbook steps, the release-log format) belong to the later stages and are not asked here.

---

## Facts this file relies on

Checked in the repository on 2026-12-11 (`develop` at `38a5670`):

- **Bundle ID** `com.zipcaptions.zipBroadcast`; version `0.1.0`; deployment target macOS 12.0; App Sandbox on. #77 (a bundled library needing macOS 13.4) was closed on 2026-12-09.
- **Signing**: no `DEVELOPMENT_TEAM` is set (the iOS app uses team `6RFWZWPM8H`), the hardened runtime is not enabled, and Release signs with the ad-hoc identity (`-`).
- **Release entitlements** are `app-sandbox`, `network.client` and `device.audio-input`. `DebugProfile.entitlements` also has `network.server` and `cs.allow-jit`, and the Profile configuration uses the DebugProfile file too.
- **Every macOS run so far was a debug build**, including the Unit 11 smoke (`evidence/macos-smoke-zb.md`) and the Unit 15 real-model runs. No release build of Zip Broadcast has been launched.
- **Info.plist** has the microphone text and the OAuth URL scheme `io.zipcaptions.broadcast`. It has no `ITSAppUsesNonExemptEncryption` and no `LSApplicationCategoryType`.
- **Backend defaults** still point at `localhost` (G8). Hosted staging is Unit 12.

### Finding: the release build probably cannot serve the browser source

`BrowserSourceServer` (`packages/zip_broadcast/lib/src/output/browser_source/browser_source_server.dart`) listens through `shelf_io`, which binds an `HttpServer`. A sandboxed app needs `com.apple.security.network.server` to accept connections. Only the debug and profile entitlements have it, so in a release build OBS would most likely be unable to load the browser source. Nobody has seen this yet because no release build has run. A second candidate of the same kind: `flutter_secure_storage` (the OBS password and the desktop auth session) may need a `keychain-access-groups` entitlement once the app is signed with a real team. Both are to be confirmed on a signed release build.

## Carried over from Unit 11 (not asked)

These are standing rules in `docs/RELEASING.md` and apply unchanged:

- No signed build is ever public. Testers are internal only.
- No secret goes into the repository, logs or build artifacts. The release guards fail by naming a key, never a value.
- Signing happens on the build Mac, not in CI. CI keeps building the macOS app unsigned.
- Build numbers follow the release-log rule in `docs/RELEASING.md`.

---

## Question 1
What number and position does this unit take?

The next free number is 16. One branch at a time applies. Units 9, 12 and 13 are not started.

A) **(Recommended)** Unit 16, next. Unit 9, Unit 12 and Unit 13 follow it. The Zip Broadcast alpha then ships before the hosted backend exists, so it covers captioning on the Mac only (see Question 5).
B) Unit 16, after Unit 12, so the first Mac build can also broadcast to viewers.
C) Unit 16, after the toolchain window (#54, AGP 9, #55), so the first Mac build uses the new Xcode.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 2
How do internal testers get the Mac build?

| | TestFlight for macOS | Developer ID, notarised DMG |
|---|---|---|
| Precedent | Matches the iOS and Android internal alpha | The roadmap's plan for public download |
| Apple setup | macOS platform on an App Store Connect record, an Apple Distribution certificate, a Mac App Store provisioning profile | A Developer ID Application certificate, a notarisation credential (App Store Connect API key or app-specific password) |
| App changes | Sandbox (already on), category and export-compliance keys | Hardened runtime, notarisation and stapling, a DMG |
| Updates for testers | TestFlight installs new builds | Testers download each new DMG |
| Who can install | Only invited testers | Anyone holding the file (so it must never leave the tester group) |

Your earlier wording for this unit was "Developer ID signing and notarization".

A) **(Recommended)** TestFlight for the alpha. Developer ID and notarisation move to a later unit, before any public download. This keeps the Unit 11 rule that no signed build is public, because TestFlight itself limits who can install.
B) Developer ID and notarisation now, with the DMG shared only with internal testers.
C) Both in this unit: TestFlight for testers, plus a notarised DMG proven on the build Mac but not distributed.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 3
Which bundle ID does the Mac app ship under?

Once a bundle ID is registered with Apple and an App Store Connect record uses it, it cannot be changed. Zip Captions ships as `app.zipcaptions.captions`; Zip Broadcast is `com.zipcaptions.zipBroadcast`. The OAuth URL scheme (`io.zipcaptions.broadcast`) is separate and does not change either way.

A) **(Recommended)** `app.zipcaptions.broadcast`, matching the Zip Captions pattern. The change is made in this unit, before the ID is registered. Saved settings from debug builds do not carry over, which affects only developers.
B) Keep `com.zipcaptions.zipBroadcast`.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 4
How does the unit handle the differences between debug and release builds?

A) **(Recommended)** The unit starts with a release-build audit: build and launch a signed release build on the build Mac and exercise every feature that touches the sandbox. That covers the browser source server, the OBS connection, the keychain (OBS password, auth session), the model download and its storage, saved transcripts (which land inside the sandbox container), the pop-out and external display windows, and the minimum macOS version of every bundled library. `network.server` is added to `Release.entitlements` for the browser source. Every other entitlement is added only after the audit shows it is needed, with the reason recorded.
B) Add `network.server` and `keychain-access-groups` now and test only the alpha gate.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 5
What does the alpha build do with the features that need a backend?

The release build's backend defaults point at `localhost` until Unit 12 provides hosted staging, so sign-in and broadcasting to viewers cannot work for a tester.

A) **(Recommended)** The alpha covers captioning on the Mac: live captions, the browser source and OBS, the overlay, the pop-out, the external display and saved transcripts. Sign-in and broadcasting stay visible but show "Not available in this alpha" in place of an error. Unit 12 removes that notice.
B) Hide sign-in and broadcasting in the alpha build.
C) Leave them as they are; testers are told they will fail.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 6
Which Macs does the alpha support?

Flutter's macOS release build is universal (Apple silicon and Intel). `sherpa_onnx` 2.0.3 ships a universal macOS library (Unit 15 spike). You decided on 2026-12-08 that Intel Macs get a banner when the engine has no Intel build.

A) **(Recommended)** A universal build. Apple silicon is verified on the build Mac. Intel is supported but not verified unless a tester has an Intel Mac. The banner rule stays for any future engine without an Intel build.
B) Apple silicon only for the alpha. Intel waits for a later build.
C) A universal build, and the gate requires a run on an Intel Mac.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 7
What is the alpha gate?

Unit 15 merged with these items not verified: a real USB microphone and unplugging an input; delay, memory and long sessions; the browser source, pop-out, external display, OBS and saved transcript with real speech.

A) **(Recommended)** An internal tester installs from the distribution channel (not a local build) and runs a captioning session with real speech that covers every item on the Unit 15 list: a USB microphone, unplugged and plugged back in during the session; a session of at least 60 minutes with delay and memory recorded at the start and end; the browser source in OBS, the pop-out and an external display; and the saved transcript. The gate is recorded in an evidence file, as Unit 11's were.
B) A short gate: install from the channel and complete one captioning session. The Unit 15 list goes to a later unit.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 8
How are export compliance and the store keys settled? (Applies if Question 2 includes TestFlight.)

Zip Broadcast adds WebRTC (DTLS-SRTP) and the signaling privacy code (Unit 3.1) to what Zip Captions has, so the Zip Captions classification does not carry over automatically.

A) **(Recommended)** Repeat Unit 11's audit and classification for Zip Broadcast, and set `ITSAppUsesNonExemptEncryption` to `false` only if every item is exempt; otherwise stop and ask. Set `LSApplicationCategoryType` to `public.app-category.productivity`.
B) Copy the Zip Captions answer (`false`) without a new audit.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 9
How do testers get updates?

A) **(Recommended)** No in-app updater in the alpha. New builds are made by hand on the build Mac and reach testers through the channel from Question 2. An updater (such as Sparkle) is decided with the public download.
B) Add an in-app update check now.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 10
Which icon and branding does the alpha use?

You decided on 2026-12-06 (#56) to reuse the v1 assets. #56 is its own branch and is not done.

A) **(Recommended)** Branding stays in #56. If #56 has merged when this unit builds its first upload, the alpha uses those assets; otherwise it uses the current icon files.
B) Do the macOS part of #56 in this unit, so the first Mac build already carries the v1 assets.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 11
Which Construction stages does the unit run?

This is a packaging unit: it has no business logic, apart from the small notice in Question 5. Unit 11, the closest precedent, ran NFR Requirements, Infrastructure Design and Code Generation.

A) **(Recommended)** Follow Unit 11: NFR Requirements (signing secrets, the entitlement set, export compliance), Infrastructure Design (Apple setup, the build Mac runbook, the release guards), then Code Generation (entitlements, Info.plist, project settings, the notice, guards and tests). Skip Functional Design and NFR Design; the Question 5 notice is specified in Code Generation Part 1.
B) Also run Functional Design for the Question 5 notice.
C) Other (please describe after [Answer]: tag below)

[Answer]: A
