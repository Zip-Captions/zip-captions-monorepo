# Unit Test Instructions: Unit 16, macOS Distribution

Every command is scoped to this unit's files. Run from the repository root unless a line says otherwise. Plan: `construction/plans/macos-distribution-code-generation-plan.md`.

## Frameworks

- Dart: `flutter_test`, `mocktail` and the in-tree property shim `packages/zip_broadcast/test/helpers/pbt.dart` (no `glados`; PBT framework decision of Unit 15). Generators go in `packages/zip_broadcast/test/helpers/`.
- Bash: a plain runner, `tool/test/check_macos_release_test.sh`, with fixtures in `tool/test/fixtures/macos_release/`. No `bats`. macOS only (needs `plutil`).

## Runnable before the first test-first step

```bash
cd packages/zip_broadcast && flutter test test/output/browser_source_server_test.dart
```

It runs today (existing tests, green). Steps 10 to 12 add Red tests to it; the baseline (step 1) records the pass count first.

## Commands for this unit

| What | Command |
|---|---|
| Browser source server (Host, headers, nonce, logging, fail closed) | `cd packages/zip_broadcast && flutter test test/output/browser_source_server_test.dart test/output/browser_source_target_test.dart` |
| Host predicate and nonce properties | `cd packages/zip_broadcast && flutter test test/output/browser_source_properties_test.dart` |
| Alpha notice and no-network double | `cd packages/zip_broadcast && flutter test test/screens/alpha_notice_test.dart` |
| Analyze | `cd packages/zip_broadcast && dart analyze --fatal-infos` |
| Guard tests (GUARD-01 and GUARD-02, all fixtures) | `bash tool/test/check_macos_release_test.sh` |
| Source guard, debug part only | `bash tool/check_macos_release_source.sh --debug-only` (must print `GUARD-01 debug-only passed (2 checks)`) |
| macOS integration test | `cd packages/zip_broadcast && flutter test integration_test/app_test.dart -d macos`, only after the line above passes (Amendment 1) |
| Source guard, full | `bash tool/check_macos_release_source.sh` (must print `GUARD-01 passed (14 checks)`; fails until the owner sets the team) |
| Local gate | `tool/prerelease_tests.sh macos`, only on a committed tree (it refuses a modified tracked file); during development run its steps 3 to 7 by hand |
| Coverage, whole package | `cd packages/zip_broadcast && flutter test --coverage`, excluding generated and localisation files as Unit 15 did (`melos run test:coverage` for all packages) |

File names above are the plan's; a step may rename one if the existing test layout calls for it, and then updates this file and says so in the code summary.

## Expected coverage

- The files this unit adds or changes are held to at least 80% line coverage (`browser_source_server.dart`, the notice branches, `backendAvailableProvider`).
- The package-wide floor is 80% (NFR TEST-01). Unit 15 closed `zip_broadcast` at 80.2% (77.4% was its starting figure), so the margin is 0.2 points. Step 1 re-measures it; the package-wide floor is judged by Build and Test on the full suite, and no threshold is changed to pass a unit-scoped run.
- The bash guards have no line-coverage measure; the measure is one passing and one failing fixture per check.

## Mocking and stubbing

- Browser source: the real `shelf` `Handler` is called with constructed `Request` objects where possible; a real server on port 0 only for the stream and connection-info cases. The existing `isLocalhost` seam stays.
- Notice: a recording `HttpOverrides` and a fake `SupabaseClient` and `AuthService` that fail the test on any call.
- Guards: fixture trees (`ZB_GUARD_MACOS_DIR`) and test doubles for `codesign`, `lipo` and `vtool` (`ZB_GUARD_CODESIGN`, `ZB_GUARD_LIPO`, `ZB_GUARD_VTOOL`). The seams print a stderr marker and change the final line; the gate refuses them.

## Test data

- Fixtures use fake values only (a fake team ID, a fake identity name, a fake application identifier). Each fixture value is a sentinel that the tests assert never appears in output.
- No real certificate, profile, team ID, token or caption text is stored in a fixture or a log.

## Not run by AI sessions (owner only)

`flutter build macos`, Archive, Export, Validate, Upload, and the signed-build audit (plan steps 4, 14 to 17, 32). Their results are recorded in `code/release-build-audit.md` and the release log.
