# Release Log: zip_captions internal alpha

One row per store upload (`release-setup-checklist.md`, Part 2 step 8). The build numbers are one shared sequence for both stores, starting at 1. Record no tester identities, no transcript text and no secret.

| Date | Branch | Commit | Version | Store / track | Flutter | Gates | Advisories | Notes |
|---|---|---|---|---|---|---|---|---|
| 2026-11-01 | `feature/internal-alpha-distribution` | `1c4d596` | 0.1.0 (1) | Google Play / Internal testing | 3.47.9 (`c197ca5199`) | analyze clean ×3; tests zip_core 1326 passed, 5 skipped; zip_captions 447; zip_broadcast 195 | Dependabot: none open. Flutter and Dart: only GHSA-frr6-h895-5pxp, fixed by the pin | First upload (the package name is now fixed). Play App Signing, Google-generated key. The review showed no warnings. Bundle 120.2 MB. Build warnings: Gradle 8.14, AGP 8.11.1 and Kotlin 2.2.20 "support will soon be dropped" (Backlog); a CupertinoIcons font reference from a dependency (not used on Android) |
