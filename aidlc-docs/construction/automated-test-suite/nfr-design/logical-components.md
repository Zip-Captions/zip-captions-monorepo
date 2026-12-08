# Unit 14 Tier A, desktop - Logical Components

## Test code (`packages/zip_broadcast/integration_test/`)

| File | Role |
|---|---|
| `app_test.dart` | Only entry point; initialises the binding and registers the groups |
| `support/test_world.dart` | Builds fakes, overrides and the app; teardown |
| `support/fakes.dart` | Auth, identity, ICE, signaling, transport and window fakes not already in `test/helpers/` |
| `support/wait.dart` | Condition wait and free port |
| `support/frame_keeper.dart` | Draws a frame when the platform is overdue |
| `flows/<group>.dart` | One file per flow group (navigation, captioning, go live, settings, browser source, OBS, windows) |

Files under `flows/` do not end in `_test.dart`, so they are never run on their own.

## Workflow (`.github/workflows/desktop-tests.yml`)

| Aspect | Design |
|---|---|
| Triggers | `pull_request` to `develop` and `main` with a path filter; `workflow_dispatch` |
| Path filter | `packages/zip_broadcast/**`, `packages/zip_core/**`, `pubspec.yaml`, `pubspec.lock`, `melos.yaml`, the workflow file, then `!**/*.md` |
| Permissions | `contents: read`; no secrets |
| Concurrency | One run per ref; newer cancels older |
| Matrix | `ubuntu-24.04`, `macos-26`, `windows-2025`; `fail-fast: false`; 20 minute timeout |
| Versions | Flutter 3.47.9; actions at the versions the existing workflows pin |
| Linux | Install `ninja-build libgtk-3-dev libsecret-1-dev xvfb`; run under `xvfb-run -a` (no third-party action) |
| Command | `flutter test integration_test/app_test.dart -d <os> -r github`, in `packages/zip_broadcast` |

## Browser source fix (production code, approved 2026-12-07)

`browserSourceUrlProvider` returns the page address `http://localhost:{port}/`. A failing unit test comes first. The server routes do not change.

## Extension compliance

| Rule | Status |
|---|---|
| SECURITY-03, SECURITY-10, SECURITY-13 | Compliant: output safety; pinned versions; read-only, secret-free workflow |
| Other Security Baseline rules | N/A: no data store, endpoint or infrastructure added |
| Property-Based Testing | N/A: no new business logic |
