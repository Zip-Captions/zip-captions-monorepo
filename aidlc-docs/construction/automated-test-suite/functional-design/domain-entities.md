# Unit 14 Tier A, desktop - Domain Entities (the test world)

`zip_broadcast` only. Production code and `zip_core` do not change.

## Test app

The real `ZipBroadcastApp`, router and shell inside a `ProviderScope` with `retry: noProviderRetry`, as `main.dart` builds it. `main.dart` itself is not called. `zbRouter` is a global, so every test starts by returning it to `/`.

Window size is fixed per test: wider than 768 logical pixels shows the navigation rail, narrower shows the drawer and app bar.

## Test world

One object built fresh for each test. It holds every fake, so a test can script behaviour and read what was recorded. Nothing survives into the next test.

| Seam | Replacement | Records or scripts |
|---|---|---|
| `SharedPreferences` / `sharedPreferencesProvider` | In-memory mock values | Seeded settings |
| Secure storage (a static field, not a provider) | The plugin's in-memory test values | OBS password |
| `transcriptRepositoryProvider` | Repository over an in-memory database | Session and segment counts |
| `sttEngineFactoryProvider` | One `MockSttEngine` per input id | Calls; scripted results; init and start failure |
| `wakeLockServiceProvider` | `FakeWakeLockService`, extended to count | Acquire, pause, release |
| `captioningStarterProvider` | The real `BroadcastCaptioningStarter` | - |
| `authServiceProvider` | Fake auth | Signed in or out |
| `broadcastIdentityRepositoryProvider` | Fake | One fixed id; scripted failure |
| `iceServerProviderProvider` | Fake | Empty list; scripted failure |
| `signalingServiceProvider` | Fake with a fake status channel | Publish calls; scripted failure |
| `broadcastTransportFactoryProvider` | Fake transport | Start, stop, messages; scripted viewers and start failure |
| `supabaseClientProvider` | Not overridden: reaching it fails the test | - |
| `obsWebSocketTargetProvider` | `MockObsWebSocketTarget` | Connection status; sent count |
| `overlayWindowControllerProvider`, `popOutWindowControllerProvider` | Real controller over a recording window service, fake enumerator and silent close channel | Window calls; scripted open failure and close |
| `displayListProvider` | Scripted list | Two displays by default |
| Browser source | **Not replaced.** Real loopback server on a free port | A test client counts events |

Fonts are not fetched at run time, matching `main.dart`.

## Where the code lives

- `packages/zip_broadcast/integration_test/`: one entry point that runs all groups, plus the test world.
- Existing fakes in `test/helpers/` are reused, not copied. Fakes now private to one widget test move to `test/helpers/` only if reused.

## Dev dependencies

`integration_test: sdk: flutter`, as the unit allows. The in-memory database also needs a `drift` entry under `dev_dependencies`. It is already in the workspace lock through `zip_core`, so no new package is resolved.
