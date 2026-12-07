# Unit 14 Tier A, desktop - NFR Requirements

## CI triggers

| ID | Requirement |
|---|---|
| NFR-U14-CI-01 | The suite runs on macOS, Linux and Windows for pull requests to `develop` and `main`. No push trigger. Manual runs (`workflow_dispatch`) are also allowed. |
| NFR-U14-CI-02 | It runs only when the pull request touches something that can change the result: `packages/zip_broadcast/**`, `packages/zip_core/**`, `pubspec.yaml`, `pubspec.lock`, `melos.yaml`, or the suite's workflow file. |
| NFR-U14-CI-03 | Documentation never triggers it: nothing under `aidlc-docs/` or `docs/`, and no Markdown file inside the listed folders. |

## Time

| ID | Requirement |
|---|---|
| NFR-U14-PERF-01 | Each OS job, including the build: target 12 minutes, hard timeout 20 minutes. |
| NFR-U14-PERF-02 | The tests themselves, after the build: under 3 minutes per OS. |

## Reliability and gating

| ID | Requirement |
|---|---|
| NFR-U14-REL-01 | A red suite is not merged, by convention. |
| NFR-U14-REL-02 | It becomes a required check later, after about two weeks of stable runs. The owner decides; the follow-up is in the `aidlc-state.md` Backlog. |
| NFR-U14-REL-03 | The three OS jobs do not cancel each other on failure. A newer commit cancels the older run. |
| NFR-U14-REL-04 | No automatic retries (BR-U14-07). |

## Diagnosis and security

| ID | Requirement |
|---|---|
| NFR-U14-OBS-01 | A failed run keeps the test log only: no screenshots, databases or other artifacts. |
| NFR-U14-SEC-01 | The jobs use no secrets and have read-only repository permissions. |
| NFR-U14-SEC-02 | Actions and the Flutter version are pinned, as in the existing workflows (SECURITY-10). |

## Not applicable

Scalability, availability and usability: this unit ships no runtime service or UI.

## Extension compliance

| Rule | Status |
|---|---|
| SECURITY-03 | Compliant: NFR-U14-OBS-01 with BR-U14-05 |
| SECURITY-10 | Compliant: NFR-U14-SEC-02 |
| SECURITY-13 (pipeline integrity) | Compliant: NFR-U14-SEC-01 and SEC-02 |
| Other Security Baseline rules | N/A: no data store, endpoint or infrastructure added |
| PBT-09 (framework selection) | N/A: no property-based tests in this unit |
