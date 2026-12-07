# zip_broadcast

The Zip Broadcast desktop app (macOS, Windows, Linux).

## Tests

Unit and widget tests:

```bash
flutter test
```

App-level desktop tests (the real app, with outside services faked):

```bash
flutter test integration_test/app_test.dart -d macos   # or linux, windows
```

- All groups run from `integration_test/app_test.dart`. To run one test, add
  `--plain-name 'CAP-1'`.
- Nothing is read from or written to your settings, keychain or transcripts.
- A window opens and drives itself; you do not need to click or focus it.
- On a headless Linux machine, prefix the command with `xvfb-run -a`.
- CI runs the suite through `.github/workflows/desktop-tests.yml`.
