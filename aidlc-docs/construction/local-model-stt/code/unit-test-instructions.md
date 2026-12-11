# Unit 15 Unit Test Instructions

**Plan**: `construction/plans/local-model-stt-code-generation-plan.md`. **Framework**: `flutter_test` with the `test/helpers/pbt.dart` shim (100 seeded trials, no shrinking) and `mocktail`. No new test dependency.

## Run commands

| Package | Command (from the package directory) |
|---|---|
| zip_core | `flutter test` ; one file: `flutter test test/<path>_test.dart` |
| zip_captions | `flutter test` |
| zip_broadcast | `flutter test` |
| Analysis, every step | `dart analyze --fatal-infos` |
| Code generation | `dart run build_runner build` |
| Zip Broadcast strings | `flutter gen-l10n` |

These are package-wide because the unit changes shared code in all three packages and every existing test must stay green. A step runs its own test file first, then the package. App-level suites: `tool/prerelease_tests.sh android|ios` and the desktop `integration_test` suite, run at steps 48 to 50.

## Coverage

At least 80 percent line coverage per package (NFR-U15-TEST-01), checked at step 50 with `flutter test --coverage`. The `RecogniserHost` logic is a plain class so it is covered without a model; the thin isolate wrapper and the `record` adapter are the expected uncovered lines.

## Mocking and test data

- Recogniser: `MockOnlineRecognizerAdapter`, extended. No model file is used in any test.
- Capture, download transport, file system failures, memory probe: fakes behind interfaces.
- Archives: small `.tar.bz2` files generated in the test, including the unsafe cases.
- No network: no test requests the real model or any remote host.
- Text: generated or fixed nonsense strings. No recorded speech, and no recognised text in test names, expect messages or output.
- Seeds: a property failure reports its seed; rerun that seed to reproduce.
