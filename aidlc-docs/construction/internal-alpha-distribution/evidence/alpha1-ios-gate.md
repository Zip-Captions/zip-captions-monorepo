# Unit 11 IOS-05 Alpha 1 iOS gate session, TestFlight build, 2026-12-06

**Result: PASS — Alpha 1 is DECLARED for both platforms** (Android gate: `alpha1-android-gate.md` row 19, 2026-12-03; iOS gate: this session, 2026-12-06). NFR-U11-IOS-05 requires James Petersen's physical-iPhone TestFlight session; it was performed by him and reported to the orchestrator in-session.

**Device**: iPhone 11 Pro, iOS **16.3.1** (owner-reported from Settings > General > About). Below iOS 26, so the captioning ran on the platform dictation stack via Enable Dictation + the English (Canada) keyboard — the designed BR-U10-46 pre-26 path (`l10n/arb/app_en.arb` `languagePackIosInstructions`).

**Build under test**: `app.zipcaptions.captions` `0.1.0 (3)`, installed from **TestFlight internal group "Internal Alpha"** only (store provenance; no sideload, no `flutter run`). Archive built by the owner with Flutter 3.47.9 from `510538f` (`release-log.md` row 2). Export compliance: no "Missing Compliance" badge or any warning in TestFlight — **checklist Part 1 D row 5 VERIFIED** (the committed `ITSAppUsesNonExemptEncryption=false` took effect).

**Method**: Part 4 tester script, owner-driven (release iOS cannot be driven from this host — no adb equivalent; the NFR makes the owner the tester). Orchestrator recorded the owner's report verbatim-factual (counts and states only; no transcript text).

## Gate criteria (NFR-U11 §7)

| # | Criterion | Result | Owner's report |
|---|---|---|---|
| 1 | Recognised text on screen | PASS | "Recognised speech appeared" on the Caption screen |
| 2 | History row with segment count > 0 | PASS | After Stop, the transcript shows **6 segments** |
| 3 | Expected locale (en-CA) | PASS (as observed) | English (Canada) keyboard added per the app's instruction screen before captioning; captioning used the device dictation stack |
| 4 | No SnackBar or toast | PASS | "No error messages" at any point |
| 5 | App's own flows only | PASS | TestFlight install, app UI taps, system Settings for Dictation/keyboard — no developer tooling |

**Tester script (Part 4)**: device model iPhone 11 Pro; OS iOS 16.3.1; build `0.1.0 (3)` (shown by TestFlight); captions appeared; recognised-text session ran in the chosen locale; no error message seen. No transcript text or screenshots with transcript content leave the device.

**Observations**

1. First launch showed the designed "On-device captions aren't available" guidance (BR-U10-46); after enabling Dictation and adding the English (Canada) keyboard, captioning started. That prerequisite is the accepted behaviour of the platform-recognition architecture on pre-26 iOS — it is one of the motivations recorded in issue **#59** (owner policy: sherpa-onnx local models primary on both platforms, device recognition fallback only; high priority, design discussion pending).
2. First delivery attempt (`0.1.0 (2)`) was rejected by Apple ITMS-90683 (camera purpose string required by the bundled WebRTC); fixed in `510538f` before build 3. Recorded in `release-log.md`.
3. Syslog capture was not possible from this host (`log stream --device` unsupported, `devicectl` listed the device unavailable); the record rests on the owner's tester-script report, which is what IOS-05 specifies as the evidence.
