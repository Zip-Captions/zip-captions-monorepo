# Unit 14 Tier A, mobile - Tech Stack Decisions

| Decision | Choice | Reason |
|---|---|---|
| Test framework | `patrol` 5.0.0-dev.2 (dev dependency, exact preview pin: the first with clean iOS release builds), `patrol_cli` 5.0.0-dev.2 | Drives system permission dialogs; approved record |
| Test database | `drift` in memory | Already a `zip_captions` dev dependency |
| CI runner | `ubuntu-24.04`, Java 17, Flutter 3.47.9 | As in `build-verify.yml` |
| Emulator | `ReactiveCircus/android-emulator-runner`, pinned by SHA | Approved by the owner 2026-12-07 (Q3) |
| iOS | `macos-26` Simulator, later | NFR-U14-MPLAT-02 |
