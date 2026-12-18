# Release Setup Checklist and Build Mac Runbook: Unit 16 (Zip Broadcast, macOS)

**For**: James Petersen. **Date**: 2026-12-13, revised the same day after the adversarial review.
**Rule**: this file names settings, files and screens, never values. Nobody types a password, an Apple ID, a certificate, a key or a profile into an AI session, a commit, an issue or a log. No AI session runs any step marked "you" (NFR-U16-P-03).
**How it is used**: the steps are given one at a time in the session, and each waits for your result. At Documentation Refinement a cleaned copy moves to `docs/RELEASING.md`, with per-change approval.

---

## Part 1. One-time Apple setup

**Prerequisite**: Code Generation has changed the bundle ID to `app.zipcaptions.broadcast` in the working tree (SIGN-01: before registration).

1. [ ] **Register the App ID** (you). Certificates, Identifiers & Profiles > Identifiers > (+) > App IDs > App. Enter a description, choose **Explicit App ID** with bundle ID `app.zipcaptions.broadcast`, add no extra capabilities, then Register. Source: Account Help, "Register an App ID" (plan P2). Required role: Account Holder or Admin.
2. [ ] **Create the app record** (you). App Store Connect > Apps > (+) > **New App**. Platform **macOS** only; name **Zip Broadcast** (Q8 A); your primary language; bundle ID `app.zipcaptions.broadcast`; an SKU of your choosing (not recorded here); user access as you prefer. Do **not** use "Add Platform" on the Zip Captions record: that would share its bundle ID (plan P1; NFR Amendment 2). Source: App Store Connect Help, "Add a new app".
3. [ ] **Check the Xcode account** (you). Xcode > Settings > Accounts shows your team with no warning. This was done in Unit 11; just confirm it.
4. [ ] **Set the team and identity for Release only** (you; Q5 A, Amendment 2). Open `packages/zip_broadcast/macos/Runner.xcworkspace` and select the Runner target > **Build Settings** > All. Choose Editor > Show Setting Names.
   - Open the disclosure triangle of `DEVELOPMENT_TEAM` and set your team on the **Release** row only.
   - Open the disclosure triangle of `CODE_SIGN_IDENTITY` and, on the **Release** row only, choose from Xcode's menu an identity that is not "Sign to Run Locally" or `-`.
   - Leave the Debug and Profile rows as they are. Leave `CODE_SIGN_STYLE` as Automatic.
   - Close Xcode and tell me it is done, and what Xcode showed (any prompt or warning, no values). I read the `project.pbxproj` diff, and GUARD-01 checks it.

   Source: "Configuring the build settings of a target" (plan P16: per-configuration values through the disclosure triangle). The Team pop-up in Signing & Capabilities (P15) sets no per-configuration value, so it is not used here. Xcode creates the signing assets when you export or upload (P15); you don't create or download any yourself.
5. [ ] **Trial export** (you; Code Generation, before the Unit 16 PR merges). Part 2 steps 6 to 10 with N = 1, **no upload**. Tell me, without values, what each step showed and the GUARD-02 output. Infrastructure Design section 9 lists what is recorded.
6. [ ] **Create the internal group** (you). App Store Connect > the Zip Broadcast app > TestFlight > (+) next to Internal Testing. Name the group, optionally tick "Enable automatic distribution", then Invite Testers and add yourself. Source: App Store Connect Help, "Add internal testers" (plan P5).
7. [-] **Prepare the gate account (optional since NFR Amendment 4, 2026-12-15; not done)** (you; REL-02, Amendment 2). On the gate Mac, a macOS user account that has never run Zip Broadcast under `app.zipcaptions.broadcast` (a new account, or another Mac). Install TestFlight there from the Mac App Store. Source: "TestFlight overview" (plan P3).

## Part 2. Per-release runbook (macOS)

Run from the repository root unless a step says otherwise, in a new Terminal window. Stop at the first failure. Nothing is sent to Apple before step 11.

0. **Preconditions**: Part 1 is done. Before the **first** upload: the EXP audit record and your determination exist (EXP-05), and `EXPORT_KEY_STATE` in `tool/macos_release_policy.sh` matches it.
1. **Commit state**: `git status` shows no modified tracked files. Write down the branch and `git rev-parse HEAD`.
2. **Toolchain**: `flutter --version` reports 3.47.9, the `FLUTTER_VERSION` in the workflows.
3. **Advisories**: no open Dependabot alert affecting `zip_broadcast` or `zip_core`, or each open alert is assessed in the log row. Check the `flutter/flutter` and `dart-lang/sdk` security advisories for anything newer than the last row (SUP-01).
4. **Gate** (by hand; Amendment 1): `tool/prerelease_tests.sh macos`. Its summary must end with `GUARD-01 passed (14 checks)`. Copy the summary into the log row's Gates column.
5. **Build number**: N is the last **Zip Broadcast** build number in `release-log.md` plus 1, or 1 for the first build (SIGN-03). Mac build strings must increase across all versions (plan P15).
6. **Build**: in `packages/zip_broadcast`, run `flutter clean`, then `flutter build macos --build-name 0.1.0 --build-number N`. Source: plan P11 and R9. If it fails on signing, stop and tell me what it showed (no values).
7. **Tree check again**: from the repository root, `git status` still shows no modified tracked file. If the build changed one, stop.
8. **Archive**: `open packages/zip_broadcast/macos/Runner.xcworkspace`, then **Product > Archive** (P11).
9. **Export, no upload**: in the Organizer, select the archive > **Distribute App** > **Custom** > Distribute > **App Store Connect** > Next, then choose **export** (not upload) (P14). Options:
   - "TestFlight internal testing only": **on**;
   - "Manage version and build number": **off**;
   - "Upload your app's symbols": your choice, recorded in the log row;
   - signing: **Automatically manage signing**.

   Click **Export** in the last sheet and save into `packages/zip_broadcast/build/macos-export/N/`. Only that folder: it is gitignored, and a folder elsewhere is not.
10. **Exported-app guard** (GUARD-02), from the repository root:
    - If the export is an installer package, first run `pkgutil --expand-full <package> packages/zip_broadcast/build/macos-export/N/expanded` and use the `.app` inside it.
    - Then run `bash tool/check_macos_signed_app.sh <path to the exported .app> N`.
    - The last line must be exactly `GUARD-02 passed (9 checks)`. Anything else stops the release, including any `FAIL` line, a "test doubles" line or a stderr marker.
    - The output names keys and files, never values, so you may paste it into a session.
11. **Validate**: in the Organizer, select the same archive and click **Validate App** (P9).
    - If it asks for `NSCameraUsageDescription` or `NSSpeechRecognitionUsageDescription`, stop: PLIST-03 applies, and the case is recorded as a delivery note.
    - If it asks for the Hardened Runtime or notarisation, stop and ask (SIGN-06, Q9 A).
    - After a fix, start again at step 6. N may be reused until an upload succeeds (P11).
12. **Upload**: same archive > **Distribute App** > **Custom** > App Store Connect > choose **upload**, with exactly the options of step 9, and click **Upload** in the last sheet (P14). This is a second signing of the same archive, not the exported file (recorded gap, revised Q7 A).
13. **App Store Connect**: when processing ends, the build must not show "Invalid Binary", "Missing Compliance" or "Not Available for Testing" (P4), and the build number it shows must be N.
    - Until PLIST-02 is committed, answer the export-compliance question per the EXP determination.
    - Add the build to the internal group, unless automatic distribution did so.
14. **Log**: add a row to `internal-alpha-distribution/infrastructure-design/release-log.md`: App **Zip Broadcast**, store/track "App Store Connect / TestFlight internal group", N and the build number App Store Connect shows, the SHA, Flutter, the gate summary, the GUARD-02 line, the symbols choice, the advisory result and any delivery notes.
15. **Clean-up** (optional): once TestFlight shows the build, you may delete `build/macos-export/N/`. Never attach, share or commit anything from it (P-02).

## Part 3. Tester script

The tester installs only through TestFlight for Mac, in an account that has never run Zip Broadcast (Part 1 step 7), and uses only the app's own screens. They report:
- the Mac model and macOS version;
- the build number TestFlight shows;
- whether the microphone was asked for once, and whether captions appeared;
- whether the settings were kept after quitting and relaunching;
- any error message.

They never paste or quote recognised text, and send no screenshot that shows transcript text. The alpha gate itself (GATE-01 to 05, REL-02) is recorded in an evidence file under `construction/macos-distribution/`.
