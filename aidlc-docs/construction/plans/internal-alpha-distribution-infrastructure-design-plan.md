# Infrastructure Design Plan: Unit 11, Internal Alpha Distribution

**Stage**: Construction, Infrastructure Design (Phase 2). NFR Requirements approved 2026-10-31.
**Input**: `construction/internal-alpha-distribution/nfr-requirements/handoff-summary.md` and `nfr-requirements.md`.
**Order**: Android first, iOS at the end of the unit.

## Plan checklist

- [x] Step 1. Read the NFR handoff and the open questions
- [x] Step 2. Check the open questions against the documentation (facts I1-I9)
- [x] Step 3. Create this plan, with questions
- [x] Step 4. Answers recorded (one free-text reply, 2026-10-31, mapped below); no follow-up questions. One new finding (I10) goes to the approval gate.
- [x] Step 5. Generate `infrastructure-design.md` and `deployment-architecture.md`, plus the human setup checklist and local release runbook
- [x] Step 6. Write `infrastructure-design/handoff-summary.md`
- [x] Step 7. Present the completion message and stop at the approval gate
- [ ] Step 8. After approval only: log it in `audit.md` and tick Infrastructure Design in `aidlc-state.md`

## Facts checked (2026-10-31)

| # | Fact | Source |
|---|---|---|
| I1 | Hosted runner labels for public repositories include `ubuntu-24.04` and `macos-26` (arm64, M1). `macos-latest` currently points to `macos-26`. | docs.github.com, "GitHub-hosted runners reference" |
| I2 | The `macos-26` image's default Xcode is **26.6** (26.0.1 to 26.6 are installed), which meets App Store Connect's "Xcode 26 or later". It also has `curl`, `jq`, `openssl`, `gpg` and `gh`. | `actions/runner-images`, `macos-26-arm64-Readme.md` (image 20261026) |
| I3 | Google documents Workload Identity Federation for GitHub Actions. Issuer `https://token.actions.githubusercontent.com/`; attribute mapping `google.subject=assertion.sub`; an attribute condition on GitHub claims; service-account impersonation (`roles/iam.workloadIdentityUser`); and the job needs `permissions: id-token: write`. The documented GitHub path uses the `google-github-actions/auth` action. The same exchange (GitHub OIDC token, then STS `v1/token`, then `iamcredentials ... :generateAccessToken`) is documented REST that `curl` can call. The setup asks you to "Verify that billing is enabled" on the Cloud project. | cloud.google.com, "Configure Workload Identity Federation with deployment pipelines" |
| I4 | Play Console app-level permission **"Release apps to testing tracks"**: "Upload draft apps. Create, edit, and roll out releases to testing tracks." It "Does not allow users to publish apps to production". Access can have an expiry date. | support.google.com/googleplay/android-developer/answer/9844686 |
| I5 | Release `status` values: `draft`, `inProgress`, `halted` and `completed`. `completed` means "Its APKs are being served to all users". | Play Developer API, `edits.tracks` |
| I6 | `url_launcher` is in `pubspec.lock` only as a **transitive** dependency. It is not on the approved list (`docs/04-technical-specification.md`). Using it from `zip_captions` makes it a direct dependency. | `pubspec.lock:1621`; tech spec grep |
| I7 | The dependency graph covers `pub` through `pubspec.lock`, and GitHub Actions workflows. But "For GitHub Actions, alerts are only generated for actions that use semantic versioning, not SHA versioning." | docs.github.com, "Dependency graph supported package ecosystems" |
| I8 | CI pins `FLUTTER_VERSION: "3.38.7"` and uses `*-latest` runner labels (`build-verify.yml`, `ci.yml`). Development and the Unit 10 device passes used Flutter `3.41.7`. | `build-verify.yml:27`; `flutter --version` |
| I9 | The first Play upload must go through Play Console before the API can be used (NFR-U11-REL-03, approved as a manual first upload from James Petersen's Mac). | Play Developer API, Edits overview |
| I10 | **Security advisory GHSA-frr6-h895-5pxp (High, 2026-10-23)**: Flutter stable before **3.47.8** trusts eight compromised eMudhra intermediate CAs. That allows TLS man-in-the-middle for `dart:io` connections on **Android, Windows and Linux**. iOS, macOS and web are not affected. The fix is to upgrade and rebuild. Our pinned 3.41.7 is affected. | github.com/dart-lang/sdk/security/advisories/GHSA-frr6-h895-5pxp |
| I11 | `google-github-actions/auth` supports Workload Identity Federation through a service account, with `token_format: access_token` and `access_token_scopes`. Its README says: "This is not an officially supported Google product, and it is not covered by a Google Cloud support contract." It is the path that Google's Cloud documentation uses for GitHub (I3). | `google-github-actions/auth` README |
| I12 | Flutter's Android release guide: an upload keystore made with `keytool` (RSA, 2048, alias `upload`), "keep the keystore file private; don't check it into public source control"; a `key.properties` with `storePassword`, `keyPassword`, `keyAlias` and `storeFile`; a release `signingConfig`. `--build-name` and `--build-number` set `versionName` and `versionCode`. R8 is on by default. The app template's `android/.gitignore` already ignores `key.properties`, `**/*.jks` and `**/*.keystore`. | docs.flutter.dev/deployment/android; `packages/zip_captions/android/.gitignore` |
| I13 | Flutter's iOS release guide: Automatic signing with your team "should be sufficient for most apps"; `flutter build ipa`, with `--build-name` and `--build-number`; upload with Transporter, `xcrun altool`, or Xcode's Validate App and Distribute App on the archive. | docs.flutter.dev/deployment/ios |
| I14 | Play internal testing: "up to 100 testers per app", email lists, a shareable opt-in link; a new bundle "becomes available to testers within minutes"; "First-time app uploads are available immediately to internal testers"; "Once you upload an artifact, the package name for that app is fixed". The release steps themselves are in answer 9859348. | support.google.com/googleplay/android-developer/answer/9845334 |
| I15 | Dependabot for GitHub Actions: `.github/dependabot.yml`, `package-ecosystem: "github-actions"`, `directory: "/"`, `schedule.interval`. Version-update PRs can target another branch with `target-branch`. Security-update PRs always target the default branch (`main`). The `target-branch` wording comes from a summary of the options reference, so Code Generation re-checks it. | docs.github.com, "Keeping your actions up to date with Dependabot"; "Dependabot options reference" |
| I16 | `windows-2025` is a standard runner label for public repositories, and so are `ubuntu-24.04` and `macos-26`. | docs.github.com, "GitHub-hosted runners reference" |

## Answers (James Petersen, 2026-10-31, verbatim)

> "If Google have their own github action that accommodates this requirement, then that's likely to be the most trustworthy and secure approach, especially compared to a raw curl request. Additional dependencies are acceptable to suggest when they're going to offer such an advantage. You can add url_launcher too. Update the existing CI, we can set up dependabot, add a test gate into the release workflow when we have seen our tests actually working, and then we can get the rest of the system configured. For initial alpha, I would actually be fine with an entirely local build and package process, so that we can get an alpha release out as soon as is feasible, then implement the CI/CD once we've got actual users."

| Q | Mapped answer | Effect |
|---|---|---|
| Q1 | **B**, for the later CI lane | `google-github-actions/auth` through a service account (I11) once release CI/CD is built. It is **not used in Unit 11**, because Alpha 1 uploads by hand. |
| Q2 | **A** | `url_launcher` approved as a direct dependency of `zip_captions`, at the locked `6.3.2` |
| Q3 | **A** | `ci.yml` and `build-verify.yml` move to Flutter 3.41.7 and explicit labels (I16) in this unit. I10 asks whether 3.41.7 is the right pin. |
| Q4 | **A** | `.github/dependabot.yml` for `github-actions`, weekly, PRs to `develop`. James Petersen switches on the dependency graph and Dependabot alerts. |
| Q5 | **Deferred** | The workflow test gate comes with the release workflow, "when we have seen our tests actually working". Locally, the runbook runs the same gates before every build. |
| Q6 | **Deferred** | No `release.yml` in Unit 11 |
| Q7 | **Deferred to the iOS step** | The local build uses Automatic signing (I13). Whether the team ID is committed is decided at the iOS step. |
| Q8 | **A** (default; no objection) | The checklist and runbook live in `infrastructure-design/` and move to `docs/` at Documentation Refinement |

**Scope change**: Alpha 1 is built, signed and uploaded **on James Petersen's Mac**, by hand. Release CI/CD becomes a Backlog item, picked up "once we've got actual users". `nfr-requirements.md` records this as Amendment 1.

## Category review (Infrastructure Design rule, Step 3)

| Category | Applies? | Why |
|---|---|---|
| Deployment environment | Yes | GitHub-hosted runners plus the two stores' internal tracks; Q1, Q3, Q8 |
| Compute | Yes | `ubuntu-24.04` (Android) and `macos-26` (iOS) hosted runners; I1, I2 |
| Storage | Limited | No signed-build storage (NFR-U11-P-02). Only the SBOM is kept with a run. Google Cloud holds only the identity pool and a service account. |
| Messaging | N/A | No queues or events. Stores notify by email. |
| Networking | Limited | Outbound HTTPS from the runner to Google and Apple APIs only. No inbound endpoints. |
| Monitoring | Limited | Job logs, the store processing emails, the Play Console activity log and the Google Cloud audit log. There is no service to alert on. |
| Shared infrastructure | Yes | One `alpha` Environment shared by both jobs. A dedicated Google Cloud project (Google's recommendation for identity pools); Q1. |

---

## Questions

Please fill in the letter after each `[Answer]:` tag. My recommendation is marked on each question.

## Question 1 (Play Developer API authentication, I3)
A) **Workload Identity Federation with `curl`, no new dependency.** You create a dedicated Google Cloud project with the Play Developer API, IAM Credentials and STS enabled; Google's setup asks for billing to be enabled (I3). In it you create an identity pool with a GitHub provider, whose attribute condition accepts only `assertion.repository=='Zip-Captions/zip-captions-monorepo' && assertion.environment=='alpha'`, and a service account that only that pool may impersonate. You invite the service account in Play Console with "Release apps to testing tracks" for this app only (I4). The job exchanges its GitHub OIDC token for a short-lived access token scoped to `androidpublisher`, so no long-lived key exists anywhere. (Recommended)
B) The same, but with Google's `google-github-actions/auth` action, pinned by SHA. That is less custom code, but a new GitHub Action needs your approval, which reverses Q16 A for one action.
C) A service-account JSON key as an `alpha` Environment secret. It's simpler to set up, but it is a long-lived key that has to be rotated and could leak.
D) Other (please describe after [Answer]: tag below)

[Answer]:

## Question 2 (the Settings "Privacy policy" link, I6)
A) Approve `url_launcher` as a direct dependency of `zip_captions`, at the version already resolved in `pubspec.lock`. It's maintained by the Flutter team and is already in the tree through another package, so no new code enters the build. A short SECURITY-10 note is recorded. (Recommended)
B) No package: open the URL through a small platform channel in the runner code, Kotlin and Swift.
C) Move the in-app link to the release privacy gate, and only fill in the store fields for Alpha 1. That reverses NFR-U11-PRV-01 for Alpha 1.
D) Other (please describe after [Answer]: tag below)

[Answer]:

## Question 3 (the existing CI, I8)
A) In this unit, move `build-verify.yml` and `ci.yml` to Flutter `3.41.7`, and from `*-latest` to explicit labels (`ubuntu-24.04`, `macos-26`, `windows-2025`), so the analyze and test gates run on the toolchain that ships. (Recommended)
B) Only `release.yml` uses the pinned toolchain; the existing CI is a Backlog item.
C) Other (please describe after [Answer]: tag below)

[Answer]:

## Question 4 (Dependabot, I7)
A) You switch on Dependabot alerts and Dependabot security updates in the repository settings, and the unit adds `.github/dependabot.yml` with **version updates for `github-actions` only**, weekly. That keeps the SHA-pinned actions in `release.yml` current, which matters because alerts don't cover SHA-pinned actions. (Recommended)
B) Alerts and security updates only, with no `dependabot.yml`.
C) As A, plus `pub` version updates.
D) Other (please describe after [Answer]: tag below)

[Answer]:

## Question 5 (a test gate inside the release lane)
A) `release.yml` first runs `melos run analyze` and the three packages' tests on the same commit. The build jobs need that job, so a release can't be built from a commit that fails the gates. (Recommended)
B) Rely on the normal CI having passed for the branch.
C) Other (please describe after [Answer]: tag below)

[Answer]:

## Question 6 (workflow shape)
A) One `release.yml` with `workflow_dispatch` inputs: `platform` (`android`, `ios`) and, for Android, `release_status` (`completed`, the default, or `draft`; I5). Two jobs: Android on `ubuntu-24.04` and iOS on `macos-26`, both in Environment `alpha`. The iOS job is added at the end of the unit. (Recommended)
B) Two workflows, `release-android.yml` and `release-ios.yml`.
C) Other (please describe after [Answer]: tag below)

[Answer]:

## Question 7 (the iOS team ID)
A) Pass it at build time from an `alpha` Environment **variable** (not a secret; a team ID is visible in any signed app), so the committed project stays team-neutral and forks still build. (Recommended)
B) Commit it in `project.pbxproj`.
C) Other (please describe after [Answer]: tag below)

[Answer]:

## Question 8 (where the human setup checklist lives)
A) `aidlc-docs/construction/internal-alpha-distribution/infrastructure-design/release-setup-checklist.md` now. At Documentation Refinement, a cleaned version moves to `docs/` (for example `docs/RELEASING.md`), with your per-change approval. It names every secret and variable, but no values. (Recommended)
B) Straight into `docs/` now. That needs an exception to the rule that `docs/` changes only at Documentation Refinement.
C) Other (please describe after [Answer]: tag below)

[Answer]:
