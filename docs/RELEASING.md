# Releasing — Zip Captions internal alpha

The repeatable per-release runbook for `zip_captions` on Google Play (internal
testing) and TestFlight (internal). It is the cleaned permanent copy of Parts 2 to 4 of
`aidlc-docs/construction/internal-alpha-distribution/infrastructure-design/release-setup-checklist.md`.

**This file names files, variables and settings, and never their values.** Nobody types a
password, a key, a team ID or a keystore path that reveals a secret into an AI session, a
commit, an issue or a log. The upload keystore, its properties file, and every store
credential live outside the repository working tree and are created and held only by the
maintainer.

One-time setup (the upload key and its properties file, the Play Console app and tester
list, the Apple Developer bundle ID and App Store Connect record) is recorded in Part 1 of
the checklist above and is not repeated here. This file is the lane you re-run for each
new build.

## Standing rules

- **No signed build is ever public.** A signed `.aab` or `.ipa` is never a workflow
  artifact, a release asset or a committed file (NFR-U11-P-02). The signed bundle stays on
  the build Mac in the gitignored `build/` folder and reaches testers only through the
  store. Never commit it, never attach it to a GitHub release or issue, never send it
  anywhere else.
- **No secret in the repository, a log, a prompt or an artifact** (NFR-U11-P-03).
- **Internal testers only** — Play Internal Testing and TestFlight internal testing, no
  other track (NFR-U11-P-04).
- Stop at the first failure; nothing is uploaded after a failed step.
- The release signing guard and the release manifest guard fail the build and name a
  variable, a key or a permission — never a value. A release build without the signing
  inputs fails; it never signs with a debug key.

Run from the repository root unless a step says otherwise.

## Build number

N is the last build number recorded in
`aidlc-docs/construction/internal-alpha-distribution/infrastructure-design/release-log.md`,
plus 1 — or 1 for the very first build. The two stores share one increasing sequence, so a
build number is never reused. Record the row in the release log after a successful upload
(steps below).

## Per-release runbook (Android)

1. **Commit state**: `git status` shows no modified tracked files, apart from
   `opencode.json` (a local tool setting that is never committed and is not part of the
   build). Write down the branch and `git rev-parse HEAD`.
2. **Toolchain**: `flutter --version` reports the pin — Flutter `3.47.9`, the same value as
   `FLUTTER_VERSION` in `.github/workflows/ci.yml` and `build-verify.yml`.
3. **Advisories**:
   - The repository's Security tab shows no open Dependabot alert that affects
     `zip_captions`, or you assess each open alert in the release-log row.
   - Check the `flutter/flutter` and `dart-lang/sdk` security advisories for anything newer
     than the last log row.
4. **Gates**: `melos run analyze`, then `melos run test`. Both pass.
5. **Build number**: N from the rule above.
6. **Build**: in `packages/zip_captions`, with `ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES` set in
   that Terminal window only to the absolute path of the upload-key properties file (the
   file holds the four Flutter-documented keys — `storePassword`, `keyPassword`, `keyAlias`
   and `storeFile` — and is never placed inside the repository or a shell profile):

   ```bash
   flutter build appbundle --release --build-name 0.1.0 --build-number N
   ```

   The version name (`0.1.0`) comes from `pubspec.yaml`. The bundle is written to
   `build/app/outputs/bundle/release/` and stays on this Mac.
7. **Upload**: Play Console > Test and release > Testing > Internal testing > create a
   release, upload the bundle, add short release notes, then review and roll out.
8. **Log**: add a row to `release-log.md`.
9. **Clean-up** (optional): once Play shows the release, you may delete the local bundle.

## Per-release runbook (iOS)

The iOS prerequisites are pre-staged in the project files, so Automatic signing has a team
and the export-compliance answer ships in the build: `DEVELOPMENT_TEAM` is set for the
`Runner` target in `packages/zip_captions/ios/Runner.xcodeproj/project.pbxproj`, and
`ITSAppUsesNonExemptEncryption` is set in `packages/zip_captions/ios/Runner/Info.plist`.
None of this is a signing step — the values are the maintainer's, held in his accounts, and
no signed build is produced by any workflow.

1. Steps 1 to 5 as in the Android runbook above.
2. In `packages/zip_captions`:

   ```bash
   flutter build ipa --release --build-name 0.1.0 --build-number N
   ```

3. Open the archive from `build/ios/archive/` in Xcode, choose **Validate App**, then
   **Distribute App** to App Store Connect. Or drag the `.ipa` from `build/ios/ipa/` into
   Transporter.
4. In App Store Connect, confirm the export-compliance answer took for the build — with
   `ITSAppUsesNonExemptEncryption` in the build it should already be answered, so verify
   rather than answer — then add it to the internal group.
5. Add a row to `release-log.md`.

## After upload

Both stores install from the tester link only. A tester reports the device model and OS
version, the build number shown by Play or TestFlight, whether captions appeared, whether a
recognised-text session ran in the chosen locale, and any error message seen. They never
paste or quote recognised text, and send no screenshot that shows transcript text.
