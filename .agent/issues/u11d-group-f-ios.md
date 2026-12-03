# Unit 11d: Group F iOS prep — DEVELOPMENT_TEAM (F1), UIScene (F2), export compliance (F3)

**Milestone:** U11d of Unit 11 completion. Parent run config: `.agent/u11-completion-run-config.md` § M-D.
**Depends on:** U11a. **Blocks:** U11e; F4 (owner).

## Context

Unit 11 plan §3 Group F. Amendment 1 moved iOS to manual automatic signing on the
owner's Mac (IOS-01) — but `security find-identity` currently returns 0 identities and
`DEVELOPMENT_TEAM` is unset in `packages/zip_captions/ios/Runner.xcodeproj/project.pbxproj`,
so an archive fails with "no signing team". Owner decisions (2026-12-03) are recorded in
the run config § "Owner-answered decisions"; never re-ask them. `Info.plist` already
carries `UIApplicationSceneManifest` (verified 2026-12-03), so F2 is verify-and-evidence.

## Scope

1. **F2 (independent, do first):** verify the scene is genuinely adopted —
   `UIApplicationSceneManifest` plus a real `SceneDelegate` wiring in
   `packages/zip_captions/ios/Runner/`; `flutter run -d "iPhone 17"` (debug Simulator,
   `flutter-agent-lens` allowed) to a rendered Home screen. If broken, adopt minimally
   per docs-mcp `flutter-breaking-changes`; record, don't redesign.
2. **F3 — "answer accurately", operationalized:** audit crypto-family packages
   (`rg '^  [a-z_0-9]*crypto[a-z_0-9]*:' pubspec.lock`, `dart pub deps
   --style=compact`, `git grep` the `lib/` imports of all three packages). Classify each
   against Apple's exempt categories: Dart `crypto` = hashes only (not encryption);
   `flutter_secure_storage` = OS Keychain; Supabase/HTTP = TLS. **All** exempt ⇒ add
   `ITSAppUsesNonExemptEncryption = NO` to `packages/zip_captions/ios/Runner/Info.plist`
   with a one-line comment citing NFR-U11-IOS-04 + the decision. Any symmetric/asymmetric
   implementation outside OS-provided/TLS ⇒ **BLOCKED**, record verbatim, add nothing.
3. **F1 — commit the team ID.** Resolution chain (run config § F1): (a)
   `security find-identity -p codesigning` identity names, (b)
   `defaults read com.apple.dt.Xcode IDEProvisioningTeamByIdentifier`, (c) owner-provided
   string. Set `DEVELOPMENT_TEAM = <10-char ID>;` for the **Runner** target's `Debug`
   and `Release` configurations only. `xcodebuild -list` must parse. If a–c all fail:
   **BLOCKED on F1 only**, continue.

## Out of scope / never

**No signing step**: never `flutter build ipa`, `codesign`, `xcodebuild -exportArchive`,
`security import`, or read any keystore/`.p12`/`key.properties` (P-03, plan rules 1–2).
F4 (build ipa, TestFlight, compliance answer in ASC) stays with the owner (checklist Part 3).

## Acceptance

`flutter build ios --no-codesign` in `packages/zip_captions` green; three-package
analyze+test green; reviewer subagent APPROVE on the diff (Info.plist + pbxproj +
any SceneDelegate change are code); `release-setup-checklist.md` 1D/Part 3 updated for
what is pre-staged; one commit `feat(zip_captions): iOS alpha signing and compliance prep (Group F)`;
ledger `next: M-E`.

## Blocked conditions

No team ID obtainable (F1, F3 continue); a non-exempt crypto finding (F3, F1/F2
continue); UIScene genuinely absent and adoption needs a design decision beyond a
minimal fix.
