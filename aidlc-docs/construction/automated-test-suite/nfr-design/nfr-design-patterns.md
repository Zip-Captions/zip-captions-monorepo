# Unit 14 Tier A, desktop - NFR Design Patterns

## Determinism

- **Wait for a condition.** One helper pumps frames until a finder or recorded fake call matches, with a 10 second limit, and fails with the condition's name. `pumpAndSettle` is not relied on: the live dashboard has a one-second ticker and spinners animate forever.
- **Frames do not depend on the window.** `pump()` completes only when a frame is drawn, and macOS delivers none to a window that is not being displayed. `support/frame_keeper.dart` draws an overdue frame itself (found and proven 2026-12-07: with the window hidden, 3 of 3 runs hung without it; 8 of 8 passed with it).
- **No timed sources.** Results, failures, viewers and window events happen only when the test triggers them.
- **Fresh world per test.** New fakes, stores and `ProviderScope`; teardown disposes the app tree, which stops the browser source, and returns the router to `/`.
- **Free port.** Bind port 0, read the number, release it, and seed it as the browser source port.

## Speed

- **One build per job.** A single entry point, `integration_test/app_test.dart`, registers all groups. Separate files would rebuild and relaunch the app for each.
- **Test step limit** of 10 minutes inside the 20 minute job limit, so a hang reports as a test failure. The 3 minute target is read from the log, not enforced.

## Output safety

- Marker strings are synthetic; assertions compare counts and states.
- The tests do not start the app's log listener.
- The job log is the only record. No artifact upload step.

## To prove early in Code Generation

These are assumptions. The first steps of the plan check them on macOS before the flows are written:

1. The in-memory database and mock storage work inside a desktop integration test.
2. Setting the test view size switches between rail and drawer layouts.
3. Disposing the app tree releases the browser source port.
