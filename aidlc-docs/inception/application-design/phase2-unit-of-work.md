# Unit of Work — Phase 2: Broadcasting & Transport

## Overview

Phase 2 is decomposed into 3 research spikes and 9 construction units. All work happens in the existing monorepo packages (zip_core, zip_captions, zip_broadcast, zip_supabase) and the local dev stack. No new packages are created.

**Decisions from the unit plan:**
- Q1:A — both UI units run all design stages
- Q2:A — each unit waits only for the spikes that inform it
- Q3:A — one PR per unit; each spike gets its own docs-only PR
- Q4:A — Unit 5 stays whole
- Q5:A — spike code is thrown away, and units are built test-first

**Working model:** one branch at a time in the main checkout (project preference, no worktrees). Each PR targets `develop`. The PR for a unit is opened before the next unit starts (AGENTS.md).

**Security review gates:** SR-01, SR-02 and SR-03 each produce an approach document during their unit's design stage (Functional or Infrastructure Design). **That unit's Code Generation cannot start until you record approval** (AGENTS.md "Security-Critical Code — Pre-Approval Required").

**Model:** per CLAUDE.md, Construction stages run on Sonnet.

---

## Research Spikes (early Construction units)

Spike reports go in `aidlc-docs/construction/spikes/`. Spike code lives in `spikes/phase2/` at the repo root, is referenced from the report, and is never merged into any package (Q5:A).

### Spike 2.1: Broadcaster Fan-Out and Signaling Load

**Scope**: (1) Broadcaster fan-out: CPU, memory and caption latency with N concurrent WebRTC data channels from one broadcaster process, stepped up to 200. Cover macOS, at least one of Windows or Linux, and a web broadcaster. (2) Self-hosted Supabase Realtime signaling and presence load with 200 viewers joining a session.

**Deliverables**:
- Measurements per platform for N = 25, 50, 100, 150, 200
- The recommended `BroadcastLimits.maxViewers` default, plus values for `presenceTimeout` and `reconnectWindow` and the NFR-1.3 timings (join-to-first-caption, reconnection)
- `flutter_webrtc` data-channel maturity assessment on Windows or Linux desktop, with a platform tiering recommendation (NFR-8.3)
- Report: `aidlc-docs/construction/spikes/spike-2.1-report.md`

**Exit Criteria**: A cap is recommended with evidence, the TBD values are filled in, and the desktop `flutter_webrtc` risk is resolved or escalated.

**Sequencing**: Can start immediately. Must complete before Unit 3 and Unit 5.

---

### Spike 2.2: OBS Closed-Caption API Confirmation

**Scope**: Confirm that `ObsWebSocketTarget` uses the correct OBS WebSocket v5 closed-caption request on current OBS versions, and document the protocol interaction.

**Deliverables**:
- Confirmation, or a gap description with a scoped follow-up proposal
- Report: `aidlc-docs/construction/spikes/spike-2.2-report.md`

**Exit Criteria**: Exit criterion 7 is either satisfied or a follow-up is recorded.

**Sequencing**: Independent; blocks no unit. Can run at any point before Unit 9.

---

### Spike 2.3: Coturn Alongside Supabase

**Scope**: Coturn deployed next to the Supabase stack: resource usage, configuration (payload-free logging, private-range relay denial), the ephemeral TURN credential mechanism (for example the TURN REST shared-secret scheme and where credentials are issued), TURN relay through symmetric NAT, and TURN load at the target scale.

**Deliverables**:
- A recommended Coturn configuration and credential-issuing mechanism (input to SR-03 and Unit 4 Infrastructure Design)
- NAT simulation method that is reusable in Unit 9
- Report: `aidlc-docs/construction/spikes/spike-2.3-report.md`

**Exit Criteria**: TURN relay is shown working through a symmetric NAT simulation, the credential mechanism is recommended, and the log configuration has been checked for payload-free output.

**Sequencing**: Can start immediately. Must complete before Unit 4.

---

## Construction Units

### Unit 1: UI Prototypes

**Package**: aidlc-docs (HTML/CSS) at `aidlc-docs/construction/phase2-unit1-prototypes/prototypes/`
**Stories**: Proto-10 to Proto-15
**Stages**: Code Generation only, then a Human Review Gate (Phase 1 precedent)

**Deliverables**: Six standalone HTML/CSS prototypes in light and dark themes with responsive layouts:
- Proto-10 sign-in
- Proto-11 broadcast setup, with the auto-start captioning option
- Proto-12 live dashboard, with the captions-inactive banner
- Proto-13 external display controls
- Proto-14 join screen
- Proto-15 viewer states (8 states)

**Gate note**: Prototypes can be approved one at a time, so an approved Proto-10 unblocks Unit 2 and an approved Proto-13 unblocks Unit 8 without waiting for the rest.

**Dependencies**: None. Can start immediately.

---

### Unit 2: Broadcaster Auth

**Packages**: zip_core, zip_broadcast (plus `supabase_flutter` initialization in both apps' `main.dart`)
**Stories**: S-15, gated by SR-01
**Stages**: Functional Design (produces the SR-01 OAuth approach document; **approval gate**), NFR Requirements, NFR Design, Code Generation

**Components**: `supabaseClientProvider`, `AuthService`, `SupabaseAuthService`, `AuthProviderConfig`, `AuthState`, `AuthNotifier`; the Zip Broadcast sign-in view; the `main.dart` Supabase initialization in both apps.

**Notes**: The first Construction stage that loads the Security Baseline and PBT rule files (session protocol). The local Supabase stack needs the chosen OAuth provider(s) configured for development.

**Dependencies**: Proto-10 approved. No spike.

---

### Unit 3: Broadcast Identity + Signaling

**Packages**: zip_supabase, zip_core
**Stories**: S-11, S-13, gated by SR-02
**Stages**: Functional Design (produces the SR-02 policy document: registry RLS, resolution path and enumeration controls, Realtime channel authorization; **approval gate**), NFR Requirements, NFR Design, Infrastructure Design (migration, resolution endpoint, Realtime authorization configuration), Code Generation

**Components**: registry migration and RLS; resolution path; Realtime authorization; `BroadcastId`, `BroadcastLink`, `BroadcastIdentityRepository` + Supabase implementation, `BroadcastResolver` + implementation, `BroadcastResolution`; `SignalingService`, `StatusChannel`, `SessionSignalingChannel` + Supabase implementation, `SignalingMessage`, `SignalingCodec`, `PresenceSnapshot`; `BroadcastLimits` (values from Spike 2.1).

**Dependencies**: Unit 2 (authenticated user identity for RLS), Spike 2.1 (presence timeout).

---

### Unit 3.1: Signaling Channel Privacy

**Inserted into the roadmap 2026-10-05**, after Units 3 and 4 shipped. Corrects a real
privacy gap discovered while scoping Unit 5: Unit 3's `signaling:{session_id}` channel
puts the broadcaster and every viewer on one shared Realtime topic. Confirmed by reading
the shipped code (not assumed): every participant's own official `SessionSignalingChannel
.presence` returns the full presence list of everyone on the channel, and `onBroadcast`
forwards every `SignalingMessage` — including another viewer's `SdpOffer`/`IceCandidate`,
which carries real network-address metadata — to every subscriber, with no recipient
filtering. A viewer can see exactly how many other viewers are connected, when they
join/leave, and real connection metadata belonging to connections that aren't theirs.
This does **not** modify or reopen Unit 3's merged PR/artifacts — it ships as new code
in a new unit, the same precedent as `20261001000001_fix_jwt_secret_mismatch.sql`
(a corrective migration, never an edit to the original).

**Packages**: zip_supabase (migration), zip_core (signaling)
**Stories**: S-13.1, gated by SR-04
**Stages**: Functional Design (produces the SR-04 policy document: the per-viewer
channel/topic scheme and its authorization basis; **approval gate**), NFR Requirements,
NFR Design, Code Generation

**Design direction** (confirmed against Supabase's own documentation and an established
industry precedent — AWS Kinesis Video Streams WebRTC's "master/viewer" signaling model,
where "a viewer cannot discover or interact with other viewers" by construction, not by
convention): split the single shared channel into (1) a broadcaster-only "lobby" topic
that viewers may only publish a `JoinRequest` to, never subscribe/read, and (2) a private
per-viewer topic (`signaling:{session_id}:{peerId}`) that only that one viewer and the
broadcaster ever subscribe to. Privacy comes from the per-peer topic name's own
unguessability (a random value, known only to the broadcaster and that one viewer once
exchanged) — not from a persisted session-owner table, keeping this compatible with
FR-2.6's "no session records" constraint the same way Unit 3's own RLS already does.

**Components**: new migration adjusting the Realtime RLS topic-pattern match for the
`signaling:{session_id}:lobby` and `signaling:{session_id}:{peerId}` patterns;
`SignalingService`/`SessionSignalingChannel` redesign in `zip_core` (the per-viewer
channel lifecycle, and the lobby-channel `JoinRequest` hand-off); `SignalingMessage`'s
existing shape is unaffected (same sealed type, same wire codec) — only which channel
topic carries which message type changes.

**Dependencies**: Unit 3 (extends, does not reopen).

**Blocks**: Unit 5, which was paused mid-Functional-Design when this gap was found —
its `BroadcastTransportContext`/`ViewerTransportContext` and join-handshake design
assumed the old single-channel topology and need to be revisited once this unit's
Functional Design fixes the real channel/topic shape.

---

### Unit 4: Coturn Infrastructure

**Packages**: local dev stack (Supabase Docker Compose area in zip_supabase), zip_core (client configuration)
**Stories**: S-12, gated by SR-03
**Stages**: NFR Requirements, NFR Design, Infrastructure Design (produces the SR-03 log configuration document; **approval gate**), Code Generation. Functional Design is skipped because the unit has no business logic.

**Components**: Coturn service (STUN and TURN), TURN credential issuer (per Spike 2.3), `TurnCredentialService` + implementation, `IceServerProvider` + implementation; metrics and alert thresholds; private-range relay denial.

**Dependencies**: Spike 2.3.

---

### Unit 5: WebRTC Transport + Remote Output + Capacity

**Package**: zip_core (adds `flutter_webrtc`)
**Stories**: S-14, S-16, S-18
**Stages**: Functional Design, NFR Requirements, NFR Design, Code Generation

**Components**: `BroadcastTransport`, `ViewerTransport`, `WebRtcBroadcastTransport`, `WebRtcViewerTransport`, `PeerConnectionFactory`, `TransportSelector`, `ConnectionType`, `ConnectionStatus`, `ViewerConnectionInfo`; `CaptionWireMessage`, `CaptionActivity`, `CaptionWireCodec`; `RemoteBroadcastTarget`, `RemoteCaptionReceiver`; `ViewerAdmission`.

**Notes**: Both protocol sides are tested together against fakes (signaling, peer connection). This is where PBT covers the wire format round-trip, in-order delivery after join, the cap invariant and the peer connection state machine. Two-device and TURN verification against the real stack happens in Unit 9.

**Dependencies**: Unit 3 (signaling), Unit 4 (ICE servers), Spike 2.1 (cap, fan-out findings).

---

### Unit 6: Zip Broadcast Broadcast UI

**Packages**: zip_core (session orchestration), zip_broadcast (screens)
**Stories**: S-17
**Stages**: Functional Design, NFR Requirements, NFR Design, Code Generation (Q1:A)

**Components**: `BroadcastSettings` + notifier, `BroadcastSessionNotifier`, `BroadcastSessionState`, `LiveBroadcast`; `BroadcastSetupScreen`, `LiveBroadcastDashboard` (captions-inactive banner); `ZbAppShell` wiring.

**Dependencies**: Unit 5, Proto-11 and Proto-12 approved.

---

### Unit 7: Zip Captions Viewer

**Packages**: zip_core (viewer orchestration), zip_captions (screens, routes)
**Stories**: S-19
**Stages**: Functional Design, NFR Requirements, NFR Design, Code Generation (Q1:A)

**Components**: `ViewerSessionNotifier`, `ViewerSessionState`, `ReconnectPolicy`; `JoinBroadcastScreen`, `BroadcastViewerScreen`; the `/join` and `/b/:broadcastId` routes; path URL strategy and security headers for the web route.

**Dependencies**: Unit 5, Proto-14 and Proto-15 approved. Order relative to Unit 6 is flexible.

---

### Unit 8: External Display

**Package**: zip_broadcast (adds `screen_retriever`; `window_manager` removed per the PR #37 review, 2026-10-19)
**Stories**: S-20
**Stages**: Functional Design, NFR Requirements, NFR Design, Infrastructure Design (secondary-window entry point, desktop platform window configuration; Phase 1 overlay precedent), Code Generation. (Amended 2026-10-19 per the PR #37 review comment: NFR Requirements and NFR Design are run, not skipped; the pop-out is split into its own unit after this one and blocks the v2.0 RC.) The SECURITY-10 dependency justification for `screen_retriever` is recorded in Functional Design.

**Components**: `DisplayEnumerator`, `ScreenRetrieverDisplayEnumerator`, `DisplayInfo`; `CaptionOverlayTarget` completion; `OverlayWindowEntry`, `OverlayWindowApp`; `OutputTargetSettings` display field; `ExternalDisplayControls`.

**Dependencies**: Proto-13 approved. Independent of the broadcast chain and all spikes.

---

### Unit 8.1: Pop-out Live Captions (PiP)

**Inserted into the roadmap 2026-10-20**, per the PR #37 review decision D-1 (2026-10-19). Unit 8 was scoped to external-display output only; the pop-out was designed inside it against `pip-ux-parity.md` §8 and is split out here as its own unit so that neither feature ships half-built. It **blocks the v2.0 RC**: `docs/03-roadmap.md` §Phase 6 Definition of Done lists Picture-in-Picture UX parity as a release gate.

**Package**: zip_core (window machinery, promoted from Unit 8), zip_broadcast, zip_captions (toggle wiring in both; both add `desktop_multi_window` + `window_manager`). **Amended 2026-10-20** to span both apps (option A) — see `pip-ux-parity.md` §8 and §8.7.
**Stories**: S-21
**Stages**: Functional Design, NFR Requirements, NFR Design, Code Generation. Infrastructure Design covers the `zip_core` platform fence and the per-app runner registration, which differ from Unit 8's single-app case.

**Scope**: The user can pop the live captions out into a small window that floats above all other application windows, and bring them back — **in both Zip Broadcast and Zip Captions**. §8 applies to both apps; nothing in the contract is broadcaster-specific. The window machinery Unit 8 built in `zip_broadcast` (controller and state machine, versioned codec, sub-engine entry contract, ready handshake) is **promoted to `zip_core`** so both apps consume one implementation, then each app adds its own toggle wiring and sub-engine entry. `pip-ux-parity.md` §8 is the binding user-visible contract; its 18 acceptance criteria are checked **once per app**, and items 8-10 (translation-dependent) are recorded as deferred to Phase 8 rather than claimed.

**Components** (proposed; confirmed or amended in Functional Design): in `zip_core` — the promoted `OverlayWindowController` + `OverlayWindowMode` hierarchy, the launch/snapshot codec, the sub-engine entry contract, and a `window_manager` registration helper behind the established `_io`/`_stub` fence (so `zip_core` stays platform-agnostic per tech-spec §4); `PopOutWindowMode` as a sibling of the external-display mode; `CaptionOverlaySnapshot` content-setting field. In each app — `PopOutControls` (the chrome toggle, UX-PIP-01), the in-surface toggle (UX-PIP-02), pop-out ARB keys, and the app's own sub-engine entry point.

**Dependencies**: Unit 8 complete (it supplies the machinery this unit promotes). Independent of the broadcast chain and all spikes.

**Platform scope**: **desktop only for Phase 2** (decided 2026-10-20). Web Document Picture-in-Picture is explicitly deferred to Phase 5 alongside the rest of the web scaffold, which Unit 7 also deferred; the `document-pip` documentation is indexed for that later work. S-20's web exclusion carries over unchanged.

**Known constraints carried in from verification** (2026-10-20): `desktop_multi_window` 0.2.1 exposes no always-on-top, window-level or topmost API on any of its three backends — the capability must come from `window_manager`. On macOS that is `NSFloatingWindowLevel`, which floats above normal windows but not above another application's full-screen window; floating above a foreign full-screen window needs an `NSPanel`-derived window class, which is recorded as a known limitation and a Unit 9 manual check rather than silently claimed. The always-on-top assertion itself is platform-level and belongs to Unit 9 (pip-ux-parity §8.8 item 15).

**Plugin registration — decided 2026-10-20**: `window_manager` is registered in the **`desktop_multi_window` window-created callback** on each desktop runner, not by adding it to the sub-engine's `plugins` list. Unit 8's ID-1 deliberately passed an empty plugin list to the sub-engine (its locked set needed none); the window-created callback already gives each runner the created window's `FlutterViewController` (macOS) / `FlView` (Linux, via `desktop_multi_window_plugin_set_window_created_callback`) / the created window (Windows, via `DesktopMultiWindowSetWindowCreatedCallback`), so it can run `RegisterGeneratedPlugins(registry:)`-equivalent registration against that engine before the window is shown. This keeps ID-1's empty-list invariant intact and keeps all three runner callbacks as the single place where sub-engine window configuration lives. Unit 8 installed these callbacks in Zip Broadcast's runners only; **this unit adds the equivalent to Zip Captions' three desktop runners**, which have no windowing today. The always-on-top call itself still runs from Dart in the sub-engine (see above), because `setAlwaysOnTop` needs the plugin's channel; the runner callback is what makes that channel exist.

**Blocks**: the v2.0 RC, and Unit 9 (which verifies the always-on-top behaviour on real desktops, in both apps).

---

### Unit 9: Integration Milestones

**Packages**: all
**Stories**: M-S2.2, M-S2.3, M-S3.6, M-REG-01
**Stages**: Build and Test, then Documentation Refinement

**Scope**: Two-device P2P on the same network; TURN under restricted-NAT simulation (the Spike 2.3 method); capacity refusal at the cap; reconnection after a network change; signed-out regression; checking the exit criteria (Spike 2.2 result for criterion 7). Also the platform-level checks the units could not assert in tests: Unit 8's five manual checks (hot-plug with the output on, borderless on each platform, the shipped font on a real display, an opaque surface, a theme change reaching the window) plus the Windows/Linux runner callback compile, and Unit 8.1's always-on-top behaviour (pip-ux-parity §8.8 item 15) including the foreign-full-screen limitation. Documentation Refinement applies the documentation updates listed in `phase2-requirements.md`, the S3.6 persona scenario, and AGENTS.md's out-of-date "Current Scope" and worktree guidance (with per-change approval).

**Dependencies**: Units 1-8.1 and all spikes.

**Exit criteria carried in from Unit 8.1 (deferred 2026-10-23 by James Petersen, so PR #41 could be approved)**: Unit 8.1's two OS-close runtime checks could not be run during its review rounds, because both need synthetic input through System Events and Accessibility was never granted to the verifying host. They move here as Unit 9 exit criteria. Unit 9 does not close until both pass on macOS in a debug build, with Accessibility granted to the host that drives them, and are recorded with evidence. If a check is run on Windows or Linux too, record that platform; if not, say so.

| Id | App | Check | Passes when |
|---|---|---|---|
| A7 | Zip Captions (repeat in Zip Broadcast, per Unit 8.1's B1) | Pop the captions out, then close the pop-out window from the OS (title-bar close button, or Cmd-W with the pop-out focused) | The main window's return panel goes away and the captions come back in the same frame; the chrome and in-surface controls read "Picture in Picture" again; the controller is `Off`; no window is left behind in `CGWindowListCopyWindowInfo` |
| B4 | Zip Broadcast | Turn the external display on, then close its window from the OS | The output switches off at once through `subWindowClosed`, not at the next failed window call (the `'-1'` fallback); the output setting and status pill read off; no window is left behind |

The evidence trail is the PR #41 thread (runtime comments of 2026-10-23 and 2026-10-24) and `aidlc-docs/construction/pop-out/code/summary.md`, section "Review round 7 fixes".

---

## Mobile Alpha Units (appended 2026-10-24)

**Appended to the Phase 2 cycle 2026-10-24**, after Unit 8.1 merged (PR #41, `cd0451f`). James Petersen approved the plan on 2026-10-22. It is recorded only now so that it never shared a checkout with the Unit 8.1 branch. It follows the Unit 3.1 and Unit 8.1 precedent: new units are appended, and no completed phase or unit is reopened. James Petersen assigned the unit numbers on 2026-10-24. The approved plan called these units A to D: **A = Unit 10, B = Unit 11, C = Unit 12, D = Unit 13**. The parked on-device multilingual STT unit stays unnumbered. Under its own OQ-1 (`aidlc-docs/construction/on-device-multilingual-stt/execution-plan.md`), it takes the next free number when it is approved.

**Why these units exist.** The roadmap had no alpha milestone, and phones first appear at the Phase 6 store submission. The AI-DLC records and the platform configuration show that some mobile requirements in completed work were never verified on a device, and others were never assigned to a unit. The gap table below records where each one came from. The original units stay as written.

**Decisions (2026-10-22):**
- **Two-stage internal alpha.** Alpha 1 is local captioning on iPhone and Android (Units 10 and 11). Alpha 2 adds the broadcast viewer once Unit 9 and a staging backend exist (Units 12 and 13).
- **Placement:** appended to the Phase 2 cycle.
- **Order:** Unit 10 runs first after Unit 8.1 merges.
- **Testers:** a small internal group, through TestFlight internal testing and Play Internal Testing.

**Relation to Unit 9 (decided 2026-10-24).** Unit 9 is unchanged and still closes the original Phase 2 scope: Units 1 to 8.1 and the spikes. Units 10 and 11 do not depend on Unit 9 and may run before it. Units 12 and 13 run **after** Unit 9, as post-close Phase 2 units. Each carries its own verification, and Unit 13's Build and Test is the Alpha 2 exit gate. Unit 9's Build and Test does not wait for them.

### Gaps found (origin recorded; the original units are not reopened)

| # | Gap | Where it was missed | Evidence | Closed by |
|---|---|---|---|---|
| G1 | The mobile captioning exit criterion was never verified on a device | Phase 1 exit criterion 1 | `construction/build-and-test/build-and-test-summary.md`: integration and E2E "pending manual", macOS artifacts only. `audit.md` has no iPhone, simulator or Android-device run | Unit 10 |
| G2 | iOS microphone permission is likely always denied | Phase 1 Unit 2 (FR-6.3) | `packages/zip_captions/ios/Podfile` `post_install` sets no `PERMISSION_MICROPHONE=1` macro, and `zip_core`'s `stt_session_manager.dart` (`_checkPermission`) gates on `permission_handler` | Unit 10 |
| G3 | Android declares no `RECORD_AUDIO` and no `RecognitionService` `<queries>` entry | Phase 1 Unit 2 (FR-6.1, FR-6.3) | `android/app/src/main/AndroidManifest.xml` declares no permission; its only `<queries>` intent is `PROCESS_TEXT` | Unit 10 |
| G4 | The Android release build has no `INTERNET` permission | Phase 2 Unit 7 (NFR-8.2) | Only the `debug` and `profile` manifests declare it | Unit 13 |
| G5 | Release identity and signing are unset | No unit before Phase 6 | The release build signs with the debug keystore; `android:label` is `zip_captions`; there is no iOS `DEVELOPMENT_TEAM`; the bundle IDs (`com.zipcaptions.zip_captions`, `com.zipcaptions.zipCaptions`) are not reconciled with the v1 store listings | Unit 10 (identity), Unit 11 (signing) |
| G10 | No real speech recogniser is registered in either app. Captioning "works" on a phone only because the debug build registers a fake engine | Phase 1 Unit 2 delivered `PlatformSttEngine`, `SherpaOnnxSttEngine` and the registry, but no plan document found assigns the app-level registration. Found 2026-10-24 while reproducing G3 | `zip_captions/lib/src/bootstrap.dart:83-85` registers only `FakeSttEngine`, under `kDebugMode`, so a release build registers no engine. `zip_broadcast`'s `sttEngineFactory` returns the fake in debug and throws `UnimplementedError` otherwise. Neither real engine is instantiated outside its own file. Observed on `Pixel_9_Pro_API_36` (debug, `RECORD_AUDIO` not granted): tapping Start Captioning opens `/recording` with no prompt, and `console_logs` shows `Engine fake initialized` and `Engine fake listening`. Detail: `construction/mobile-platform-readiness/evidence/g2-g3-g10-observations.md` | Unit 10 (zip_captions); zip_broadcast is recorded only |
| G6 | No unit verifies the mobile viewer | NFR-8.2 vs Unit 9's scope | Unit 9's device checks do not name a phone | Unit 13 |
| G7 | No automated mobile E2E | The Phase 1 Build and Test summary deferred it "to Phase 2" | No Phase 2 unit carries it | Unit 13 |
| G8 | No hosted non-production backend | The roadmap has only Phase 6 production infrastructure | `zip_core`'s `supabase_config.dart` and `turn_config.dart` default to `localhost` | Unit 12 |
| G9 | Screen-on during mobile captioning is unverified | Project constraint (the screen stays on while captioning) | `wakelock_plus` is declared in `zip_core` but has never been observed working on a phone | Unit 10 |

G2, G3, G4, G5 and G8 were re-checked against `develop` at `cd0451f` on 2026-10-24. Unit 8.1 changed no `ios/` or `android/` file. G2 and G3 come from reading the configuration, so reproducing them on a device is Unit 10's first task.

**Amendment 2026-10-25 (from the Unit 10 reproduction run of 2026-10-24):**
- G10 was found. Until a real engine is registered, G2 and G3 cannot be reproduced through the app. The fake engine never reaches the permission check.
- G3 is partly wrong. The merged debug manifest does declare `RECORD_AUDIO`, supplied by a plugin; the source manifest alone declares none. What is missing is the `RecognitionService` `<queries>` entry. Whether the merged release manifest also carries `RECORD_AUDIO` is not yet checked, and Unit 10 records it.
- `speech_to_text` and `record` are the plugins to check for who supplies each permission.

### Virtual-device development and QA (applies to Units 10-13)

Day-to-day development and QA run on virtual devices, driven through the `flutter-agent-lens` MCP server. Physical devices are kept for the gates that emulators cannot prove.

- **iOS Simulator** (Xcode 26, iOS 26.0): the default is **iPhone 17**, and **iPhone 16e** is the small-screen check.
- **Android emulator:** `Pixel_9_API_35` and `Pixel_9_Pro_API_36`. Both are `google_apis_playstore` images with `hw.audioInput=yes`, because `speech_to_text` needs Google's on-device recognizer. The `google_apis`-only AVDs are not used for STT testing.
- **Build mode:** run in **debug or profile** mode only. Release builds disable the VM Service, so the MCP cannot attach to them.
- **Evidence per check:**
  - `screenshot`, using `capture_baseline` and `compare` for the Recording, Settings and Viewer screens.
  - `console_logs`, for permission and STT errors.
  - `get_navigation_stack`, for route assertions such as `/recording` and `/b/:broadcastId`.
  - `widget` → `get_tree`.
  - `network`, for Supabase and signaling calls in Units 12 and 13.
  - Emulator `profiling` results are indicative only.
- **Limit:** the MCP has no tap or text-entry tool. The UI is driven by `integration_test` flows (Unit 13's harness), by `adb shell input` on Android, or by hand on the Simulator. `evaluate_expression` is for diagnostics, not for driving the UI.
- **Permissions:** pre-grant them for repeatable runs:
  - Android: `adb shell pm grant com.zipcaptions.zip_captions android.permission.RECORD_AUDIO`
  - iOS: `xcrun simctl privacy <udid> grant microphone com.zipcaptions.zipCaptions`

  Also test the un-granted path (`pm revoke`, `simctl privacy … reset`), because that path reproduces G2 and G3. iOS speech-recognition consent is OQ-MA-1 (Unit 10).
- **Audio:** route the Mac's input to the emulator. For repeatable STT checks, play a fixed speech clip through the Mac's output rather than speaking live.
- **Local backend:** the Android emulator reaches the host's Supabase and coturn through `10.0.2.2` or `adb reverse`, passed with `--dart-define`. The Simulator can use `localhost`.

**What emulators cannot prove, so the physical-device gate stays:**
- real-microphone latency for Phase 1 NFR-1.1 (< 1 s)
- screen-on and wake lock under real power management (G9)
- recognizer availability on real hardware
- a signed install from TestFlight or Play
- a real Wi-Fi to cellular network change

Every exit gate in Units 10-13 therefore needs **both** a recorded emulator QA pass (screenshots and logs captured through the MCP) and a physical-device pass.

### Unit 10: Mobile Platform Readiness (Alpha 1)

**Package**: zip_captions (`ios/` and `android/` runner configuration, plus app-level STT engine registration in `lib/`). zip_broadcast is checked for the same defects, and the result is only recorded, because zip_broadcast ships on desktop. G10 (added 2026-10-25) makes a `lib/` change part of this unit.
**Stories**: S-22
**Stages** (amended 2026-10-25 to add G10): Functional Design, then NFR Requirements, then Code Generation, then a device verification pass. Functional Design is no longer skipped, because G10 adds engine-selection behaviour. It covers:
- which engine each platform registers (`PlatformSttEngine` on iOS and Android is the expected default)
- what happens when the engine reports unavailable, or `initialize()` fails
- whether the debug-only fake stays registered alongside the real engine, and how it is kept out of release builds
- that no transcript content is logged in the new path (AGENTS.md critical constraint)

Functional Design stays small, with no new entities beyond the registration seam. It does not change the `SttEngine` interface or `SttResult`, which AGENTS.md lists as stable contracts. If the work needs either to change, stop and ask.

**Amendment 2026-10-25 (N9):** the work did need the contract surface to grow. The platform engine cannot caption continuously (the locked `speech_to_text` 7.3.0 is built for short phrases, and `PlatformSttEngine` never restarts or listens for errors), and `SttEngine` has no error channel. James Petersen approved an additive error channel on 2026-10-25 and reopened Functional Design narrowly (`construction/mobile-platform-readiness/functional-design/amendment-01-continuous-listening.md`). `SttResult` is still unchanged. Any further change to `SttEngine` or `SttResult` still needs a stop and ask.

NFR Requirements covers:
- the permission matrix per platform
- how signing secrets are handled under the Security Baseline (the keystore and `key.properties` are never in git)
- the app identity and bundle-ID decision against the v1 store listings
- the G10 real-engine requirements, which are recognizer availability per platform and failure behaviour. Latency stays a physical-device check.

**Gate**: OQ-MA-1 (below) must be answered and recorded before NFR Requirements is approved.

**Closes**: G1, G2, G3, G5 (identity only), G9, G10.

**Verification**:
1. Reproduce G10 first (done 2026-10-24 on `Pixel_9_Pro_API_36`; see the evidence file). Then reproduce G2 and G3 on the iPhone 17 Simulator and the `Pixel_9_Pro_API_36` emulator, with permissions **not** pre-granted. This needs a real engine registered, so it uses a throwaway local registration that is reverted, never committed, and needs James Petersen's approval first. Capture evidence through `flutter-agent-lens` (`console_logs`, `screenshot`).
2. Repeat the same run after the fix, with the real engine registered by the committed change.
3. Run on a physical iPhone and a physical Android device against Phase 1 exit criterion 1 and Phase 1 NFR-1.1 (< 1 s latency).

Evidence is recorded in this unit's artifacts. Phase 1's records stay unchanged.

**Dependencies**: Unit 8.1 merged, because work runs on one branch at a time (merged 2026-10-24). Unit 10 shares no files with Unit 8.1.

#### Open questions: blocking gates (no Code Generation until answered and recorded)

| ID | Question | Blocks | How to answer | Answer |
|---|---|---|---|---|
| OQ-MA-1 | Can the iOS Simulator's **speech-recognition** consent be pre-granted, as the microphone is with `xcrun simctl privacy <udid> grant microphone <bundle>`? Or does the `NSSpeechRecognitionUsageDescription` prompt need accepting by hand every time the app is installed fresh? | Unit 10 Code Generation (it decides whether repeatable emulator QA is scriptable on iOS, or needs a manual step in the QA procedure) | On the iPhone 17 Simulator, run `xcrun simctl privacy help` and check whether a speech-recognition service is listed. If it is, grant it, run the app with `flutter-agent-lens` attached, and confirm through `console_logs` and `screenshot` that no prompt appears and captioning starts. If it isn't, record the manual step and check whether `simctl privacy … reset all` returns the prompt between runs. | **ANSWERED 2026-10-25** (iPhone 17 Simulator, iOS 26.0). No speech-recognition service is listed, so consent cannot be pre-granted. `simctl privacy … reset all` brings **both** the microphone and the speech-recognition prompts back on the next Start Captioning, so iOS QA is scriptable for the microphone and needs one manual Allow on the speech prompt after each fresh install or reset. Evidence: `construction/mobile-platform-readiness/evidence/q3-throwaway-check.md`. |

Rules for this table:
- Each row is answered with evidence (command output plus the MCP screenshot or logs) and recorded in Unit 10's NFR Requirements artifact and in `audit.md`.
- **Unit 10 must not leave NFR Requirements while any row it blocks is still OPEN.**
- New open questions found during planning go into this table with the stage they block.

---

### Unit 11: Internal Alpha Distribution (Alpha 1)

**Packages**: zip_captions (release configuration), CI (`.github/workflows/`)
**Stories**: S-22 (continued: the app installs from the test tracks)
**Stages**: NFR Requirements, then Infrastructure Design (CI release lanes for a signed `ipa` and `aab`, plus GitHub Actions secrets), then Code Generation.

**Closes**: the rest of G5 (signing and distribution).

**Human prerequisites**: an Apple Developer team with an App Store Connect record, a Play Console app, and an upload key.

**Testers**: internal only, so there is no Beta App Review. Builds go to TestFlight internal testing (up to 100 testers) and Play Internal Testing. NFR Requirements checks whether Play needs a privacy policy or a Data safety form for internal testing of an app that requests `RECORD_AUDIO`.

**Exit (Alpha 1 gate)**: an internal tester installs from both test tracks and completes a captioning session.

**Dependencies**: Unit 10. Unit 11 needs the human prerequisites above, so other units may proceed while it waits on them.

---

### Unit 12: Staging Backend (Alpha 2)

**Packages**: zip_supabase (staging deployment configuration), zip_core (build-time configuration only)
**Stories**: none new (enabler for S-23), gated by SR-05
**Stages**: NFR Requirements, then Infrastructure Design, then Code Generation. Infrastructure Design produces the SR-05 document and is an **approval gate**: the services are exposed to the public, so the review follows the SR-03 pattern.

**Closes**: G8.

**Scope**: hosted Supabase and coturn as **staging**, kept explicitly separate from the Phase 6 production infrastructure. The apps take build-time `--dart-define` values for `SUPABASE_URL`, `SUPABASE_ANON_KEY`, `ICE_SERVER_URLS` and `BROADCAST_BASE_URL`. Internal testers join through `JoinBroadcastScreen`, so universal links and app links stay deferred.

**Dependencies**: Unit 9, so that the desktop broadcast path is verified first. Unit 12 runs after Unit 9 as a post-close Phase 2 unit.

---

### Unit 13: Mobile Viewer Verification (Alpha 2)

**Packages**: zip_captions (Android manifest, `integration_test` smoke harness), CI
**Stories**: S-23
**Stages**: NFR Requirements, then Code Generation, then Build and Test.
- NFR Requirements decides the smoke-harness choice: `integration_test`, Patrol or Maestro. A new dependency needs the usual approval.
- Code Generation adds the `INTERNET` permission and the mobile smoke E2E harness.

**Closes**: G4, G6, G7.

**Scope**: a phone joins a desktop Zip Broadcast session over staging. The run covers P2P, TURN, reconnection after a Wi-Fi to cellular switch, and the capacity-refusal copy.

**Emulator first**:
- Run the join, receive and reconnect flows on the Simulator and the Android emulator, first against the local stack and then against staging.
- Simulate network loss with the emulator's network controls or with airplane mode.
- Assert with `get_navigation_stack`, `network` and `screenshot` `compare`.
- The `integration_test` smoke harness runs on both virtual devices in a form CI can run.
- The real Wi-Fi to cellular switch stays a physical-device check.

**Exit (Alpha 2 gate)**: an internal tester on each platform views a live session from the test-track build.

**Dependencies**: Units 11 and 12. Unit 13 runs after Unit 9 as a post-close Phase 2 unit.

---

### Unit 14: Automated Test Suite (Device QA + Regression Coverage)

**Raised**: 2026-10-30 by James Petersen during the Unit 10 physical-device pass ("is there any way to define these tests in code so that we can re-run the entire suite with an automation rather than requiring an active LLM session?"), and recorded in the Backlog (`aidlc-state.md`). **Rescoped same day by James Petersen**: "The intent of this unit we're describing is to cover the software with high quality tests that can help us during the remainder of the build. We are not going to restrict it to only zip-captions nor restrict it to only on-device tests. I want to ensure that we are using a solid testing approach to cover the platform, so that future automated builds can check quality." The unit is therefore the project's automated quality suite: both apps, all shipped platforms, run by the automated build and available for PR review. **Unit definition PROPOSED 2026-10-30 (rescoped). Tier A APPROVED 2026-12-06 by James Petersen** ("Let's also approve the unit 14 CI tests"). Tier A is the CI suite on virtual devices and desktop below. The unit number 14 is confirmed with it. **Tier B (the physical-device suite) stays PROPOSED**, awaiting its own approval. Tier A can be built and merged without Tier B. The approval does not cover the new dev dependencies: `patrol` and `patrol_cli` still need their SECURITY-10-style record before Code Generation (see Dependencies). The desktop `integration_test` tier needs no pub.dev dependency.

**Packages**: zip_captions (`patrol_test/` — Patrol 4's test directory, not `integration_test/`), zip_broadcast (app-level desktop tests), CI (`.github/workflows/`), both `pubspec.yaml` files (dev dependencies only). `zip_core` is not changed. Production code is not changed except where a test genuinely cannot reach a flow through the UI, which is a stop-and-ask, not a workaround.

**Stories**: none new. Regression protection for the features Units 1 to 11 and 13 ship; it automates the S-22 physical-device gate.

**Test strategy — two tiers** (the pyramid below the app level already exists and stays: `melos run test` / `dart analyze --fatal-infos` in CI; at the Unit 10 merge, `008fd8a`, `zip_core` had 1326 passing and 5 skipped, `zip_captions` 443 and `zip_broadcast` 195):

- **Tier A — app-level tests on virtual devices, run in CI on every PR and build.** This is the regression check for PR review and must stay fast and deterministic.
  - **zip_captions (Android emulator + iOS Simulator): Patrol.** The same tests run unchanged on physical devices (Tier B), so CI and device exercise one codebase. Deterministic flows use the debug **fake engine** (scripted results): permission grant/deny/blocked with native dialogs via `$.platform.mobile`, Start/Stop/Pause/Resume, History rows, stop notices, empty session, navigation, settings.
  - **zip_broadcast (macOS, Linux, Windows): `integration_test`.** Patrol does not support Windows or Linux and macOS is alpha (verified against the Patrol supported-platforms docs, 2026-10-30), so desktop app-level tests use Flutter's `integration_test`. It is an SDK package, not a pub.dev dependency, but each app's `pubspec.yaml` needs an `integration_test: sdk: flutter` dev-dependency entry (docs.flutter.dev/testing/integration-tests). The tests are driven through the existing provider override seams (`sttEngineFactoryProvider`, `captionBusProvider`, `authServiceProvider`, fakes from `test/helpers/`): dashboard, Go Live/End unwind, settings, external-display and pop-out controls.
  - **zip_captions desktop:** removed from Tier A on 2026-12-07 (James Petersen, Functional Design Q6). Zip Captions does not ship on desktop.
  - **Web is out of scope:** neither app has a `web/` target on `develop`. A web tier is decided when one is added.
  - The existing provider-level tests under `test/integration/` stay; these new tests add the real widget tree and native dialogs on top.
- **Tier B — the physical-device suite, on demand.** The original scope, unchanged: Unit 10's checks run as Patrol tests on the attached phones with **real on-device recognition** (a bundled speech clip played from the phone's own speaker; no fake engine, no host-microphone routing). Nothing is scheduled (James Petersen, 2026-10-30: "There's no need for nightly, only for when I'm testing a PR for tier B."). The long waits (5-minute renewal, inactivity stop) form a separate **long-running** tag so they run only when asked for; the fast group covers everything else. Tier B runs when James Petersen tests a PR or gates a release.

**Device checks to cover** (source of truth: `aidlc-docs/construction/mobile-platform-readiness/evidence/code-generation-qa.md`, "Physical Android device pass, 2026-10-30", plus the joint QA runbook, in-repo at `aidlc-docs/construction/automated-test-suite/joint-qa-runbook.md`, a historical copy — Part B is the Android checklist, Part A is Simulator input checks that the physical-iOS suite does not carry, and the Unit 9 agenda (Part D) was removed from the copy. Where the runbook and a later amendment differ, the amendment wins (B11 predates Amendment 07). The runbook's four pass rules for a captions run apply: recognised text on screen; `segmentCount` > 0; expected locale; no SnackBar or toast. Speech only after the recogniser is ready):
- the permission grant, deny and "blocked" paths, including Open settings and Try again (the AC-2 checks);
- captions appearing and segments saved (History rows) (B1, B4);
- the last phrase kept at Stop and at Pause (B7, BR-U10-55/56, Amendment 06);
- no words lost at the 5-minute renewal (B9, D-2, Amendment 01; BR-U10-39/44);
- the stop notices: one combined notice per stop (Amendment 07, BR-U10-65/66/67);
- the empty session (Q-2, the `nothingRecognised` notice and no History row);
- the wake lock set while captioning and cleared after Stop (B10, G9, `dumpsys` observation);
- airplane mode: captioning works with no network (NFR, "works without an internet connection");
- the 5-minute inactivity stop (B11, Amendment 05, BR-U10-51/52; its notice is BR-U10-53, combined into one notice per stop by Amendment 07, BR-U10-66);
- on iOS: a new segment at a pause in speech, and punctuation (Amendment 08).

For Functional Design: Patrol's native permission handling on iOS works only when the device language is English (patrol.leancode.co/documentation/native/usage), which bears on the locale checks.

**Stays manual**: the sounds (chimes, BR-U10-43). There is no reliable automated check for audible output; the sounds remain a manual checklist alongside the suite.

**Platform matrix** (Patrol docs, verified 2026-10-30): Android API 21+ and iOS 13+ on physical and virtual devices — Patrol. macOS — Patrol alpha; Windows and Linux — not supported, use `integration_test`. Web — no web target exists yet (see Tier A).

**Determinism principle**: real recognition lives only in Tier B. Tier A uses the debug fake engine with scripted results, so CI is flake-resistant and fast; the real engine and real microphone path are never claimed by a Tier A pass. No transcript text in logs, test output or artifacts at any tier (SECURITY-03); assertions use counts and states, never recognised words.

**Runner**: Tier A — GitHub-hosted CI jobs added to the existing workflow set (an Android emulator job, and macOS, Linux and Windows desktop jobs; a Simulator job if the iOS Tier A suite earns its wall-clock cost — NFR Design sets the budget). Tier B — this Mac with the phones attached, **on demand only**, run with the local `patrol test --device <id>` command. No scheduled runs. Hosted runners cannot reach physical devices.
- **No self-hosted GitHub Actions runner by default.** The repository is public, and GitHub's guidance is that self-hosted runners "should almost never be used for public repositories" (docs.github.com/en/actions/reference/security/secure-use). GitHub has no setting that locks a runner against fork pull requests.
- If a runner is proposed later, it is a separate decision at Infrastructure Design. It would need at least: `workflow_dispatch` as the only trigger and no `pull_request` or `pull_request_target`; same-repository refs only; a runner group limited to that one workflow; and no secrets on the Mac.

**Constraints that bind this unit** (project rules, restated so the harness cannot violate them):
- **App flows only.** Every check goes through the app's own screens, driven by the test framework. adb is for setup and observation only (logcat, `dumpsys`, screenshots): no `pm grant`, no `adb input` shortcuts past a step a real user could not take.
- **Screen on.** The screen stays on while captioning (the consent/visibility constraint). Any test that would let it sleep must keep it awake the way the app does, not with a hidden `adb` keep-awake that hides a wake-lock regression.
- **No transcript text.** (SECURITY-03, as above.)
- **Strings.** Any new test-support string that ships in the app goes through `l10n/arb/app_en.arb` with a `ZcStrings` getter. Test-only strings live in the test code, not the app.

**Relation to Unit 13**: Unit 13 keeps G7 (the viewer-join smoke E2E). This unit proposes the harness decisions for the project (Patrol on mobile, `integration_test` on desktop). Unit 13's definition still has its NFR Requirements choose between `integration_test`, Patrol and Maestro. If this unit is approved, Unit 13's definition is amended to adopt this unit's harness instead of choosing independently. Until then, Unit 13 is unchanged.

**Closes**: no G gaps; G7 stays with Unit 13. What it closes is the recurring manual cost of the physical-device gate and the missing app-level regression layer for both apps.

**Devices**: Pixel 6, adb serial `25071FDF600953`, Android 17, cleared for this project. iOS: a physical iPhone with Developer Mode and a signing team, device to be named by James Petersen (the Simulator cannot substitute for Tier B: `simctl privacy` cannot pre-grant speech recognition, OQ-MA-1).

**Branch (updated 2026-12-06)**: `feature/mobile-device-test-suite` carried only this definition, merged as PR #46. Construction starts on a fresh branch from `develop`. That branch is not rebased. **Amended 2026-12-07 (James Petersen):** desktop Tier A merges to `develop` in its own PR; mobile continues on a new branch from `develop`. This replaces the one-branch wording under Sequencing.

**Dependencies**: Unit 10 (decided 2026-10-30), merged to `develop` on 2026-10-31 as `008fd8a` (PR #44). `feature/mobile-device-test-suite` was rebased onto `develop` after that merge. All tiers share that one base (James Petersen: "we will be working from that state once that PR is merged"). `patrol`, `patrol_cli` and any audio-playback package are new dev dependencies and need James Petersen's approval with a SECURITY-10-style record before Code Generation (the Unit 8.1 `window_manager` precedent). `integration_test` is an SDK package, so no pub.dev dependency, but it needs a `pubspec.yaml` entry in each app.

**Verification**: a Tier B test counts as passing only when it has run on the device. A Tier A test counts as passing only when it has run green in CI on the virtual device or platform it claims. The unit's Build and Test is the full Tier A suite green in CI plus the Tier B suite (including the long-running tag) passing on the Pixel 6 (and on the iPhone once one is assigned) during this unit's own run; afterwards Tier B runs on demand, not on a schedule.

**Sequencing** (James Petersen, 2026-10-30: "as soon as possible so that we can leverage it during the remaining build phases"): all three tiers are built on the one branch off `develop`, in this order: Tier A desktop (`zip_broadcast`) first, which is usable for PR review straight away; then Tier A mobile (`zip_captions` on the emulator and Simulator); then Tier B on the physical phones. Unit 10 has merged, so nothing waits on it.

---

### Unit 15: Local-Model Speech Engine (APPROVED 2026-12-06)

**Raised**: 2026-12-06 by James Petersen, from GitHub issue #59 (high priority), opened during the iOS TestFlight gate session. The owner's MVP policy is that **sherpa-onnx local models are the primary speech engine on iOS and Android, and the platform recogniser is a fallback only**. On 2026-12-06 James Petersen directed that this unit **also covers G10**, the desktop engine for Zip Broadcast. **Status: APPROVED 2026-12-06 by James Petersen** ("approved, commit and pr"), including the number 15. Q1-Q12 and C1-C4b are answered. The shaping decisions are in `aidlc-docs/construction/plans/local-model-stt-unit-definition-questions.md`. **Answered 2026-12-06 by James Petersen** (`local-model-stt-unit-definition-questions.md`):

| Q | Answer |
|---|---|
| Q1 | A: Unit 15, after Unit 14 Tier A |
| Q2 (revised) | A: a bake-off between Nemotron 3.5 and Whistle |
| Q3 | A: a measurement spike gates NFR Requirements |
| Q4 | A "for all environments, not only iOS, but android, mac, windows and linux as well" |
| Q5 | A |
| Q6 | B "and ensure the design allows us to spec multiple options that the user can choose from" |
| Q7 | A |
| Q8 | A |
| Q9 | A "but let's include an option that users can enable for an automatic pause-after-silence and a configurable time input with a default of 5 that sets the number of minutes of silence before automatic pause" |
| Q10 | A |
| Q11 | A |
| Q12 | A |

**Clarifications, all answered A on 2026-12-06** (`local-model-stt-unit-definition-clarification-questions.md`):

| C | Answer |
|---|---|
| C1 | On the desktop, Q4 applies to **Zip Broadcast** (macOS, Windows, Linux). Zip Captions' desktop builds share the `zip_core` flow but stay non-product; the 2026-10-31 platform decision is unchanged |
| C2 | **No device-recogniser fallback on the desktop.** Captioning or going live with captions waits until the model is installed, with the download's progress shown. The device fallback is mobile only. A bundled winner (Whistle) removes the wait |
| C3 | **Design for several local models; ship one** (the bake-off winner). Models are a list in the catalog and the picker; the runner-up is a follow-up |
| C4a | An automatic pause is **resumed by hand** from the Zip Broadcast dashboard. Viewers see the existing "captions paused" state (FR-7.4); the dashboard says the pause was automatic |
| C4b | **Zip Captions gets the configurable setting too**: one `zip_core` setting (enabled flag, minutes, default 5). Zip Captions defaults to enabled and **stops** (today's Amendment 05 behaviour); Zip Broadcast defaults to disabled and **pauses** |

**Q2 (the model)** is settled by a bake-off in the measurement spike (`aidlc-docs/construction/spikes/stt-model-survey-2026-12-06.md`) between **Nemotron 3.5 streaming** (sherpa-onnx, 475 MB download) and **Whistle** (Cactus, 16.9 MB, bundleable, a first-party `dart:ffi` plugin). If a bundled model wins, Q4's first-run download only offers an optional larger model; the spike report records that.

**Q2 DECIDED 2026-12-09 by James Petersen: Nemotron 3.5** (int8, 560 ms, through `sherpa_onnx` 2.0.3) is the primary local engine, as the measurement spike recommended (`construction/spikes/unit15-measurement-spike-report.md`). Scope item 2's Nemotron branch applies; the Whistle branch does not. Consequences already in the definition: Q4's download onboarding and the mobile device-recogniser fallback stay; Zip Broadcast's several inputs use one recogniser with one stream each (Q7). Whistle remains a possible later catalog row (C3).

**What it supersedes** (recorded additively; completed units are not reopened):
- Phase 1 Unit 7's default (`PlatformSttEngine` primary, sherpa user-switchable), `phase1-unit-of-work.md`.
- Unit 10 Amendment 03's engine choice (device recognition primary on both mobile platforms). Amendment 03's other decisions stand: D-1 below Android 13 and the Q-2/Q-3/Q-4 behaviours. The `SegmentedSpeechEngine` and `PlatformSttEngine` stay as the fallback engines.
- The parked multilingual unit's 2026-10-25 revision proposal: this unit is its "Unit A" (Q12). The Parakeet path ("Unit B") stays parked.

**Why the work is real, not a switch** (verified against `develop` at `6da82ec`, 2026-12-06):
- `SherpaOnnxSttEngine.initialize()` is a placeholder (`sherpa_onnx_stt_engine.dart:71`). `feedAudio()` has no caller.
- No raw PCM capture exists. `record` is declared in `zip_core` (locked 5.2.1) but imported nowhere, and the root `pubspec.yaml` pins `record_platform_interface: 1.2.0` as a workaround.
- Neither app constructs a sherpa engine. `SherpaModelCatalogNotifier` says registration "is handled at app startup", and no startup code does it.
- `sherpa_onnx` is locked at 1.12.36. The Nemotron models need 1.13.5 or later, and the latest is 2.0.3 (2026-11-22).
- Zip Broadcast: `sttEngineFactory` returns the fake in debug and throws in release. The macOS runner has no `com.apple.security.device.audio-input` entitlement and no `NSMicrophoneUsageDescription`.

**Packages**:
- `zip_core`: the PCM capture service, the production local engine, recogniser sharing, the catalog, the readiness check, the engine-selection policy and the silence setting.
- `zip_captions`: registration, the first-run download and model management, the engine picker, fallback labelling and ARB strings.
- `zip_broadcast`: the factory override, the macOS entitlement and usage string, model management, the engine picker, and the pause-after-silence setting and dashboard state.
- `pubspec.yaml` files: dependency changes only.

**Stories**: S-24 (new, proposed: "Captioning with an on-device model", `phase2-stories.md`).

**Scope** (final, from Q1-Q12 and C1-C4b):
1. **Shared PCM capture service** in `zip_core`. It uses `record` 7.x with `startStream` PCM16 at 16 kHz mono, which is supported on Android, iOS, macOS, Windows and Linux according to the `record` 7.2.0 platform matrix. Input-device selection on desktop. The app plays no audio, and the screen stays on while captioning (project constraint).
2. **The production local engine**, whichever Q2 picks. If it is Nemotron (sherpa-onnx):
   - `SherpaOnnxSttEngine.initialize()` builds the recogniser from an installed catalog model;
   - the capture service feeds `feedAudio`;
   - sherpa endpoint rules produce final results;
   - the per-stream language option (`OnlineStream.setOption`) carries the session locale.

   If it is Whistle (Cactus):
   - a new `SttEngine` implementation over a first-party `dart:ffi` plugin linking Cactus 4.0.0's `libcactus.a`;
   - committed words become final `SttResult`s and the pending tail becomes interim results.

   Either way: no transcript text in logs (SECURITY-03), and `SttEngine` and `SttResult` stay unchanged.
3. **Model catalog and distribution**: the bake-off winner ships (C3). The catalog is a list of local models, each with an engine id, languages, size, licence and pinned hashes, so a second model is a row plus an engine registration. Every downloaded file's SHA-256 is pinned and verified before use (Q10), and the existing 100 MB confirmation gate applies. A bundled model (Whistle) ships inside the app and is verified at build time instead.
4. **First run** (Q4, C1, C2), on every platform each app ships on: download onboarding with the size shown and Wi-Fi recommended. On mobile, the device recogniser captions meanwhile, labelled as the fallback. On the desktop (Zip Broadcast) there is no fallback: captioning, or going live with captions, waits for the model, with the download's progress shown. A bundled winner skips this step.
5. **Engine selection** (Q5, Q6, C3). A Settings picker in both apps offers **Automatic** (the default), each installed local model, and on mobile **Device recogniser**. It is built as a list, so more models appear without a redesign.
   - **Automatic**: use a local model that covers the session's locale; on mobile, fall back to the device recogniser only when none is installed or the local engine fails to initialise. The fallback stays fail-closed on-device (Unit 10 Amendment 02).
   - **The active engine is always shown.** A mid-session local-engine failure stops the session with a notice; engines are never switched silently.
   - What happens when an explicitly chosen engine is unavailable is settled in Functional Design.
6. **Readiness check**, the local-model counterpart of `OnDeviceSupportChecker`: the model is present, its hash verifies and it loads.
7. **Zip Broadcast (G10)**:
   - one shared recogniser per loaded model, with one stream per input (Q7);
   - the macOS microphone entitlement and usage string;
   - macOS verified, Windows and Linux compiled in CI (Q8).
8. **Silence handling** (Q9, C4a, C4b). One `zip_core` setting has an enabled flag and a number of minutes (default 5) and replaces the fixed `speechInactivityTimeout` value. Each app gets its own default and action:
   - **Zip Captions**: enabled by default; **stops** the session, as Amendment 05 does today.
   - **Zip Broadcast**: disabled by default. When enabled, the recording is **paused** after the set minutes without a recognition result. The broadcast stays live, and viewers see the existing "captions paused" state (FR-7.4). The dashboard says the pause was automatic, and the broadcaster **resumes by hand**.
   - Amendment 05's own note ("to become a user setting in a future release") is delivered here.
9. **Dependency upgrades** (Q11): `sherpa_onnx` 1.12.36 to 2.0.x and `record` 5.2.1 to 7.x, each with a SECURITY-10-style record. Both releases ship a `Package.swift`, which closes two of the four plugins in #57. If Whistle wins Q2, the Cactus runtime is a new native dependency and needs its own SECURITY-10 record. `sherpa_onnx` then stays only if a sherpa model remains in the catalog.

**Out of scope**:
- Parakeet/simulated streaming (parked "Unit B").
- Shipping the bake-off runner-up (a follow-up, C3).
- A device-recogniser fallback on the desktop (C2).
- Automatic resume after a silence pause (C4a).
- Zip Captions as a desktop product (C1).
- Web.
- System-audio capture (Spike 1.2).
- Word timestamps on `SttResult`.

**Contracts**: system-audio capture (Spike 1.2); word timestamps on `SttResult`. The `SttEngine` and `SttResult` contracts stay unchanged; a needed change is a stop-and-ask (AGENTS.md).

**Stages**:
1. Measurement spike (Q3), throwaway, gating NFR Requirements approval.
2. Functional Design.
3. NFR Requirements: latency against Phase 1 NFR-1.1 (< 1 s), RAM, thermals, download size and app size, and the Security Baseline for model integrity.
4. NFR Design.
5. Infrastructure Design: model hosting and the catalog's source.
6. Code Generation.
7. Build and Test.

Builder per the owner's choice at Code Generation.

**Closes**: #59; G10 (Backlog); Backlog BR-U10-54 (Zip Broadcast's silence rule: an optional pause, C4a). It also delivers Amendment 05's "user setting" note (C4b), and makes #58 moot on the primary path (the chime stays on the fallback). It also closes the `sherpa_onnx_ios` and `record_darwin` entries of #57.

**Testing**:
- Unit 14 Tier A keeps the debug fake engine (determinism principle).
- New in this unit: a host-side real-recognition test. A small sherpa model decodes a bundled WAV clip on the macOS CI runner, asserting counts and states, never words.
- The physical pass covers the Pixel 6, the iPhone 11 Pro and this Mac, with real speech through the app's own flows. A captions run counts only with recognised text on screen, `segmentCount` > 0, the expected locale and no toast.

**Dependencies**: Unit 11 merged (done). Unit 14 Tier A first (Q1 = A). Not Unit 9 or Unit 12: local captioning needs no backend.

**Addition (2026-12-08, James Petersen): model recommendation.** Users cannot be expected to assess speech models themselves. The project will recommend the model that best fits each user's hardware and needs, through the app's **Automatic** choice now and a public model-finder page later. Owner's scope choice: **the catalog schema and the Automatic ranking belong to this unit; everything else is a later unit** (Backlog, "Model recommendation").
- **Catalog entry fields** (Functional Design), extending scope item 3:
  - hard limits: platforms and architectures, minimum OS, RAM needed, storage needed, bundled or downloaded;
  - measured results per language and per device class (accuracy, caption delay, speed, peak memory), from the benchmark set and devices used in the measurement spike;
  - plain-language labels derived from the measurements, which are what users see (for example "Captions appear in about half a second").
- **Automatic ranking** (Functional Design), extending scope item 5: filter by the hard limits against this device and by the session language, then rank by a fixed order set in Functional Design. The app shows a one-line reason for the choice.
- The catalog is one versioned, machine-readable source that the app and the future page both read.

---

### Unit 16: macOS Distribution (Zip Broadcast Alpha) (APPROVED 2026-12-11)

**Raised**: 2026-12-11. The owner's roadmap order (2026-10-31) puts the Zip Broadcast alpha on macOS after the Zip Captions alpha. Its two prerequisites were the desktop speech engine (G10, delivered by Unit 15, PR #82) and macOS distribution (this unit). **Status: APPROVED 2026-12-11 by James Petersen** ("approved"), including the number 16. All eleven questions were answered A on 2026-12-11 (`aidlc-docs/construction/plans/macos-distribution-unit-definition-questions.md`):

| Q | Answer |
|---|---|
| Q1 | A: Unit 16, next; Units 9, 12 and 13 follow |
| Q2 | A: TestFlight for macOS for the alpha; Developer ID and notarisation move to a later unit, before any public download |
| Q3 | A: the bundle ID becomes `app.zipcaptions.broadcast` before it is registered |
| Q4 | A: a release-build audit first; `network.server` added for the browser source; every other entitlement only on audit evidence |
| Q5 | A: the alpha covers captioning on the Mac; sign-in and broadcasting show "Not available in this alpha" |
| Q6 | A: a universal build; Apple silicon verified, Intel supported but not verified |
| Q7 | A: install from TestFlight and a real-speech session covering the Unit 15 "not verified" list |
| Q8 | A: repeat the Unit 11 export-compliance audit for Zip Broadcast; category `public.app-category.productivity` |
| Q9 | A: no in-app updater; builds by hand, delivered through TestFlight |
| Q10 | A: branding stays in #56 |
| Q11 | A: NFR Requirements, Infrastructure Design, Code Generation |

**Unit kind**: packaging (build and distribution artifacts). It has no business logic apart from the Q5 notice.

**Starting point** (verified against `develop` at `38a5670`, 2026-12-11):
- Bundle ID `com.zipcaptions.zipBroadcast` (`macos/Runner/Configs/AppInfo.xcconfig`, plus `RunnerTests`); version `0.1.0`; deployment target macOS 12.0; App Sandbox on.
- No `DEVELOPMENT_TEAM` (the iOS app uses `6RFWZWPM8H`), no hardened runtime, and Release signs ad hoc (`-`).
- `Release.entitlements`: `app-sandbox`, `network.client`, `device.audio-input`. `DebugProfile.entitlements` (used by Debug and Profile) also has `network.server` and `cs.allow-jit`.
- `Info.plist` has no `ITSAppUsesNonExemptEncryption` and no `LSApplicationCategoryType`.
- Every macOS run so far was a debug build (the Unit 11 smoke, the Unit 15 real-model runs). No release build of Zip Broadcast has been launched.
- The backend defaults point at `localhost` (G8) until Unit 12.

**Finding carried into scope**: `BrowserSourceServer` listens through `shelf_io` (an `HttpServer`). Without `com.apple.security.network.server` in `Release.entitlements`, a sandboxed release build most likely cannot accept OBS's connection. `flutter_secure_storage` (the OBS password and the desktop auth session) may also need `keychain-access-groups` once the app is signed with a real team. Both are confirmed on a signed release build (scope item 2).

**Packages**:
- `zip_broadcast`: the macOS project (bundle ID, team, entitlements, `Info.plist`), the Q5 notice and its ARB string.
- `docs/RELEASING.md`: the macOS part of the runbook (a `docs/` change, approved per change at Documentation Refinement).
- `tool/` or CI: a release guard for the macOS configuration, if Infrastructure Design calls for one. CI keeps building the macOS app unsigned.

**Stories**: S-22 (continued: Zip Broadcast installs from the macOS test track).

**Scope** (from Q1-Q11):
1. **Bundle ID** (Q3): `app.zipcaptions.broadcast` for the app and `app.zipcaptions.broadcast.RunnerTests` for its tests, changed before Apple registration. The OAuth URL scheme `io.zipcaptions.broadcast` does not change. Saved settings from earlier debug builds do not carry over (developers only).
2. **Release-build audit** (Q4), the first step of Code Generation: build, sign and launch a release build on the build Mac and exercise every feature that touches the sandbox: the browser source server, the OBS connection, the keychain, the model download and its storage, saved transcripts (inside the sandbox container), the pop-out and external display windows, and the minimum macOS version of every bundled library against the 12.0 target. `network.server` is added to `Release.entitlements`; any other entitlement is added only on audit evidence, with the reason recorded.
3. **Signing for TestFlight** (Q2): team `6RFWZWPM8H`, an Apple Distribution certificate and a Mac App Store provisioning profile, all on the build Mac. Signing never happens in CI.
4. **Store keys** (Q8): Unit 11's export-compliance audit repeated for Zip Broadcast, which adds WebRTC (DTLS-SRTP) and the signaling privacy code (Unit 3.1). `ITSAppUsesNonExemptEncryption = false` only if every item is exempt; otherwise stop and ask. `LSApplicationCategoryType = public.app-category.productivity`.
5. **Alpha notice** (Q5): sign-in and broadcasting stay visible and show "Not available in this alpha" instead of failing against `localhost`. Unit 12 removes the notice. The exact behaviour is specified in Code Generation Part 1 (Q11).
6. **Architectures** (Q6): a universal build. Apple silicon is verified on the build Mac; Intel is supported but not verified unless a tester has an Intel Mac. The Intel-banner rule (2026-12-08) stays for any future engine without an Intel build.
7. **Runbook**: the macOS part of `docs/RELEASING.md` (archive, validate, upload, TestFlight internal group, release-log row), following the Unit 11 rules.

**Out of scope**:
- Developer ID signing, the hardened runtime, notarisation and a DMG (a later unit, before any public download; Q2).
- An in-app updater (Q9).
- Branding (#56; Q10).
- Hosted backend, sign-in and broadcasting to viewers (Unit 12).
- Windows and Linux distribution.

**Carried over from Unit 11** (`docs/RELEASING.md`): no signed build is ever public; testers are internal only; no secret in the repository, logs or artifacts; release guards fail by naming a key, never a value; signing on the build Mac; build numbers per the release log.

**Human prerequisites**: the macOS platform added to an App Store Connect record for `app.zipcaptions.broadcast`; an Apple Distribution certificate and a Mac App Store profile on the build Mac; a TestFlight internal group for the Mac app. For the gate: a USB microphone and an external display.

**Stages** (Q11):
1. NFR Requirements: signing secrets, the entitlement set, export compliance.
2. Infrastructure Design: the Apple setup, the build Mac runbook, the release guards.
3. Code Generation: the audit (scope item 2), then the bundle ID, entitlements, `Info.plist`, project settings, the notice, guards and tests.
4. Build and Test, ending with the gate.

Functional Design and NFR Design are skipped.

**Exit (the Zip Broadcast alpha gate, Q7)**: an internal tester installs from TestFlight (not a local build) and runs a session with real speech that covers the Unit 15 "not verified" list:
- a USB microphone, unplugged and plugged back in during the session;
- a session of at least 60 minutes, with delay and memory recorded at the start and end;
- the browser source in OBS, the pop-out and an external display;
- the saved transcript.

The gate is recorded in an evidence file, as Unit 11's were.

**Dependencies**: Unit 15 (merged) and Unit 11's release process (merged). Not Unit 9 or Unit 12: the alpha needs no backend (Q5).

---

## Backend Gaps for Broadcast and View (recorded 2026-12-11)

James Petersen asked for the work remaining before a broadcaster's captions reach a viewer outside the developer machine. Broadcasting and viewing are built, but they have been tested only against the local Docker stack. The table records the gaps and the unit that closes each one; it reopens no unit. Checked against `develop` at `38a5670`.

| # | Gap | Evidence | Closed by |
|---|---|---|---|
| BG1 | **No hosted backend.** Needs hosted Supabase and Coturn; the four `--dart-define` values (`SUPABASE_URL`, `SUPABASE_ANON_KEY`, `ICE_SERVER_URLS`, `BROADCAST_BASE_URL`); the Google OAuth provider and redirect URLs on the hosted project; TURN secret handling; a firewall opening for the Coturn relay range (49152 to 65535); TLS. The app defaults point at `localhost` | G8 above; `zip_core`'s `supabase_config.dart` and `turn_config.dart`; `phase2-build-and-test.md` §2.4 (Google OAuth blocked: no credentials) and §5.3 (the local TURN secret is the documented placeholder) | Unit 12 (gate SR-05) |
| BG2 | **Unit 9's exit criteria are open.** PR #45 (2026-10-30) merged Unit 9's automated part only: viewer relay credentials, the macOS network entitlement and route reporting, checked against the local stack. Not done: two-device P2P on one network; captions carried through TURN in the app; capacity refusal at the cap; reconnection after a network change; the signed-out regression; Unit 8's five manual checks and the Windows and Linux runner callback compile; Unit 8.1's always-on-top and multi-monitor checks; the OS-close checks A7 and B4. Unit 9 is therefore not closed, and Phase 2's close waits on it | `construction/build-and-test/phase2-build-and-test.md` §3 and §4 (every check that needs a person is "not verified" or "deferred"; reconnection, the signed-out regression, A7 and B4 are not mentioned); Unit 9 above | Unit 9 (its interactive checks) |
| BG3 | **Capacity is unproven.** Spike 2.1 was paused: join success at N=50 was 74 to 78 percent unpaced and 84 percent with 50 ms pacing, narrowed to the broadcaster's SCTP/DCEP handling but not fixed. `maxViewers = 50`, `presenceTimeout = 60s` and `reconnectWindow = 120s` are placeholders. Coturn was only smoke-tested at 10 clients. EC5 ("other viewers unaffected") and M3 (50 concurrent viewers) are deferred | `construction/spikes/spike-2.1-report.md`; `phase2-build-and-test.md` §3; `aidlc-state.md` Backlog (`BroadcastLimits` interim values, Coturn load test) | Unassigned: needs Spike 2.1 resumed or a swarm harness; owner decision |
| BG4 | **The Realtime server version is old.** The self-hosted image is `supabase/realtime:v2.76.5`. The send-only path needs v2.97.0 or later, which forced the join-request redesign in Unit 3.1, and the Spike 2.1 Realtime load test hit an unresolved JWT signature error | `packages/zip_supabase/docker-compose.yml`; `construction/plans/signaling-channel-privacy-functional-design-plan.md`; `spike-2.1-report.md` | Unit 12: choose the hosted Realtime version deliberately and re-run the signaling tests against it |
| BG5 | **Coturn cannot write its configured log file.** It falls back to `/var/tmp` (payload-free, so a diagnosability defect, not a privacy one) | `phase2-build-and-test.md` §5.1 | Unit 12, before the hosted relay is relied on |
| BG6 | **Windows OAuth redirect registration and the Linux GTK patch** are not done. Not needed for the macOS alpha | `aidlc-state.md` Backlog ("Windows/Linux OAuth redirect registration incomplete") | Unassigned: Windows and Linux distribution |

**Not a Phase 2 gap**: the opt-in server relay ("Allow server relay", warning text, encrypted payloads) was moved to Phase 3 by Phase 2 clarification Q3:C (`inception/requirements/phase2-requirements.md`). `docs/03-roadmap.md` still lists it under Phase 2; that is documentation drift for #72.

**Not needed for the first end-to-end experience**: production VPS and backups (Phase 6), alerting, accounts and encryption (Phase 3), premium URLs (Phase 4).

**Order** (Unit 16 Q1 = A): Unit 16 (macOS distribution), then Unit 9, then Unit 12, then Unit 13 (the Alpha 2 gate, where a phone views a live Mac session). BG3 and BG6 have no unit yet.

---

## Construction Stage Summary

| Unit | FD | NFR-R | NFR-D | ID | CG | Gate |
|---|---|---|---|---|---|---|
| Spike 2.1 / 2.2 / 2.3 | — | — | — | — | report | — |
| 1 Prototypes | — | — | — | — | yes | Human review (per prototype) |
| 2 Auth | yes (SR-01) | yes | yes | — | yes | SR-01 before CG |
| 3 Identity + Signaling | yes (SR-02) | yes | yes | yes | yes | SR-02 before CG |
| 4 Coturn | — | yes | yes | yes (SR-03) | yes | SR-03 before CG |
| 5 Transport + Output + Capacity | yes | yes | yes | — | yes | — |
| 6 ZB Broadcast UI | yes | yes | yes | — | yes | — |
| 7 ZC Viewer | yes | yes | yes | — | yes | — |
| 8 External Display | yes | yes | yes | yes | yes | Dependency record (SECURITY-10) |
| 8.1 Pop-out (PiP) | yes | yes | yes | yes | yes | `window_manager` dependency record (SECURITY-10) before CG; spans both apps |
| 9 Integration | Build and Test + Documentation Refinement | | | | | Exit criteria |
| 10 Mobile Platform Readiness | yes (G10, added 2026-10-25) | yes | — | — | yes | OQ-MA-1 answered before NFR-R approval; emulator and physical-device pass |
| 11 Internal Alpha Distribution | — | yes | — | yes | yes | Alpha 1: install from both test tracks and complete a session |
| 12 Staging Backend | — | yes | — | yes (SR-05) | yes | SR-05 before CG; runs after Unit 9 |
| 13 Mobile Viewer Verification | — | yes | — | — | yes, then Build and Test | Alpha 2: a tester on each platform views a live session; runs after Unit 9 |
| 14 Automated Test Suite (Tier A approved 2026-12-06; Tier B proposed) | yes | yes | yes | yes | yes, then Build and Test | `patrol`/`patrol_cli` + audio-playback dependency record (SECURITY-10) before CG; a Tier B test counts as passing only when it has run on the device, a Tier A test only when green in CI on the platform it claims |
| 15 Local-Model Speech Engine (approved 2026-12-06) | yes | yes | yes | yes (model distribution) | yes, then Build and Test | Measurement spike before NFR-R approval (Q3); `sherpa_onnx`/`record` upgrade records (SECURITY-10) before CG; model files SHA-256-verified; physical pass on the Pixel 6, iPhone 11 Pro and this Mac |
| 16 macOS Distribution (approved 2026-12-11) | — | yes | — | yes (Apple setup, runbook) | yes (release-build audit first), then Build and Test | Zip Broadcast alpha: install from TestFlight and a real-speech session covering the Unit 15 "not verified" list |
