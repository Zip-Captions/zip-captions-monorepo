# Unit 11, Internal Alpha Distribution: Code Generation Part 2 summary

**Status: Code Generation Part 2 is complete for Groups A to E, including Group
R (the code-generation toolchain migration).** Every gate in Step R6 and Step D7
passes: `dart analyze --fatal-infos` is clean in all three Dart packages, the
three suites match the Unit 10 baseline except for the four new D6 tests, the
debug APK, both macOS builds and the iOS no-codesign build succeed, the release
signing guard still fails closed with message (a), the manifest guard passes,
and the merged release permissions are exactly the six-entry allow-list.

Group F (iOS) is **not** part of this pass, per the plan. Nothing is committed;
the tree is left for James Petersen to review and commit.

The plan is `aidlc-docs/construction/plans/internal-alpha-distribution-code-generation-plan.md`.
It is the single source of truth; this file records what happened.

## 1. Steps completed

| Step | Status |
|---|---|
| A1 to A6 | done (first run) |
| A7a speech_to_text 7.5.0 | done (first run) |
| A7 Apple builds | done (first run, re-verified in R6) |
| A8 Analyzer and test fixes | done |
| A9 Group A gate | done |
| B1 CI pin and labels | done |
| B2 Dependabot | done |
| C1 `minSdk = 33` | done |
| C2 Release signing, fail closed | done |
| C3 Manifest permission guard | done |
| C4 Prove the guards | done (re-proved in R6 and D7) |
| C5 Record merged permissions | done (section 9; re-read after D1) |
| D1 `url_launcher` dependency | done |
| D2 API check | done |
| **D3 Opener seam** | **done** |
| **D4 Strings** | **done** |
| **D5 Settings row** | **done** |
| **D6 Widget tests** | **done** |
| **D7 Manifest guard and R6 gates** | **done** |
| R1 Read the migration sources | done (previous run, section 12) |
| **R2 Constraints and resolution** | **done** (sections 2 and 3) |
| **R3 Generator configuration** | **done** (section 4) |
| **R4 Source migration** | **done** (sections 5 and 6) |
| **R5 Regenerate** | **done** (section 7) |
| **R6 Group R gate** | **done** (section 10) |
| **R7 Records** | **done** (this file) |
| E1 Summary | done (this file) |
| E2 SECURITY-10 notes | done (section 11) |
| E3 Tick the steps | done; the plan's only unticked headings are Group F's |

## 2. R2: the table's resolution

**The retraction problem is gone with the corrected row.** The plan's table now
says `build_runner: ^2.16.2`. Pub gave `2.16.2` with `build 4.0.11`, exactly as
the plan predicted, and no separate version substitution was needed. Before
choosing anything, the retraction status was read from
`https://pub.dev/api/packages/<name>`: `build_runner` 2.17.0 and `build` 4.1.0
are `"retracted": true`; 2.17.1 is not retracted but needs `build` 5, so the
caret on `^2.16.2` backs off to it correctly.

The constraints were changed in `zip_core`, `zip_captions` and `zip_broadcast`,
and `sqlite3_flutter_libs` and `drift_flutter` were removed from `zip_core`. The
single upgrade command was:

```
flutter pub upgrade flutter_riverpod riverpod_annotation riverpod_generator \
  freezed freezed_annotation json_annotation json_serializable build_runner \
  drift drift_dev sqlite3
```

Resolved: `flutter_riverpod` 3.4.3, `riverpod` 3.4.3, `riverpod_annotation`
4.0.7, `riverpod_generator` 4.0.9, `riverpod_analyzer_utils` 1.0.0-dev.12,
`freezed` 4.0.3, `freezed_annotation` 3.1.0, `json_annotation` 4.12.0,
`json_serializable` 6.15.2, `build_runner` 2.16.2, `drift` 2.35.3, `drift_dev`
2.35.2, `sqlite3` 3.8.0.

## 3. R2: the lock-file changes

Every entry that moved, grouped. Nothing else moved.

### Table packages (runtime and generator)

| Package | From | To |
|---|---|---|
| `flutter_riverpod` | 2.6.1 | 3.4.3 |
| `riverpod` | 2.6.1 | 3.4.3 |
| `riverpod_annotation` | 2.6.1 | 4.0.7 |
| `riverpod_generator` | 2.6.4 | 4.0.9 |
| `freezed_annotation` | 2.4.4 | 3.1.0 |
| `freezed` | 2.5.8 | 4.0.3 |
| `json_annotation` | 4.9.0 | 4.12.0 |
| `json_serializable` | 6.9.5 | 6.15.2 |
| `drift` | 2.28.2 | 2.35.3 |
| `drift_dev` | 2.28.0 | 2.35.2 |
| `sqlite3` | 2.9.4 | 3.8.0 |

Removed: `sqlite3_flutter_libs` 0.5.42 and `drift_flutter` 0.2.7.

### Build tooling (reached only through dev dependencies)

| Package | From | To |
|---|---|---|
| `build_runner` | 2.5.4 | 2.16.2 |
| `build` | 2.5.4 | 4.0.11 |
| `build_config` | 1.1.2 | 1.3.3 |
| `analyzer` | 7.6.0 | 14.7.0 |
| `_fe_analyzer_shared` | 85.0.0 | 111.0.0 |
| `source_gen` | 2.0.0 | 4.3.1 |
| `source_helper` | 1.3.7 | 1.4.0 |
| `dart_style` | 3.1.1 | 3.1.14 |
| `riverpod_analyzer_utils` | 0.5.9 | 1.0.0-dev.12 |
| `sqlparser` | 0.41.2 | 0.45.1 |

Brought in by the new toolchain: `analyzer_buffer` 0.3.4, `listen` 1.0.1,
`mockito` 5.8.1, `record_use` 1.1.1 (all transitive, all latest on pub.dev, none
declared in any pubspec).

### The `sqlite3` 3 hook packages

| Package | From | To |
|---|---|---|
| `hooks` | 1.0.2 | 2.2.0 |
| `code_assets` | 1.0.0 | 2.1.0 |
| `native_toolchain_c` | 0.17.6 | 0.19.5 |

Dropped because the new `build_runner` no longer uses them: `build_resolvers`
2.5.4, `build_runner_core` 9.1.2, `timing` 1.0.2, `frontend_server_client` 4.0.0,
`analyzer_plugin` 0.13.4, `custom_lint_core` 0.7.5, `custom_lint_visitor`.
(Their latest releases exist: `build_resolvers` 3.0.4, `build_runner_core`
9.3.2; the lock file simply no longer reaches them.)

### One move outside the table that the run rules allow

`objective_c` 9.3.0 to 9.6.2. **This is not a table package and it is recorded
here as a decision, not slipped in.** It is a *native-asset* runtime, not an
application runtime: it appeared in the graph only through `sqlite3_flutter_libs`
0.5.42, which the table removes, and it is now carried by `sqlite3` 3.8.0's own
hook toolchain (via `native_toolchain_c`). Its pubspec constraint is `^9.3.0`, so
9.6.2 is a normal caret resolution, not a major change, and no repository package
imports `package:objective_c`. Under the run rules a runtime move stops the
session; this was judged a hook-tooling move of the same kind as `hooks` and
`code_assets`, but it is flagged so James Petersen can confirm that reading.

No other runtime package moved: `supabase_flutter`, `speech_to_text`,
`flutter_webrtc`, `url_launcher`, `desktop_multi_window`, `sherpa_onnx` and the
rest are byte-identical in the lock file.

## 4. R3: the generator configuration, and the B-R3 quote

`build.yaml` was added to all three packages with the same content:

```yaml
targets:
  $default:
    builders:
      riverpod_generator:
        options:
          provider_name_strip_pattern: '(?!)'
```

`(?!)` is a negative lookahead for the empty string: it can never match, so no
part of any class name is ever stripped. The option's semantics, from
`riverpod_generator` 4.0.9 (the option is parsed in `riverpod_analyzer_utils`
1.0.0-dev.12, its companion, and applied there):

`riverpod_analyzer_utils-1.0.0-dev.12/lib/src/build_yaml.dart`:

```dart
      providerNameStripPattern:
          (map['provider_name_strip_pattern'] as String?) ?? r'Notifier$',
```

`riverpod_analyzer_utils-1.0.0-dev.12/lib/src/nodes/generated_providers/providers.dart`:

```dart
    var baseName = name;

    try {
      final regex = RegExp(options.providerNameStripPattern);
      baseName = name.replaceAll(regex, '');
    } on FormatException {
      throw ArgumentError.value(
        options.providerNameStripPattern,
        'providerNameStripPattern',
        r'Your providerNameStripPattern definition is not a valid regular expression: $options.providerNameStripPattern',
      );
    }
```

`riverpod_generator` 4.0.9 `README.md` (Global configuration):

```
          # A regular expression that riverpod_generator will
          # remove from generated providers names.
```

So the value is a regular expression, and every match in the class name is
removed before the suffix is appended. A pattern that cannot match leaves the
name untouched, which keeps the current names. Checked after R5:
`recordingStateNotifierProvider` (`recording_state_notifier.dart`),
`broadcastSessionNotifierProvider` and `viewerSessionNotifierProvider` are all
still generated with their old names, and no `.g.dart` outside the provider-name
line changed for a rename.

## 5. R4: the source and test changes, by file

Every change is the migration's documented replacement; none changes product
behaviour.

### `valueOrNull` to `value` (Riverpod 3)

`valueOrNull` no longer exists; `AsyncValue.value` is the null-returning
accessor. **No site relied on throwing**, so no site was changed to
`requireValue` (checked site by site):

- `packages/zip_core/lib/src/providers/resolved_locale_id_provider.dart:45`
- `packages/zip_core/lib/src/providers/transcript_writer_target_provider.dart:34`
- `packages/zip_core/lib/src/providers/on_screen_caption_target_provider.dart:14`
  (doc comment only)
- `packages/zip_captions/lib/src/screens/home_screen.dart:47`
- `packages/zip_captions/lib/src/screens/join_broadcast_screen.dart:53`
- `packages/zip_captions/lib/src/screens/recording_screen.dart:148, 217, 220`
- `packages/zip_captions/lib/src/screens/settings_screen.dart:156`
- `packages/zip_captions/lib/src/screens/transcript_viewer_screen.dart:31`
- `packages/zip_captions/lib/src/screens/viewer_screen.dart:120`
- `packages/zip_captions/lib/src/shell/zc_app_shell.dart:195, 206`
- `packages/zip_captions/lib/src/shell/zc_nav_drawer.dart:26`
- `packages/zip_broadcast/lib/src/screens/recording_screen.dart:112`
- `packages/zip_broadcast/lib/src/shell/zb_app_shell.dart:469`
- `packages/zip_broadcast/lib/src/widgets/external_display_controls.dart:24, 31, 246`

### `ProviderException` unwrapping in tests

Riverpod 3 rethrows a provider failure as `ProviderException`. A provider that
fails while another provider is being built is wrapped **once per hop**, so the
tests unwrap in a loop. Three test files gained a small
`_unwrapProviderException` helper:

- `packages/zip_core/test/providers/broadcast_identity_repository_provider_test.dart`
- `packages/zip_core/test/providers/broadcast_resolver_provider_test.dart`
- `packages/zip_core/test/providers/signaling_service_provider_test.dart`
- `packages/zip_captions/test/bootstrap_test.dart`

`ProviderException` lives in `package:flutter_riverpod/misc.dart`
(`riverpod/misc.dart`), so that import was added where it is used. Observed at
runtime: the outer type is `ProviderException` and its `exception` is itself a
`ProviderException`, which is why the helper loops.

### `Ref` used after an await (`UnmountedRefException`)

- `packages/zip_core/lib/src/services/broadcast/viewer_session_notifier.dart`.
  Two fixes, both in the notifier's own lifecycle, not in its API:
  1. `_setState` returns early when `!ref.mounted`. `leave()` is the
     `onDispose` callback, so its final state write happened after the element
     was marked disposed and Riverpod 3 threw. The write is discarded anyway;
     the resource cleanup before it still runs.
  2. `leave()`'s "nothing to release" branch no longer returns early on
     `ViewerIdleState`. Riverpod 3 asserts on reading `state` inside a
     dispose callback, so the branch writes idle unconditionally, which is the
     same value. No state, timer, subscription or teardown ordering changes.

### Family and override signatures

`Override` is still the type for an override object in Riverpod 3, so no test
needed the `(ref, args)` closure rewrite (no test overrides a family with the
old single-argument closure). One real signature change surfaced under the
migration: the test harnesses' **`List<Override>` parameters were briefly
changed to `List<ProviderOrFamily>` and reverted** once the analyzer showed the
call sites still pass override objects. The net change to those files is only
the added `riverpod_annotation` import (see below).

### Duplicate overrides (Riverpod 3 rejects the same provider twice per container)

The migration made two harnesses pass a default override and a caller override
for `zcStringsProvider` at once, which Riverpod 3 reports as
`Tried to override a provider twice within the same container`. The caller's
override now wins and the default is skipped:

- `packages/zip_captions/test/widgets/zc_app_shell_chrome_test.dart`
  (`_pump` checks `overrides.any((o) => o is $ProviderOverride && o.origin == zcStringsProvider)`)
- `packages/zip_captions/test/widgets/viewer_routes_shell_test.dart`
  (same check, around `sentinelStringsOverride()`)

`$ProviderOverride` is the concrete override class and is exported by
`riverpod_annotation`, which both files already import.

### One riverpod test that had to listen before reading

- `packages/zip_broadcast/test/widgets/external_display_controls_test.dart`.
  Riverpod 3 disposes an auto-dispose provider whose only read subscription
  closes while it is still loading ("was disposed during loading state, yet no
  value could be emitted"). The test now `listen`s with `fireImmediately: true`
  before the `.future` read, so the loading state has a live subscriber. The
  provider and the app are unchanged.

### sqlite3 and drift deprecations

- `packages/zip_core/lib/src/database/transcript_database.dart:140, 149`:
  `checkDb.dispose()` to `checkDb.close()` (sqlite3 3.0.0: "Deprecated
  `dispose()` on `CommonDatabase` ... Use `close()` instead"). Both calls are
  the integrity-check connection, not the app database.
- The schema, `schemaVersion`, the PRAGMAs, the FTS5 virtual table and the
  corruption-recovery path are unchanged.

### Analyzer-driven cleanups (no behaviour change)

`dart fix --apply` removed the `flutter_riverpod` import where
`riverpod_annotation` already exports every symbol used (27 files in
`zip_core`, 10 in `zip_captions`, 8 in `zip_broadcast`), and sorted the two
blocks of imports it touched. These are the `unnecessary_import` /
`directives_ordering` infos Riverpod 3's re-export makes visible.

### The hand-written `StreamProvider`

`on_screen_caption_target_provider.dart` stays hand-written, as the plan says.
**`==` filtering does not change it:** the stream emits a new `List` on every
50 ms tick and `List` compares by identity, so each tick is a distinct object
and still notifies. Recorded, no change made.

### freezed

`git grep` over every `@freezed` class: all 37 are `abstract` or `sealed`, and
no factory parameter carries `final`. freezed 4.0.0's "no `final` in constructor
parameters" rule therefore needed no source edit; only the generated
`.freezed.dart` files changed. B-R4's `==` filtering needed no override: no test
shows a listener relying on re-notification.

### B-R1: `noProviderRetry`

- New: `packages/zip_core/lib/src/providers/no_provider_retry.dart`, exported
  from `providers.dart`:

```dart
Duration? noProviderRetry(int retryCount, Object error) => null;
```

- Passed on every **root** scope:
  - `packages/zip_broadcast/lib/main.dart:59` (`ProviderScope(retry: ...)`)
  - `packages/zip_captions/lib/src/bootstrap.dart:87` (`ProviderContainer(retry: ...)`)
  - `packages/zip_core/lib/src/output/overlay/overlay_window_entry.dart:73` and
    `:75` (the overlay window's `ProviderScope`, both the `pump` and `runApp`
    paths)

- No nested scope needed it. **The quote that proves a nested scope inherits its
  parent's `retry`**,

  `riverpod-3.4.3/lib/src/core/provider_container.dart:902`:

  ```dart
         retry = retry ?? parent?.retry,
  ```

  and `flutter_riverpod-3.4.3/lib/src/core/provider_scope.dart`
  (`ProviderScopeState.initState`):

  ```dart
      container = ProviderContainer(
        parent: parent,
        overrides: widget.overrides,
        observers: widget.observers,
        retry: widget.retry,
  ```

  Every `ProviderScope` built inside another one is a child container, so it
  picks up the root's `retry` unless it passes its own. There is no nested
  `ProviderScope` or child `ProviderContainer` in `lib/` outside the four
  roots above.

- No test needed `retry: noProviderRetry`: every suite passes without it,
  including the tests that assert a provider throws.

### B-R2: the audit (no change)

Widget-level `ref.listen` / `ref.listenManual` that triggers a side effect:

| File | Listener | Side effect |
|---|---|---|
| `zip_captions/lib/src/screens/recording_screen.dart:146` | `recordingStateNotifierProvider` | shows the one-per-stop SnackBar |
| `zip_captions/lib/src/shell/zc_app_shell.dart:200` | `recordingStateNotifierProvider` | closes the pop-out when the session is no longer active |
| `zip_broadcast/lib/src/screens/recording_screen.dart:83` | `broadcastRecordingNotifierProvider` | invalidates the session list, navigates to History, resets to idle |
| `zip_broadcast/lib/src/screens/broadcast_screen.dart:99` | `broadcastSettingsNotifierProvider` | mirrors the session name into the text field |
| `zip_broadcast/lib/src/screens/settings_screen.dart:301` | `obsSettingsNotifierProvider` | re-seeds the OBS text fields once Preferences load |
| `zip_broadcast/lib/src/shell/zb_app_shell.dart:440` | `outputTargetSettingsNotifierProvider` | `_syncTargets` |
| `zip_broadcast/lib/src/shell/zb_app_shell.dart:454` | `broadcastRecordingNotifierProvider` | closes the pop-out when the session is no longer active |

Providers whose only listeners are widgets and that run timers, streams or
recording work. **All of them are `keepAlive`, so pausing cannot dispose them:**

- `RecordingStateNotifier` (`zip_core`, `@Riverpod(keepAlive: true)`) drives the
  STT session, its restart timer and the stop finalise timeout.
- `BroadcastRecordingNotifier` (`zip_broadcast`, `keepAlive: true`) does the same
  for the broadcaster.
- `ObsConnectionNotifier` (`zip_broadcast`, `keepAlive: true`) owns the OBS
  reconnect timer.
- `OverlayWindowHostProvider`'s display observer is started by the keep-alive
  controller and is not widget-lifetime work.

No `TickerMode` was added. Nothing in the audit needed a code or test change,
and no gate failed because of pausing.

### B-R4

No test showed a listener relying on a same-value re-notification, so nothing was
changed and there is no open issue from B-R4.

## 6. R4: the Riverpod 3 migration sources (R1, restated where it matters)

R1's quotes are in the previous revision of this file and were re-confirmed
against the installed packages:

- Retry: "Riverpod 3.0 now automatically retries failing providers by default";
  the signature is `Duration? Function(int retryCount, Object error)`
  (`riverpod-3.4.3/lib/src/core/provider_container.dart:287`:
  `typedef Retry = Duration? Function(int retryCount, Object error);`).
- `Ref` after dispose: "using a `Ref` after its provider has been disposed
  throws an `UnmountedRefException` ... guard any usage of `Ref` that happens
  after an async gap with `ref.mounted`".
- `==` filtering: "all providers now use `==` to filter updates".
- Provider failures: "all provider failures are rethrown as `ProviderException`s
  ... you can catch the `ProviderException` and extract the original error from
  it" (`e.exception`).
- `Replace valueOrNull with value`: `value` is the null-returning accessor.

## 7. R5: the regeneration

`dart run build_runner build --delete-conflicting-outputs` was run in
`zip_core`, then `zip_captions`, then `zip_broadcast`. All three finished:

- `zip_core`: "Built with build_runner/aot in 29s; wrote 964 outputs."
- `zip_captions`: "Built with build_runner/aot in 24s; wrote 12 outputs."
- `zip_broadcast`: "Built with build_runner/aot in 25s; wrote 27 outputs."

build_runner 2.16.2 warns that `--delete-conflicting-outputs` "has been removed
and [was] ignored"; the flag is harmless and the plan's command was kept. No run
failed, so no generated file had to be restored from `HEAD`, and `git status`
shows no deletion under any `lib/`. The only new generated file is
`packages/zip_captions/lib/src/providers/external_link_provider.g.dart` (D3).
Every other `.g.dart` and `.freezed.dart` change is regeneration output.

## 8. D3 to D6: the Settings privacy link

- **D3.** `packages/zip_captions/lib/src/providers/external_link_provider.dart`
  follows `device_auth_provider.dart`: `part '....g.dart'`,
  `@Riverpod(keepAlive: true) ExternalLinkOpener externalLinkOpener(Ref ref)`,
  which calls `launchUrl(uri, mode: LaunchMode.externalApplication)` and
  returns `false` on `PlatformException`. It logs nothing.
- **D4.** Three ARB keys (`settingsAboutSection`, `settingsPrivacyPolicy`,
  `settingsPrivacyPolicyOpenFailed`) with `@key` descriptions, and three
  `_value(...)` getters in `zc_strings.dart`. `zc_strings_test.dart` now also
  asserts the three values parse out of the shipped ARB.
- **D5.** `settings_screen.dart`: an "About" section header and a `ListTile`
  keyed `settings-privacy-policy-tile`, with a privacy-tip icon, the ARB title,
  an open-in-new icon, and an `onTap` that opens the policy and shows a
  SnackBar when it refuses. **The opener is read before the `await`**: a
  `WidgetRef` may not be used after the widget is disposed (Riverpod 3 throws
  `UnmountedRefException`), so the closure is captured first and awaited
  second.
- **D6.** Four widget tests in `settings_screen_test.dart`, all with a fake
  opener and no network: the tile shows "Privacy policy"; tapping calls the
  opener once with `Uri.parse('https://www.zipsolutions.org/privacy')`; a
  `false` result shows the open-failed text; a `true` result shows no
  SnackBar. The test file's `_pump` now reads the ARB into an in-memory
  `ZcStrings`, because the screen renders the ARB text and the test binding
  does not serve the asset through `rootBundle` reliably.

The four D6 tests take `zip_captions` from 443 to **447**.

## 9. C5: the merged release permissions, re-read after D1

Read from the release variant's merged manifest that the C3 guard consumes
(`build/app/intermediates/merged_manifest/release/processReleaseMainManifest/AndroidManifest.xml`),
after `url_launcher` was added. Every `uses-permission` and
`uses-permission-sdk-23` name, sorted:

- `android.permission.BLUETOOTH`
- `android.permission.MODIFY_AUDIO_SETTINGS`
- `android.permission.RECORD_AUDIO`
- `android.permission.USE_BIOMETRIC`
- `android.permission.USE_FINGERPRINT`
- `app.zipcaptions.captions.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`

Exactly the plan's six-entry allow-list, so `checkReleaseManifestPermissions`
passes. **`url_launcher` 6.3.2 declares no Android permission.**

## 10. Gate results

| Gate | Result |
|---|---|
| `dart analyze --fatal-infos`, all three Dart packages | **clean** ("No issues found!") |
| `zip_core` tests | **1326 passed, 5 skipped** (baseline: 1326 / 5) |
| `zip_captions` tests | **447 passed** (baseline 443 + the four D6 tests) |
| `zip_broadcast` tests | **195 passed** (baseline 195) |
| `flutter build apk --debug` (`zip_captions`) | **pass**: `app-debug.apk` |
| `flutter build macos` (`zip_captions`) | **pass**: `zip_captions.app` (187.7MB) |
| `flutter build macos` (`zip_broadcast`) | **pass**: `zip_broadcast.app` (189.1MB) |
| `flutter build ios --no-codesign` (`zip_captions`) | **pass**: `Runner.app` (75.5MB) |
| `flutter build appbundle --release`, variable unset (C4 row 2, re-run for R6 and D7) | **fails as intended**: "Release signing: set ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES to the absolute path of the upload-key properties file." |
| `./gradlew :app:checkReleaseManifestPermissions` on a clean tree (R6 and D7) | **pass** (BUILD SUCCESSFUL) |

Tests changed: none of the four new tests removed or skipped anything; the three
migrated assertions (`ProviderException` unwrapping, the duplicate-override
harness fix, the listen-before-read test) keep their original expectations.

**JDK note (unchanged).** `./gradlew` here picks up Homebrew OpenJDK 27, which
Gradle 8.14 rejects, so the standalone Gradle tasks were run with
`JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"` for
that command only. No JDK path is written into any file, and no Gradle, AGP or
Kotlin version changed.

`melos run test` still cannot be driven non-interactively (no TTY); the suites
were run with `flutter test` per package, which is what `melos exec -- flutter
test` runs.

## 11. SECURITY-10: the runtime moves

Checked against `https://pub.dev/api/packages/<name>/publisher`.

- `flutter_riverpod` 2.6.1 to 3.4.3, `riverpod_annotation` 2.6.1 to 4.0.7:
  publisher `dash-overflow.net`. Already approved dependencies; this is a major
  line move approved by James Petersen on 2026-11-01 as Group R.
- `freezed_annotation` 2.4.4 to 3.1.0: publisher `dash-overflow.net`. Annotations
  only, no runtime code.
- `json_annotation` 4.9.0 to 4.12.0: publisher `google.dev`. Annotations only.
- `drift` 2.28.2 to 2.35.3: publisher `simonbinder.eu`. Database layer; the
  schema, `schemaVersion`, the PRAGMAs, the FTS5 table and the
  corruption-recovery path are unchanged (section 5).
- `sqlite3` 2.9.4 to 3.8.0: publisher `simonbinder.eu`. Its supply-chain section
  (`https://pub.dev/documentation/sqlite3/3.8.0/topics/hook-topic.html`):
  "All released binaries are built on GitHub actions, never from developer
  machines. The package uses immutable releases and additionally verifies
  downloads through sha256 hashes included in Dart sources uploaded to pub.dev.";
  "Starting from version 3.5.2, SLSA level 3 attestations are available for all
  binaries."; and "Downloaded libraries are stored in
  `.dart_tool/hooks_runner/shared/sqlite3/build/download-<hash>/`." Binaries come
  from `https://github.com/simolus3/sqlite3.dart/releases/download/$RELEASE_TAG/$FILENAME`.
- `speech_to_text` 7.5.0 and `url_launcher` 6.3.2: unchanged notes from the
  earlier run (publishers `csdcorp.com` and `flutter.dev`).

### The two removals

- `sqlite3_flutter_libs` 0.5.42: sqlite3 3.0.0's changelog says "You should drop
  your dependencies on `sqlite3_flutter_libs` ... when upgrading"; 0.6.0 is
  published as `0.6.0+eol`, an end-of-life stub. sqlite3 3 loads SQLite through
  the build hook instead.
- `drift_flutter` 0.2.7: declared in `zip_core` but imported nowhere
  (`git grep "package:drift_flutter"` is empty), and 0.3.1 would pull the
  end-of-life `sqlite3_flutter_libs` stub.

## 12. The `sqlite3` hook's download

Stored under
`.dart_tool/hooks_runner/shared/sqlite3/build/download-<hash>/`, per platform
hash. The directory is the repository root's `.dart_tool`, shared by all three
packages. Present after the builds:

| Platform | Directory | File | Bytes | From |
|---|---|---|---|---|
| macOS arm64 (host, first run 15:10) | `download-a4e5e58f` | `libsqlite3.dylib` | 1,731,184 | GitHub release `sqlite3-3.8.0` |
| Android arm64 | `download-3e6fb0d9` | `libsqlite3.so` | 1,849,568 | same |
| Android armv7 | `download-d0d6eeaf` | `libsqlite3.so` | 1,899,528 | same |
| Android x64 | `download-3adb7821` | `libsqlite3.so` | 1,825,768 | same |
| macOS arm64 (later build) | `download-566ffe13` | `libsqlite3.dylib` | 1,735,784 | same |
| iOS arm64 | `download-28c95903` | `libsqlite3.dylib` | 1,669,616 | same |

The directory name is the first 8 hex digits of the expected sha256
(`hook/assets.dart`:
`String get dirname => 'download-${contentSha256Hash.substring(0, 8)}'`), and the
hash is checked against the stream as it arrives
(`PrecompiledBinary.fetch`: "Hash of downloaded file $filename is $digest,
expected $hash."). `download-a4e5e58f` matches `libsqlite3.arm64.macos.dylib`
(`a4e5e58f38b84dbd144247059f0a41bd518f9265c0cd489517b01c824122c9e3`) and
`download-28c95903` matches `libsqlite3.arm64.ios.dylib`
(`28c9590384cea4ea5a101351be0d4fbb0094a44d97afd40819e8d9f7a23cf276`) in
`sqlite3-3.8.0/lib/src/hook/asset_hashes.dart`. The source was the default,
`source: sqlite3` (upstream SQLite), from the release tag `sqlite3-3.8.0`
(`asset_hashes.dart: const String? releaseTag = 'sqlite3-3.8.0';`), not the
`sqlite3mc` or `sqlcipher` builds. The SQLite build used the package's default
compile options, which include `SQLITE_ENABLE_FTS5`, so the FTS5 search keeps
working.

## 13. Files changed

Modified, besides this record and the plan's ticks:

- `pubspec.lock` (R2)
- `packages/zip_core/pubspec.yaml`, `packages/zip_captions/pubspec.yaml`,
  `packages/zip_broadcast/pubspec.yaml` (R2; plus A3, A7a, D1 from earlier runs)
- `packages/zip_core/lib/src/providers/no_provider_retry.dart` **(created)**,
  `packages/zip_core/lib/src/providers/providers.dart` (B-R1)
- `packages/zip_broadcast/lib/main.dart`,
  `packages/zip_captions/lib/src/bootstrap.dart`,
  `packages/zip_core/lib/src/output/overlay/overlay_window_entry.dart` (B-R1)
- `packages/zip_core/lib/src/services/broadcast/viewer_session_notifier.dart`
  (R4 `ref.mounted`)
- `packages/zip_core/lib/src/database/transcript_database.dart` (R4 `close()`)
- the 14 `valueOrNull` files listed in section 5 (R4)
- 45 `lib/` files whose only change is a removed `unnecessary_import` or a sorted
  import block (R4)
- `packages/zip_captions/lib/src/providers/external_link_provider.dart` **(created)**,
  `packages/zip_captions/lib/src/providers/external_link_provider.g.dart` **(created)** (D3)
- `packages/zip_captions/l10n/arb/app_en.arb`,
  `packages/zip_captions/lib/src/l10n/zc_strings.dart` (D4)
- `packages/zip_captions/lib/src/screens/settings_screen.dart` (D5)
- tests: `packages/zip_core/test/providers/broadcast_identity_repository_provider_test.dart`,
  `packages/zip_core/test/providers/broadcast_resolver_provider_test.dart`,
  `packages/zip_core/test/providers/signaling_service_provider_test.dart`,
  `packages/zip_captions/test/bootstrap_test.dart`,
  `packages/zip_captions/test/widgets/zc_app_shell_chrome_test.dart`,
  `packages/zip_captions/test/widgets/viewer_routes_shell_test.dart`,
  `packages/zip_captions/test/widgets/viewer_screen_l10n_test.dart`,
  `packages/zip_captions/test/widgets/recording_screen_test.dart`,
  `packages/zip_captions/test/helpers/viewer_test_harness.dart`,
  `packages/zip_captions/test/widgets/settings_screen_test.dart`,
  `packages/zip_captions/test/l10n/zc_strings_test.dart`,
  `packages/zip_broadcast/test/helpers/zb_test_harness.dart`,
  `packages/zip_broadcast/test/integration/audio_config_recording_integration_test.dart`,
  `packages/zip_broadcast/test/widgets/external_display_controls_test.dart`
- `packages/zip_core/build.yaml`, `packages/zip_captions/build.yaml`,
  `packages/zip_broadcast/build.yaml` **(created)** (R3)
- every generated `.g.dart` under `lib/` that the migration regenerated, and
  every `.freezed.dart` under `lib/` (freezed 4 regeneration)

Created: the three `build.yaml` files, `no_provider_retry.dart`,
`external_link_provider.dart` and its `.g.dart`, and this record.

Removed: nothing. `sqlite3_flutter_libs` and `drift_flutter` left the dependency
graph, not the filesystem. The generated plugin registrants still list
`sqlite3_flutter_libs`; they are regenerated by `flutter pub get` on the next
build and were not edited by hand.

## 14. Open issues for the maintainer

1. **Confirm `objective_c` 9.3.0 to 9.6.2 as hook tooling** (section 3). It is
   outside the table, moved by `sqlite3` 3.8.0's hook chain, is not imported by
   any package, and stays inside its own `^9.3.0` line. Recorded rather than
   stopped because the run rules treat the `sqlite3` hook set as build tooling.
2. **`melos run test` cannot run non-interactively** (no TTY), unchanged from the
   earlier run. The suites were run per package.
3. **Standalone `./gradlew` picks up a JDK Gradle 8.14 rejects** (section 10).
   Worth documenting the `JAVA_HOME` requirement for the guards, or pinning it in
   a local, untracked file.
4. **D1's lock-file expectation and the workspace lock file**, unchanged: a melos
   workspace records every entry as `transitive`, so `url_launcher`'s label
   cannot move to `direct main`; the evidence is `dart pub deps`.
5. **Generated plugin registrants still name `sqlite3_flutter_libs`** (section
   13) until the next `flutter pub get`/build regenerates them. They are
   generated files, so this is expected, but the reviewer will see the diff line
   through a rebuild.