# Handoff: NFR Requirements -> Infrastructure Design
**Unit**: internal-alpha-distribution (Unit 11)
**Date**: 2026-10-31

## Decisions Made
- New store listings for `app.zipcaptions.captions`, internal tracks only. Android first; iOS at the end of the unit.
- No signed `.ipa` or `.aab` is ever public. Both upload from the job that built them; the first Android bundle is uploaded by hand once (NFR-U11-REL-03, to confirm at approval).
- Android: Play App Signing plus an upload key; `minSdk 33`; a release manifest allow-list check; upload through the Play Developer API with `curl`.
- iOS: manual signing with a temporary keychain; Xcode 26 or later; `altool` with a Developer-role team API key.
- `release.yml`: `workflow_dispatch` only, Environment `alpha` with approval, limited to `develop` and `release/*`. Secrets on the Environment.
- No new dependencies. Flutter `3.41.7`, explicit runner labels, actions pinned by SHA in `release.yml`.
- Settings gets one "Privacy policy" link to `https://www.zipsolutions.org/privacy` (no terms link).

## Key Entities / Components
| Name | Type | Constraint for Next Stage |
|---|---|---|
| `.github/workflows/release.yml` | new workflow | No `pull_request` triggers; Environment `alpha`; fails closed; cleanup in an `always()` step |
| `android/app/build.gradle.kts` | release `signingConfig` | Read from a `$RUNNER_TEMP` properties file; no debug-key fallback; `minSdk = 33` |
| Merged release manifest | build output | Allow-list in NFR-U11-AND-04 |
| `alpha` Environment secrets | GitHub | Names defined at Infrastructure Design; values entered only by James Petersen |
| Settings "Privacy policy" row | `zip_captions` UI | `app_en.arb` plus a `ZcStrings` getter; check whether opening a URL needs a new package |

## Constraints
- Cite the platform documentation for every lane step (NFR-U11-P-01). Never write store, signing or Actions steps from memory.
- No secret in the repository, a log, a prompt or an artifact. The setup checklist for James Petersen contains commands without values.
- Device QA is through the app's own flows, on store-installed builds; Pixel 6 `25071FDF600953`.
- Separation of duties is a documented one-maintainer exception (REL-09).

## Open Questions for Next Stage
- Play API authentication without a long-lived key: is it possible on a hosted runner without a new dependency? (source: REL-02)
- Which runner image label provides Xcode 26 or later? (source: IOS-02)
- Does the existing CI move from Flutter `3.38.7` to `3.41.7`, and from `*-latest` labels? (source: REL-05)
- The service account's exact Play Console permissions for releasing to the internal track (source: REL-02)
- How the Settings link opens the browser within the approved dependency list (source: tech-stack decisions)
