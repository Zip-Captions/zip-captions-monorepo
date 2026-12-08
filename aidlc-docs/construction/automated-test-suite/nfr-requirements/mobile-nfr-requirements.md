# Unit 14 Tier A, mobile - NFR Requirements

## CI triggers

| ID | Requirement |
|---|---|
| NFR-U14-MCI-01 | Runs on pull requests to `develop` and `main`, plus manual runs. No push trigger. |
| NFR-U14-MCI-02 | Only when the change can affect the result: `packages/zip_captions/**`, `packages/zip_core/**`, `pubspec.yaml`, `pubspec.lock`, `melos.yaml`, or the suite's workflow. |
| NFR-U14-MCI-03 | Documentation and Markdown never trigger it. |

## Time and platform

| ID | Requirement |
|---|---|
| NFR-U14-MPERF-01 | Android job including the build: target 20 minutes, hard timeout 30. |
| NFR-U14-MPLAT-01 | One Android emulator at API 34, in English. API 33, the minimum, is not tested in CI. |
| NFR-U14-MPLAT-02 | The iOS Simulator job is added after Android is proven, if the owner accepts its measured time (BR-U14-13). |

## Reliability, diagnosis and security

| ID | Requirement |
|---|---|
| NFR-U14-MREL-01 | A red suite is not merged, by convention. Whether it becomes a required check is decided after stable runs. |
| NFR-U14-MREL-02 | No automatic retries. A newer commit cancels the older run. |
| NFR-U14-MOBS-01 | A failed run keeps the test log only. |
| NFR-U14-MSEC-01 | No secrets; read-only repository permissions; `PATROL_ANALYTICS_ENABLED=false`. |
| NFR-U14-MSEC-02 | Flutter and `patrol_cli` (5.0.0-dev.2) versions are exact. Actions in this workflow are pinned by commit SHA. |
| NFR-U14-MSEC-03 | CI checks that the Android release build holds no Patrol code or its libraries, whenever dependencies or Android build files change. |
| NFR-U14-MSEC-04 | The same check on the iOS release build is run by hand and recorded before this unit merges. An empty `PatrolPlugin` (the registrant needs it) is allowed; any other Patrol code, resource or XCTest link fails the check. |

## Not applicable

Scalability, availability and usability: this unit ships no runtime service or UI.

## Extension compliance

| Rule | Status |
|---|---|
| SECURITY-03 | Compliant: NFR-U14-MOBS-01 with BR-U14-05 |
| SECURITY-10 | Compliant: NFR-U14-MSEC-02 to 04; the emulator action is approved (Q3) |
| SECURITY-13 (pipeline integrity) | Compliant: NFR-U14-MSEC-01 and 02 |
| Other Security Baseline rules | N/A: no data store, endpoint or infrastructure added |
| PBT-09 | N/A: no property-based tests |
