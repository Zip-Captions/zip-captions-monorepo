# Unit 14 Tier A, desktop - Code Summary

## Added

- `packages/zip_broadcast/integration_test/`: one entry point, flow groups, and support code (test world, fakes, waits, frame keeper, browser source client).
- `.github/workflows/desktop-tests.yml`.
- Dev dependencies: `integration_test` (SDK) and `drift`. The lockfile also gained `sync_http` and `webdriver` (approved 2026-12-07).

## Production defects found and fixed (approved by the owner)

| Defect | Fix | Test |
|---|---|---|
| The browser source address pointed at the raw event stream | `browserSourceUrlProvider` returns the page address | `browser_source_url_provider_test.dart`, BRS-1 |
| Saved broadcast settings never loaded, and an empty store threw | `BroadcastSettingsNotifier.build` returns the stored values | `broadcast_settings_notifier_test.dart` |
| Zip Broadcast never saved transcripts | The shell watches `transcriptWriterTargetProvider` | CAP-3 |
| The navigation drawer overflowed in short windows, hiding Settings | The drawer scrolls, with Settings still pinned when there is room | `zb_nav_drawer_test.dart`, NAV-3 |

## Open: device security

Zip Broadcast has no device authentication check. With saving now working, it saves transcripts on a device without a password or biometrics, against the constraint in `AGENTS.md`. Needs an approved approach.

## Harness lessons

- Do not override the test view's physical size: the window then never shows the app. Change the device pixel ratio.
- macOS delivers no frames to a window that is not displayed, so `pump()` stalls: `support/frame_keeper.dart`.
- Keep scrolling to a target until it is still before tapping: late content can push it off screen, and Home and Settings share labels during transitions.

## Not yet proven

- Linux and Windows: the first CI run failed NAV-3 (both) and AUD-1, AUD-2 (Linux). Fixed and reproduced on macOS at the CI window heights; awaiting a CI rerun.
