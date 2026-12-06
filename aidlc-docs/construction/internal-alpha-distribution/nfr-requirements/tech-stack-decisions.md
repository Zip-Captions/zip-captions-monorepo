# Tech Stack Decisions: Unit 11, Internal Alpha Distribution

**Date**: 2026-10-31. No new dependencies (NFR-U11-P-05).

**Amended 2026-10-31** (`nfr-requirements.md`, Amendment 1): Alpha 1 is built and uploaded locally. The rows for release automation, Android upload, Android API auth, iOS signing and iOS upload, and the CI half of versioning and supply chain, now describe the Backlog item "Release CI/CD". The rows marked "amended" or "Amendment 1" at the end of the table apply to Unit 11.

| Area | Decision | Rejected | Why |
|---|---|---|---|
| Release automation | GitHub Actions `release.yml`: `workflow_dispatch` only, Environment `alpha` with approval | fastlane (`supply`, `pilot`, `match`); a self-hosted runner | No new dependency (Q16). The repository is public, so a self-hosted runner is avoided (the Unit 14 precedent). |
| Android signing | Play App Signing (Google-generated app-signing key) plus our upload key | A self-managed app-signing key | Google can reset a lost upload key, but not a self-managed app-signing key (P4) |
| Android build | `flutter build appbundle`, R8 on, no obfuscation | APKs; `--obfuscate` | Play prefers bundles. FOSS, and no crash reporting to symbolicate (Q15). |
| Android upload | Play Developer API (`edits` and `edits.bundles.upload`) over `curl`, from the job; the first upload by hand in Play Console | A workflow artifact plus manual upload; a third-party upload action | No public signed build (P-02), no new dependency. The API needs one existing upload (Edits overview). |
| Android API auth | Without a long-lived key if the documentation and the hosted runner's tools allow it; otherwise a service-account key as an `alpha` Environment secret. Decided at Infrastructure Design. | A repository-level secret | Least privilege and short-lived credentials (SECURITY-06, 12) |
| iOS signing | Manual: Distribution `.p12` plus App Store profile, a temporary keychain with `security`, `flutter build ipa --export-options-plist` | `match`; signing on James Petersen's Mac | GitHub's documented pattern (P11), no new dependency (Q4) |
| iOS upload | `xcrun altool --upload-app` with a team API key, Developer role | Transporter by hand; a public `.ipa` artifact | DPLA 7.6 (P-02). Developer is the lowest role that can upload. |
| Versioning | `pubspec.yaml` version name, `github.run_number` build number | Hand-edited build numbers | Unique and increasing on both stores (Q7) |
| Toolchain pinning | Flutter `3.41.7` (the version that passed device QA); explicit runner labels; actions pinned by SHA in `release.yml` | `*-latest` labels; CI's current `3.38.7` | SECURITY-10. Build what was tested. |
| Supply chain | Dependabot alerts (a repository setting); an SPDX SBOM from the dependency-graph REST API on each release run | `osv-scanner`; SBOM-generator actions | GitHub-native, no new dependency (SECURITY-10) |
| In-app privacy link (amended) | `url_launcher` `6.3.2` as a direct dependency (approved, Q2 of the Infrastructure Design plan) | A platform channel | Maintained by the Flutter team, and already in the lock file through another package |
| Alpha 1 build and upload (Amendment 1) | Local build on James Petersen's Mac; manual upload in Play Console and from Xcode | `release.yml` in Unit 11 | Get Alpha 1 out as soon as feasible; CI/CD once there are users |
| Later CI auth to Play (Amendment 1) | `google-github-actions/auth`, through a service account | `curl` token exchange; JSON key | James Petersen's choice (Q1 B) for an action from Google's GitHub organisation over custom code. Not used in Unit 11. |
| Code generation on Dart 3.13 (Amendment 2) | Riverpod 3 (`flutter_riverpod` 3.4, `riverpod_generator` 4.0.9), `freezed` 4, `json_serializable` 6.15, `build_runner` 2.17.0, `drift` 2.35, `sqlite3` 3 on analyzer 14; retry off and provider names kept | Defer and ship with the generator broken; a hand-written provider; staying on Flutter 3.41.7 | James Petersen's choice (2026-11-01). The 2.x stack has no release for Dart 3.13, and the 3.41 line has advisory GHSA-frr6-h895-5pxp. |
| SQLite native library (Amendment 2) | `sqlite3` 3's build hook with its default prebuilt, hash-checked binaries | `sqlite3_flutter_libs` (end of life with `sqlite3` 3); compiling SQLite from source in the hook | The package's documented default. Its supply-chain section covers provenance. |
| In-app privacy link (original) | One Settings row that opens `https://www.zipsolutions.org/privacy` in the system browser | A terms link; an in-app web view | Play asks for an in-app link (P3); neither store needs terms (Clarification 2). Infrastructure Design checks whether opening a URL needs a package already in the tree, or a new one, which would need approval. |
