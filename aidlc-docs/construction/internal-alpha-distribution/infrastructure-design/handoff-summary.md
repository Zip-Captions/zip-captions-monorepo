# Handoff: Infrastructure Design -> Code Generation
**Unit**: internal-alpha-distribution (Unit 11)
**Date**: 2026-10-31

## Decisions Made
- Alpha 1 is built, signed and uploaded by hand on James Petersen's Mac (NFR Amendment 1). There is no `release.yml` in Unit 11. Release CI/CD is a Backlog item, picked up once there are users.
- `url_launcher` `6.3.2` is approved as a direct dependency, for the Settings "Privacy policy" link.
- The existing CI moves to the Flutter pin and to `ubuntu-24.04`, `macos-26` and `windows-2025`.
- `.github/dependabot.yml` gets weekly `github-actions` updates targeting `develop`. James Petersen enables the dependency graph and alerts; security-update PRs stay off.
- The later CI lane authenticates to Play with `google-github-actions/auth` through a service account.
- Build numbers are one shared, hand-incremented sequence, recorded in `release-log.md`.

## Key Entities / Components
| Name | Type | Constraint for Next Stage |
|---|---|---|
| `android/app/build.gradle.kts` | Gradle | `minSdk = 33`. Release signing comes only from `ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES`, with no debug fallback. It fails closed only when a release packaging task runs, and the message names the variable or key, never a value. |
| Manifest guard | Gradle check | Runs on the release variant's merged manifest, obtained through the AGP variant API (check the AGP docs for this repo's version). The allow-list is NFR-U11-AND-04. |
| Settings "Privacy policy" row | `zip_captions` UI | The `app_en.arb` string plus a `ZcStrings` getter. External browser mode. An injected launcher seam, so the widget tests can check it. |
| `ci.yml`, `build-verify.yml` | CI | Only the `FLUTTER_VERSION` and `runs-on` lines change |
| `.github/dependabot.yml` | new | Re-check `target-branch` in the options reference |
| `release-log.md` | aidlc record | Created empty; rows are added at release time |

## Constraints
- No AI session reads, prints or edits the upload keystore or its properties file, or asks for their contents.
- No signed build leaves `build/` on the Mac except by store upload.
- Cite the platform documentation for each Gradle, CI and plugin step (NFR-U11-P-01).
- Android first; the iOS steps (team ID choice, export-compliance key, the iOS build) come at the end of the unit.
- Device QA uses store-installed builds and the app's own flows, on the Pixel 6 `25071FDF600953`.

## Flutter pin (decided 2026-10-31)
- **Flutter `3.47.9`** for the whole monorepo, the local builds and CI, because of security advisory GHSA-frr6-h895-5pxp.
  - The upgrade is the **first** Code Generation step group. It covers the breaking changes for 3.44 and 3.47 (docs-mcp `flutter-breaking-changes`), checks the built-in Kotlin migration against AGP 8.11.1, Kotlin 2.2.20 and Gradle 8.14, makes minimal lock-file changes, and runs all gates.
  - Then the Unit 10 Android device passes are repeated on the Pixel 6 before the first upload.
  - James Petersen switches the local SDK checkout.

## Reference material indexed in docs-mcp (2026-10-31)
Search these with `search_docs`, not from memory:

| Library | Covers |
|---|---|
| `flutter-deployment` (3.47) | Flutter's Android and iOS release guides |
| `flutter-breaking-changes` (3.47) | The breaking changes for the upgrade from 3.41.7 |
| `flutter-release-notes` (3.47) | The release notes for the upgrade from 3.41.7 |
| `android-app-publishing` | App signing, upload bundle, versioning |
| `android-gradle-plugin-extend` | The variant API, merged manifests, the built-in Kotlin migration |
| `url_launcher` (6.3.2) | The approved Settings link package |
| `google-play-console-help` | Internal testing and releases |
| `google-play-developer-api` | For the later CI lane |
| `google-github-actions-auth` (3) | For the later CI lane |
| `app-store-connect-help` | The iOS step: upload, TestFlight, export compliance |
| `github-dependabot` | Dependabot |
| `github-supply-chain-security` | The dependency graph and SBOM |
| `github-secret-scanning` | Secret scanning and push protection |
| `dart-sdk-security-advisories` | GHSA-frr6-h895-5pxp |

The existing `github actions` library covers workflow syntax.

## Open Questions for Next Stage
- The iOS team ID: commit `DEVELOPMENT_TEAM` or use a local untracked setting. Asked at the iOS step.
