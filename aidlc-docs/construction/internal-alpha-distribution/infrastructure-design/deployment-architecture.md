# Deployment Architecture: Unit 11, Internal Alpha Distribution

**Date**: 2026-10-31. Alpha 1 is built locally and uploaded by hand (`nfr-requirements.md`, Amendment 1).

## 1. Android release path (built first)

```
 Unit 11 work committed (commit-before-PR rule)
        |
        v
 James Petersen's Mac -----------------------------------------------+
 | 1. git status: no modified tracked files; note the commit SHA      |
 | 2. flutter --version == the pin                                    |
 | 3. Dependabot alerts + Flutter/Dart advisories checked             |
 | 4. melos run analyze ; melos run test                              |
 | 5. ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES=<path outside the repo>      |
 |    flutter build appbundle --build-name 0.1.0 --build-number N     |
 |      - signing guard: fails without complete upload-key inputs     |
 |      - manifest guard: fails on any permission off the allow-list  |
 |    -> build/app/outputs/bundle/release/*.aab (gitignored, local)   |
 +--------------------------------------------------------------------+
        |  manual upload in Play Console (HTTPS, James Petersen's account)
        v
 Google Play: Internal testing track
 | upload key verified -> re-signed with the Play App Signing key     |
 | available to the internal tester list within minutes (I14)         |
        |
        v
 Testers (up to 100, opt-in link) -- Pixel 6 25071FDF600953 gate session
        |
        v
 release-log.md row: date, branch, SHA, 0.1.0+N, Play internal, Flutter
 version, gates and advisory results
```

If a gate fails at any step, the run stops: no build, or no upload. A fix is a new commit and the next build number.

## 2. iOS release path (end of unit)

```
 James Petersen's Mac (Xcode 26+, Automatic signing, his team)
   same steps 1-4
   flutter build ipa --build-name 0.1.0 --build-number N
   -> build/ios/archive/*.xcarchive, build/ios/ipa/*.ipa (gitignored, local)
        |  Xcode Organizer: Validate App -> Distribute App   (or Transporter)
        v
 App Store Connect: processing -> export compliance answered (IOS-04)
        |
        v
 TestFlight internal group -> James Petersen's iPhone gate session
   (recorded as pending if no device by the end of the unit, IOS-05)
        |
        v
 release-log.md row
```

## 3. Continuous integration (unchanged role)

```
 PR to develop --> ci.yml, build-verify.yml
                   Flutter pin, ubuntu-24.04 / macos-26 / windows-2025
                   analyze, tests, debug and unsigned builds only
                   no secrets, no signing, no upload

 weekly --> Dependabot version updates (github-actions) --> PR to develop
 always --> dependency graph + Dependabot alerts --> notification to maintainers
```

## 4. Build-number continuity

There is one sequence, shared by both stores, starting at **1**: the next number is the last row in `release-log.md` plus 1. Play needs each `versionCode` to be greater than the last one, and App Store Connect needs a unique build number for each upload (Flutter guides, I12 and I13). Using the same number on both stores for the same commit makes a report traceable to one commit. The future CI lane starts above the last logged number.

## 5. Later: Release CI/CD (Backlog, not built in Unit 11)

```
 workflow_dispatch (develop, release/*) -> Environment "alpha" (approval)
   test gate job -> android job (ubuntu-24.04)       -> ios job (macos-26)
                    google-github-actions/auth (WIF)    Developer-role API key
                    via service account, Play scope     temporary keychain
                    edits API -> internal track         altool -> TestFlight
```

The scope and the trigger for this are recorded in `nfr-requirements.md`, Amendment 1.
