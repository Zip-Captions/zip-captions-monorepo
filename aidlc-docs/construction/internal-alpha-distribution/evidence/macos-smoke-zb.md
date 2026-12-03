# Unit 11c Zip Broadcast macOS smoke on the migrated toolchain, 2026-12-03

**Machine**: owner's Apple-silicon Mac (arm64), macOS, dual display (Built-in Retina 1512x944 + 34UM95) — displays asleep during the run (see observation 4). Toolchain: Flutter 3.47.9 (revision `c197ca5199`), Dart 3.13.7 — same checkout as the Alpha 1 Android gate. Branch `feature/internal-alpha-distribution` at `094158b`. No new dependencies; nothing signed; the local Supabase stack was NOT started.

**Build under test**: `packages/zip_broadcast` debug macOS bundle, `build/macos/Build/Products/Debug/zip_broadcast.app`, built by `flutter build macos --debug` (the plan §4.6 compile check — Group R touched every package). Result tail, verbatim:

```
The following plugins do not support Swift Package Manager for macos:
  - desktop_multi_window
  - flutter_secure_storage_macos
  - record_darwin
  - sherpa_onnx_macos
This will become an error in a future version of Flutter. Please contact the plugin maintainers to request Swift Package Manager adoption.
Building macOS application...
ld: warning: building for macOS-12.0, but linking with dylib '@rpath/libonnxruntime.1.23.2.dylib' which was built for newer version 13.4
✓ Built build/macos/Build/Products/Debug/zip_broadcast.app
```

**Method**: build via `flutter build macos --debug` (full output `m-c-macos/build-output.txt`); launch via `flutter run -d macos` (debug only — allowed by the run-config device policy), app process pid 76175, console captured to `m-c-macos/flutter-run.log`. Driven and inspected with `flutter-agent-lens` over the VM Service (`ws://127.0.0.1:58640/…ws`, plus DTD `ws://127.0.0.1:58639/…`) using the live widget tree and in-app expression evaluation. UI activation used the buttons' **own** `onPressed` handlers read from the live element tree (Home "Start Broadcast" `FilledButton` x2, then the transport `IconButton` tooltip "Stop" → `recordingNotifier.stop`): synthetic HID events are blocked in this unattended session (the terminal lacks Accessibility event-injection — a posted `CGEvent` mouse-move did not move the cursor; `System Events` "click at" is inert on a Flutter window with no AX children) and the app does not embed the flutter-driver extension by design. Everything downstream of the button callback — routing, provider state, the fake engine, rendering — ran through the app's own code. Session assertions are structural: widget-tree text-node counts, `ErrorWidget` count, the VM Service runtime-error stream, and the console log. Per SECURITY-03 no caption/fake-engine word appears in this file — counts, indices and app-copy strings only.

**Result: no FAILs. Compile gate passed; one fake-engine captioning session started, rendered and stopped clean; zero runtime errors.**

| # | Step | Result | Evidence |
|---|---|---|---|
| 1 | Compile gate `flutter build macos --debug` | PASS | `✓ Built build/macos/Build/Products/Debug/zip_broadcast.app` (verbatim tail above); warnings only: 4 plugins without Swift Package Manager support (future-Flutter notice) + one `ld` version warning for `libonnxruntime.1.23.2.dylib` from `sherpa_onnx_macos` (observation 5) |
| 2 | Launch debug build | PASS | `flutter run -d macos`: incremental xcodebuild OK, app pid 76175, VM Service + DevTools advertised, `Using the Impeller rendering backend (MetalSDF)`, `Supabase init completed` (log, offline — observation 3) |
| 3 | Home screen renders | PASS | Widget tree: `ZbAppShell` > `HomeScreen`, nav rail (Broadcast / History / Go Live), status "Ready · 3 inputs · 2 targets active", "Start Broadcast" button, OutputTargetsPanel; screenshot `01-home.png` |
| 4 | Start Broadcast → session screen | PASS | Home `FilledButton` "Start Broadcast" own `onPressed` invoked → screen becomes `RecordingScreen` with OBS / Browser Source / Overlay / Picture in Picture tabs and the app's own empty-state hint "Start captioning to pop captions out" |
| 5 | Start one captioning session (fake engine) | PASS | RecordingScreen "Start Broadcast" `onPressed` invoked → `ZbRecordingControlsBar` in active state (transport shows Pause + Stop per `zb_recording_controls_bar.dart`), i.e. `BroadcastActiveState` |
| 6 | Fake captions render on screen | PASS | Live tree: 11 caption `Text` nodes with numbered segment prefixes; max segment index observed 56 (fake engine ~1 segment/1.5 s, window scrolls); each line mirrored x3 across the caption surfaces (counts only, SECURITY-03); screenshot `02-session-captions.png` (mid-session frame, verified distinct from `01-home.png`) |
| 7 | Stop → clean return | PASS | Transport `IconButton` tooltip "Stop" `onPressed` (wired to `recordingNotifier.stop`) invoked → back on `HomeScreen`, status "Ready · 3 inputs · 2 targets active", caption nodes 0 |
| 8 | No red screen / no unhandled provider errors | PASS | `ErrorWidget` count 0 across the whole flow; VM Service runtime-error stream empty before stop and after stop (no `ProviderException` / `UnmountedRefException` — B-R1/B-R4 watch) |
| 9 | Console clean during the session | PASS | 0 lines matching `Exception`/`FATAL`/red-screen in the whole `flutter-run.log`; only expected lines (Supabase init INFO, run-key banner, VM Service advertisement) |
| 10 | Cleanup | PASS | App pid 76175 killed, `flutter run` terminated; `pgrep -fl "Zip Broadcast|zip_broadcast.app|flutter run"` → none; `pgrep -fl zip_broadcast` → none; no `flutter_tools` process left; the `flutter_01.log` crash report emitted into the repo root by the failed `flutter screenshot` probe (Impeller disables SKP capture) was inspected (screenshot RPC error only) and deleted — repo back to expected `git status` |

**Fake-engine note (expected, not a defect)**: debug builds register the fake speech engine only — G10 in the Backlog, no real desktop recogniser yet (`.agent/issues/u11c-macos-smoke.md`, unit spec). The numbered, tutorial-style caption lines are that engine's canned output. The smoke under test is the app's own session lifecycle around it: start → render → stop, and provider health (B-R1/B-R4 regressions would surface here as `ProviderException`/`UnmountedRefException` — none seen).

**Scratchpad artifacts** (session scratchpad `m-c-macos/`, never the repo): `build-output.txt` (full build output), `flutter-run.log` (whole `flutter run` console), `01-home.png` (home screen, 11:45 local), `02-session-captions.png` (mid-session, captions rendering, 11:57 local), `03-after-stop.png` (post-stop; byte-identical to `02` — cached frame from the asleep display, not reliable evidence; rows 7-8 are the authoritative post-stop assertions). Helper scripts (`click.swift`, `winbounds.swift`, `mousepos.swift`, `winid.swift`) also scratchpad-only.

**Observations**
1. **Input injection environment limitation (not an app defect)**: no synthetic-input path was available to this unattended session — HID-level `CGEventPost` silently dropped (terminal without Accessibility event-injection), `System Events` "click at" inert on the Flutter window, `flutter screenshot --type=device` unsupported on macOS and `--type=skia` rejected under Impeller (produced the `flutter_01.log` crash report, removed). Drive/verify therefore used the VM Service: real widget tree, real button callbacks, real provider transitions.
2. **Two-stage start is the app's flow**: Home "Start Broadcast" navigates to `RecordingScreen` (the Go Live surface); the session itself starts from the RecordingScreen's own Start control. Both taps were the app's own handlers; nothing bypassed app code beyond the callback invocation itself.
3. **Supabase init completed with the stack down** (single INFO line, app never blocked on it) — consistent with the offline-tolerant init asserted in M-B; recorded here as an independent desktop observation.
4. **Displays were asleep**: window-targeted `screencapture -l<id>` failed with "could not create image from window" and post-stop full-screen captures returned the cached mid-session frame. Screenshots are supporting artifacts; the structural assertions (rows 6-8) carry the pass.
5. `ld` warning: `libonnxruntime.1.23.2.dylib` built for macOS 13.4 while linking against a 12.0 deployment target (`sherpa_onnx_macos`). Non-fatal, pre-existing on this toolchain; informational only.
6. `flutter run` logged "Failed to foreground app; open returned 1" at launch — cosmetic in the headless/sleeping-display session; the app ran and rendered (frames produced between the 11:45 and 11:57 captures, verified by differing screenshot hashes).

**Toolchain context**: this is the first macOS compile + run of `zip_broadcast` since the Group R migration (riverpod 3 / freezed 4 / drift 2.35 / `sqlite3` 3 with build hooks) on the Flutter 3.47.9 pin; the desktop target is CI-compile-only for Zip Captions, so this run is the unit's whole desktop smoke (plan §4.6).
