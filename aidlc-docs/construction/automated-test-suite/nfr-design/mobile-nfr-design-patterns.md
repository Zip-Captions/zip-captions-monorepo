# Unit 14 Tier A, mobile - NFR Design Patterns

## Clean state per test

| Platform | Mechanism |
|---|---|
| Android | AndroidX Test Orchestrator with `clearPackageData`: each test gets its own process and cleared app data, so permissions start unasked |
| iOS Simulator | `patrol test --full-isolation`. Patrol calls it experimental and may remove it; if it proves unreliable, raise it with the owner before iOS joins CI |

## Determinism

- The scripted engine emits only when the test says so; the test waits for a named screen condition with a bounded timeout.
- Permission dialogs are awaited, never assumed or skipped: no `if dialog visible` branches.
- The inactivity timeout is shortened by override; no other test depends on a clock.
- No retries. Analytics off.

## No caption text in output

Patrol prints each test step, including text finders. Tests never find or assert by caption text: they use markers only for emission and check counts, keys and states.

## Release builds stay clean

A script lists the release APK's dex packages and fails on `pl.leancode.patrol`, `org.http4k`, `io.ktor` or `com.squareup.okhttp`. It first confirms the listing is non-empty and contains the app's own package, so a broken tool cannot pass it. If the release app already carries one of these libraries for another reason, stop and ask.

## Time

Cache pub and Gradle. The emulator starts with no window, audio or boot animation, and KVM enabled.
