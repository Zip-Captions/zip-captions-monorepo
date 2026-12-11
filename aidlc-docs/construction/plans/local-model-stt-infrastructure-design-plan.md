# Infrastructure Design Plan: Unit 15, Local-Model Speech Engine (S-24; #59 + G10)

**Stage**: Construction, Infrastructure Design (Phase 2). Model: Sonnet (Opus for the security-relevant Question 1 if you want a second review).
**Opened**: 2026-12-09, branch `feature/local-model-stt`.
**Inputs**: `nfr-design/handoff-summary.md`, `nfr-design/nfr-design.md` and `logical-components.md`, the Functional Design decisions on hosting and licence, and the repo read below.
**Constraints**: Design only. This unit has no servers and no cloud resources; its "infrastructure" is where the model files come from, the platform permissions and entitlements, the bundled catalog file, and what CI already builds. Artefacts follow the stage's tabular layout.

## Plan checklist

- [x] Step 1. Read the NFR Design handoff and the platform and CI files the open items touch
- [x] Step 2. Check the facts below
- [x] Step 3. Write this plan and its questions
- [x] Step 4. Collect answers (all five answered 2026-12-10; Q5 "Other" resolved by three follow-ups: A, B, B)
- [x] Step 5. Written 2026-12-10 in `construction/local-model-stt/infrastructure-design/`: `infrastructure-specification.md`, `monitoring-design.md`, `cicd-pipeline.md`, `traceability.json`, plus `openhands-model-check-spec.md` (the hand-off issue text)
- [x] Step 6. Security Baseline checked; `handoff-summary.md` written
- [x] Step 7. Completion message and approval gate (2026-12-10)
- [ ] Step 8. On approval, log in `audit.md` and `aidlc-state.md`

## Facts checked for this stage (2026-12-09)

Read from the repo, the network or the release API, not run on a device.

| # | Topic | Finding | Evidence |
|---|---|---|---|
| I1 | **Android network permission** | **Zip Captions' release manifest has no `INTERNET` permission, on purpose** (Unit 10: "no INTERNET and no Bluetooth permission"). Only the debug and profile manifests add it. As built, a release build cannot download the model | `zip_captions/android/app/src/main/AndroidManifest.xml:2-4`, `debug/` and `profile/` manifests |
| I2 | iOS and macOS network | iOS needs no permission to download. Zip Broadcast's macOS entitlements (debug and release) already hold `app-sandbox` and `network.client`, so its download works. Both lack `device.audio-input`; Zip Broadcast's macOS `Info.plist` has no `NSMicrophoneUsageDescription` (as the unit definition said). Zip Captions' iOS `Info.plist` already has the microphone and speech strings | `zip_broadcast/macos/Runner/*.entitlements`, `Info.plist`; `zip_captions/ios/Runner/Info.plist:53-56` |
| I3 | Deployment floors | `sherpa_onnx` 2.0.3 needs iOS 13 and macOS 10.14 (Intel) or 11 (Apple Silicon). Ours are iOS 15.0 and macOS 12.0; Android minSdk 33. No floor change | Spike S6; `project.pbxproj`; `build.gradle` |
| I4 | Hosting | The model is a public GitHub release asset: `k2-fsa/sherpa-onnx`, release `asr-models`, 475,271,763 bytes, SHA-256 published by the release API and matched in the NFR Design measurement. **`cdn.zipcaptions.app`, the host in today's catalog code, does not resolve**: nothing is hosted there (finding F6 confirmed). `zipcaptions.app` itself is live (HTTP 200) | `gh api` release query; `dig`, `curl`; `catalog_constants.dart:11` |
| I5 | CI | `build-verify.yml` already builds `zip_broadcast` on macOS, Linux and Windows, and Zip Captions on Android and iOS, on every PR touching `packages/**`. So "Windows and Linux compiled in CI" (unit definition Q8) needs no new workflow; the new native packages are exercised by the existing jobs. `release-check.yml` builds the Android release | `.github/workflows/` |
| I6 | Licence | OpenMDW-1.1 grants use "without restriction"; the one obligation arises only if we **distribute** the model: keep a copy of the agreement and NVIDIA's notices. Outputs (captions) are unconstrained. Nothing in the licence asks the user to accept anything | `stt-model-survey-2026-12-07-license-and-loading-corrections.md` §1 |
| I7 | Catalog location | Functional Design: one bundled JSON file that the app and a later web page both read | Functional Design Q4 |

---

## Questions

Fill in a letter after each `[Answer]:` tag, or choose "Other" and describe. My recommendation is marked on each.

## Question 1 (security-relevant)
Zip Captions on Android has no `INTERNET` permission today, deliberately (I1). The model download needs it. Adding it changes the app's stated privacy posture, so this is your decision. What do we do?

A) Add `INTERNET` to Zip Captions' **main** (release) Android manifest, with these limits: https only (the download code refuses any other scheme); the download host must be one listed in the bundled catalog (no other host is ever contacted); a network security configuration forbids cleartext traffic and trusts only system certificate authorities; the app has no other network code. Update the manifest comment (BR-U10-32) to say why. Record the new permission in the Play data-safety answers (nothing collected, nothing shared). (Recommended)
B) Do not add the permission. The model is delivered another way, and Zip Captions on Android uses the device recogniser only until a way is chosen. This leaves the unit's goal (#59: local model primary on Android) unmet on Android.
C) Other

[Answer]: A - internet will be required for joining a broadcast as well, so we can add that manifest permission

## Question 2
Where do the model files come from (I4)? The catalog entry will hold a list of download URLs, each with the same pinned size and SHA-256, so adding a mirror later is a data change, not a code change.

A) The **upstream GitHub release asset**, pinned by digest in the bundled catalog. No server, no cost, nothing for us to maintain, and we do not redistribute the model (so I6's obligation does not arise from hosting). Risk: if upstream renames or deletes the asset, downloads fail until an app release or a mirror is added; the availability check in Question 5 is how we would notice. (Recommended)
B) A **project-controlled copy** (for example a release asset in this repo) as the primary URL, with upstream as the second URL. Gives control over availability; we then redistribute the model, so the agreement and NVIDIA's notices must sit beside it and in the app, and a new release must be cut for each model version.
C) Other

[Answer]: A

## Question 3
Does the licence need an explicit acceptance step (carried from Functional Design; I6)?

A) No. The first-run step, the download confirmation and the picker show the licence name and a link to the licence page (Question 4). Using the model needs no acceptance under OpenMDW-1.1, and a tap-through the licence does not ask for would only add friction. If Question 2 later adds a mirror, the notices requirement is met by the page and the in-app licences list. (Recommended)
B) Yes: a checkbox or "I agree" on the download confirmation, recorded as a setting.
C) Other

[Answer]: A

## Question 4
Functional Design said the licence link must go to a page we control. Where does that page live? It carries the OpenMDW-1.1 agreement, NVIDIA's notices and the model's source.

A) A Markdown file in this repository (`docs/licences/nemotron-3.5.md`), linked by its GitHub address on the default branch. Nothing to deploy; under our control; the file is also registered with Flutter's licence list (`LicenseRegistry`) so the app's standard licences screen shows it. The site can mirror it later. (Recommended)
B) A page on `zipcaptions.app`. It is live, but I do not know how the site is built or deployed, so I cannot say what a new page costs.
C) Other

[Answer]: A

## Question 5
If the files come from upstream (Question 2, A), nothing tells us when the asset disappears or changes. Should CI watch for it?

A) Yes: one small workflow, run by hand and weekly, that reads the bundled catalog and checks every download URL still serves the pinned size and, for GitHub release assets, the pinned digest from the release API. A failing run is the alert. Read-only permissions, no secrets, actions pinned by commit SHA, as the other workflows. (Recommended)
B) No. We find out from Build and Test or from users.
C) Other

[Answer]: C - we can spec an automation for openhands to create which will run weekly and can perform that task. We will need to open an issue in the repo with all the requirements to hand off the build to openhands for that specific task.

---

## Follow-up questions (2026-12-10)

Raised by the ambiguity analysis of Question 5 (answered "C": a weekly OpenHands automation instead of a CI workflow, with a repository issue handing the task to OpenHands). Facts from `.agent/openhands-factory.md`: OpenHands is a support agent that may post comments and file issues but never edits files, commits or opens pull requests; only `oh-review` is live today; a weekly documentation-drift station was designed but **not deployed** because of the "one live instance per template" rule.

## Follow-up 1
What should the weekly check do when it finds a problem?

A) File **one issue** in this repository ("Model download check failed") naming each URL and what differed (missing, wrong size, wrong digest), and do nothing when all is well. If an open issue of that title already exists, add a comment to it instead of filing a second. It never edits files or labels. This is within what the factory notes allow for the support agent. (Recommended)
B) Comment on a single long-lived tracking issue every week, pass or fail
C) Other

[Answer]: A

## Follow-up 2
The factory notes say a second scheduled station may not be deployable under the "one live instance per template" rule (that is why the drift audit never went live). I cannot tell from the repository whether this one can run. If it cannot:

A) Fall back to the small GitHub workflow from Question 5 A (manual and weekly, read-only, pinned actions). The design carries both: the spec is the same, only the runner differs. (Recommended)
B) Do not check; rely on Build and Test and user reports until OpenHands can run it
C) Other

[Answer]: B

## Follow-up 3
When do I open the repository issue that hands the task to OpenHands? Opening it publishes text to GitHub, so I will not do it without your go-ahead.

A) I put the issue's full text (requirements, inputs, the exact checks, what it may and may not do) in the Infrastructure Design artefacts as `openhands-model-check-spec.md`, and you tell me when to open it, for example after the unit merges so that the catalog exists. (Recommended)
B) Open it as soon as this stage is approved
C) Other

[Answer]: B
