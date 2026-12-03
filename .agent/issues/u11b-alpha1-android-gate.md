# Unit 11b: Alpha 1 Android QA on the Play-internal build (Pixel 6)

**Milestone:** U11b of Unit 11 completion. Parent run config: `.agent/u11-completion-run-config.md` § M-B.
**Depends on:** U11a. **Blocks:** U11e (the PR body cites this evidence).

## Context

Play build 1 `0.1.0 (1)` (commit `1c4d596`, Flutter 3.47.9, Riverpod 3, `sqlite3` 3,
R8 on, no `INTERNET` permission) is installed on the Pixel 6 `25071FDF600953` from
`com.android.vending` and **has never been launched**. The debug-build device pass
(`aidlc-docs/construction/internal-alpha-distribution/evidence/android-device-pass.md`)
proved the behaviour; only the store build proves R8 didn't strip a reflectively
reached plugin class. The Alpha 1 Android gate is NFR-U11 §7
(`.../nfr-requirements/nfr-requirements.md`): recognized text on screen,
`segmentCount > 0`, expected locale (en-CA), no SnackBar or toast, app's own flows only.

## Scope

Same method as the debug pass, on the store build, **adb only** (release build — no
VM Service; `input`/`screencap`/`uiautomator`/`logcat`; speech via macOS
`say -v Samantha`). Never uninstall/reinstall/clear data (store provenance is under
test). `svc power stayon true` for the pass, restored after.

Sequence (evidence table per step, PASS/FAIL/NEEDS JAMES):
1. Revoke microphone (`pm revoke`), first launch: system prompt → Allow → three
   sentences captioned; logcat `ZipCaptionsSegmented` + on-device check `en-CA true`.
2. AND-05 "Nearby devices" observation, app + Settings only (`dumpsys package
   permissions` grep, Settings list). It is in neither manifest — record as observed.
3. Unit 10 subset: B1 captions + save + log-hygiene grep (zero spoken words; evidence
   never quotes recognized words), B2 silence, B4 Stop → History + `KEEP_SCREEN_ON`
   drop, B6 pause/resume, B7 last-phrase at Stop (3 runs), B9 ~5-min renewal (chime
   `NEEDS JAMES (sound)`), B10 screen-on under a 30 s timeout (restore 1800000 after),
   empty-session Q-2, airplane-mode caption + save (the store build has no INTERNET —
   captioning must be unaffected).
4. Group R checks: R-1 save/reopen/search (drift/FTS5), R-2 Settings during session
   (B-R2), R-3 mic-denied single prompt (B-R1), R-4 privacy link → Chrome.
5. B11 silent case (quiet room confirmed): past the 5-minute stop with
   `screenrecord`; one combined notice, no new History row.
6. Alpha 1 gate session per NFR §7.

## Deliverables

- `aidlc-docs/construction/internal-alpha-distribution/evidence/alpha1-android-gate.md`
  (method, per-step table, phone-restore block: mic re-granted, timeout 1800000,
  airplane off, `stayon false`, home screen).
- One commit: `test(zip_captions): Alpha 1 Android gate evidence on the Play-internal build`.

## Out of scope / never

Sound items are `NEEDS JAMES (sound)`, never claimed. No product-code patches in this
milestone: an R8/proguard-class break is recorded FAIL with the exact logcat block and
escalates to a morning fix item. No transcript text in evidence.

## Acceptance

Every step PASS or explicitly NEEDS JAMES; gate line: the four NFR §7 criteria hold;
phone restored; evidence committed; ledger `next: M-C`.

## Blocked conditions

Device offline > 10 min (record, continue to U11c, resume on return); Play install
missing (`dumpsys` versionCode ≠ 1 or installer ≠ `com.android.vending`) → hard blocked.
