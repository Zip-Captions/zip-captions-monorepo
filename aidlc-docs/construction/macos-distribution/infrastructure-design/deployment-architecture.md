# Deployment Architecture: Unit 16, macOS Distribution (Zip Broadcast Alpha)

**Date**: 2026-12-13, revised the same day after the adversarial review. Built locally and uploaded by hand (NFR-U16-P-03, P-08, Amendments 1 and 2). The upload follows the revised Question 7, answer A.

## 1. Development loop (before a PR)

```
 AI session or James Petersen, development Mac (no ZB_GUARD_* variable set)
   melos run analyze ; melos run test
   bash tool/test/check_macos_release_test.sh          (guard tests, fixtures only)
   bash tool/check_macos_release_source.sh --debug-only
       -> "GUARD-01 debug-only passed (2 checks)"     (Debug and Profile team-free)
   flutter test integration_test/app_test.dart -d macos
       Debug build, ad hoc, no team (Amendment 1)
   bash tool/check_macos_release_source.sh
       -> "GUARD-01 passed (14 checks)"               (fails until the team is set)
   -- or all of it, in that order: tool/prerelease_tests.sh macos
        |
        v
 PR to develop: the gate summary goes in the description; the oh-review label is added
```

No AI session runs `flutter run -d macos`, `flutter build macos`, or anything that uses a team or signing identity.

## 2. Release path (James Petersen only)

```
 Build Mac (Xcode 26+, signed in to the team; Runner Release has the team)
 |  0. preconditions (first upload: EXP determination exists)               |
 |  1. git status clean; note branch and SHA                                |
 |  2. flutter --version == 3.47.9                                          |
 |  3. Dependabot alerts + Flutter/Dart advisories                          |
 |  4. tool/prerelease_tests.sh macos  -> "GUARD-01 passed (14 checks)"     |
 |  5. N = last Zip Broadcast row + 1 (first: 1)                            |
 |  6. flutter clean ; flutter build macos --build-name 0.1.0 --build-number N
 |  7. git status still clean                                               |
 |  8. Xcode: Product > Archive                                             |
 |  9. Distribute App > Custom > App Store Connect > export (no upload)     |
 |       internal testing only ON, manage build number OFF, auto signing    |
 |       -> packages/zip_broadcast/build/macos-export/N/   (gitignored)     |
 | 10. tool/check_macos_signed_app.sh <exported .app> N                     |
 |       -> exactly "GUARD-02 passed (9 checks)"                            |
 | ---------------- nothing has been sent to Apple above this line -------- |
 | 11. Organizer: Validate App (same archive)                               |
 | 12. Distribute App > Custom > App Store Connect > upload (same options) |
 +--------------------------------------------------------------------------+
        |  HTTPS, owner's account
        v
 App Store Connect, app "Zip Broadcast" (macOS)
   processing -> no "Invalid Binary", "Missing Compliance" or
   "Not Available for Testing"; build number shown == N
        |
        v
 TestFlight internal group -> TestFlight for Mac, clean account -> gate session
                                                    (GATE-01 to 05, REL-02)
        |
        v
 release-log.md row: App "Zip Broadcast", N, SHA, Flutter, gates, GUARD-02, advisories
```

Any failure stops the run. A failure at step 11 restarts at step 6 and may reuse N, because "You can reuse the same build ID until you upload an archive" (P11). After an upload, the next build is N+1.

The trial export in Code Generation runs steps 6 to 10 with N = 1 and stops there (Infrastructure Design section 9).

## 3. Continuous integration (advisory)

```
 PR to develop
   build-verify.yml  build-macos (macos-26):  flutter build macos --debug
                                              guard tests ; GUARD-01   (information)
   desktop-tests.yml macos (macos-26):        flutter test integration_test/app_test.dart -d macos
   no team, no identity, no secrets; permissions contents: read
   red CI does not block when the recorded local gate passed (P-08)
```

## 4. Build numbers

Zip Broadcast's sequence starts at **1** and is independent of Zip Captions' (next 4), because the app record and bundle ID are separate (SIGN-03, C3 A). Mac build strings must increase across all versions (P15). "Manage version and build number" stays off, so the uploaded build string is N, and App Store Connect's number is checked against it. Both apps live in the one `release-log.md`, which gets an App column (Infrastructure Design 5.10).
