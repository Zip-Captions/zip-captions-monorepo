# Unit 14 Tier A, mobile - Domain Entities

## Test world

Each test composes `ProviderScope` and `ZipCaptionsApp` itself. `runZipCaptions` is not called.

| Part | In the test |
|---|---|
| Speech engine | `ScriptedSttEngine`, in test code only: `requiresMicrophone` is true; the test emits results and errors |
| Microphone permission | Real: `permission_handler` and the system dialog |
| Device lock check | `deviceSecuredProvider` overridden (secured unless the test says otherwise) |
| Preferences, transcript database | In memory, fresh per test |
| Supabase and auth | Not initialised; faked where a provider needs a client |
| Audio device and language pack services | Fakes |
| Wake lock, external links | Recording fakes |
| Inactivity timeout | Shortened by provider override in its one test |

No production code changes. A flow the test cannot reach is raised with the owner.
