# Unit 14 Tier A, desktop - Tech Stack Decisions

| Decision | Choice | Reason |
|---|---|---|
| Test framework | SDK `integration_test` | Runs the real app on all three desktop OSes; Patrol does not support Windows or Linux |
| Test database | `drift` in-memory executor, as a `zip_broadcast` dev dependency | Already in the workspace lock |
| Mocking | Existing hand-written fakes and `mocktail` | Already used |
| CI | GitHub-hosted runners, same images and Flutter version as `build-verify.yml` | Known to build `zip_broadcast` |
| Linux display | A virtual X server on the runner (system package, not a project dependency) | The app needs a display; NFR Design settles the setup |

No new pub.dev package is added for desktop.

## Baseline for the time budget

Release builds in `build-verify.yml` (2026-12-07): Linux 3 minutes, Windows 7.5, macOS 7.5. The suite builds in debug, so its real times are unmeasured until the first CI run. Windows and macOS have the least headroom against the 12-minute target.
