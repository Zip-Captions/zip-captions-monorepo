# Handoff Summary: Unit 15, Code Generation to Build and Test

**Date:** 2026-12-10. **Branch:** `feature/local-model-stt`, nothing committed, no PR.
**Detail:** `code-summary.md`, `traceability.json`, and the plan (steps 46, 50 and 51 note below).

## State

Code Generation is complete apart from two items:

- Step 46, build verify on Linux, Windows and macOS: runs on the first CI run, after a PR is approved.
- Step 50, full gates: all release builds pass (iOS after pinning `device_info_plus` 12.3.0). The iOS app tests pass on a Simulator.

## Owner decisions

1. The Android 16 Back bug (existing, not from this unit): file an issue, and when to fix it.
2. When to commit and open the PR into `develop`.

## Build and Test starts with

- Real model on the Pixel 6 and iPhone: download, airplane mode, captions, first word, French lead-in. A first pass on the iPhone 11 Pro succeeded (download, airplane mode, synthetic English, then 90 seconds of recorded English speech at about 11 percent word error); see `code-summary.md`.
- Real microphones on a Mac, including two inputs and the system prompt.
- The performance and resilience requirements (NFR-U15-PERF-01 to 06, SCAL-01, TEST-04, TEST-05).
