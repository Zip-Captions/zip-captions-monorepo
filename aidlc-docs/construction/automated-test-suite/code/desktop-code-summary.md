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

## Device security

The transcript writer in `zip_core` saves only when the device reports authentication (`deviceSecuredProvider`, moved from Zip Captions). This enforces the `AGENTS.md` constraint in both apps; Zip Captions previously only disabled the Settings switch. The check runs again before each session and resume, and when the app regains focus. One writer lasts the session: it holds speech while a check runs, ignores it while unsecured, and keeps one timeline. Writes still queued wait for the check and are dropped if it fails. Screens and navigation use the last answer. In both apps, a stored Save Transcripts choice can always be turned off. Linux cannot be checked, so it does not save; on Windows the check requires Windows Hello.

## Harness lessons

- Do not override the test view's physical size: the window then never shows the app. Lay the app out at a fixed size and scale it to the window.
- macOS delivers no frames to a window that is not displayed, so `pump()` stalls: `support/frame_keeper.dart`.
- Keep scrolling to a target until it is still before tapping: late content can push it off screen, and Home and Settings share labels during transitions.

## Not yet proven

- Linux and Windows: the first CI run failed NAV-3 (both) and AUD-1, AUD-2 (Linux). Fixed; all three platforms passed on the rerun.
