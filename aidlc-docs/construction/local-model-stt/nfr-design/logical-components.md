# Unit 15 Logical Components

Component view of where the NFR patterns apply. Package placement follows the unit definition: `zip_core` holds the logic, the apps hold registration, screens and strings. Names are working names for Code Generation.

| Component | Package | Role | Pattern from `nfr-design.md` | Failure domain and blast radius |
|---|---|---|---|---|
| `CatalogRepository` | zip_core | Loads and validates the bundled catalog JSON (BR2.1, BR2.2) | Round-trip (TP-5) | App start; a bad catalog means no local model, device recogniser on phones |
| `SelectionResolver` | zip_core | Pure function: choice, catalog, device, install state, language to `SelectionResult` | Deterministic (TP-1 to TP-3) | None (pure) |
| `PhysicalMemoryProbe` | zip_core | Bytes or null per platform; `/proc/meminfo` on Linux | Section 4 | Returns null on any failure |
| `DeviceProfile` | zip_core | Platform, architecture, OS, memory (nullable) | | |
| `ModelInstaller` | zip_core | Download (main isolate, `dio`), then worker isolate: digest, bzip2 to tar, entry copy, manifest last | Section 1 install pipeline; durability | A failed install leaves no installed model; temporary files removed |
| `InstallWorker` | zip_core | The worker isolate and its progress messages | Bounded memory; streaming | Dies with the install; the main isolate sees `failed` |
| `ReadinessChecker` | zip_core | Manifest, sizes at start, hashes on load failure or on demand | Functional Design section 4 | Reports `corrupt` or `loadFailed` |
| `PcmCaptureService` | zip_core | `record` 7.2.0; PCM16 16 kHz mono; odd-length carry; interruption and multi-device capability | TP-7; section 3 | One capture per input; its failure is that input's failure |
| `RecogniserClient` | zip_core | Main-isolate handle: `load`, `openStream`, `feed`, `finishStream`, `closeStream`, `dispose`; exit and error ports | Section 1 protocol; host failure | Failure surfaces through `SttErrorSource` |
| `RecogniserHost` | zip_core | The isolate: model, recogniser, streams, queue, emission, round robin; logic in a plain class | Sections 1, 3, 4 | The whole local engine for the app; a crash restarts once, then stops the session |
| `LocalSttEngine` | zip_core | Implements `SttEngine` and `SttErrorSource`; one per input; shares one host | Emission rule (TP-8); `behind` mapping | One input |
| `SilencePolicy` | zip_core | One setting: enabled, minutes 1 to 60 (BR8.1); timer restarted by delivered results | TP-9, TP-10 | The session timer only |
| `localSttLog` | zip_core | The only logging path for this unit's code; typed fields | Section 2 | None |
| Engine registration, first-run step, download and model views, picker, notices, ARB strings | zip_captions, zip_broadcast | Per `frontend-components.md` | Preparing spinner (PERF-03); "captions are behind" notice | Per screen |
| ZB input state machine and silence pause | zip_broadcast | Per-input states; session derived from inputs (BR12.x) | TP-14 | One input; all inputs in error pauses the session |
| Build and Test harness | outside `packages/` | Delay, memory and temperature sampling | Section 5 | Not shipped |

## Shared resources

- **One loaded model per app**, in one `RecogniserHost`, shared by all streams. Roughly 1 GB on phones. Released when the last engine is disposed (BR11.5).
- **App-private model directory** (about 0.7 GB installed), created and removed only by `ModelInstaller`.
- **Constants** held together in `zip_core`: `localEngineThreads = 4`, `maxBroadcastInputs = 4`, `maxBehindSeconds = 5`, `leadInSeconds = 0.5`, the label thresholds.

## Dependency direction

`CatalogRepository`, `SelectionResolver`, `ReadinessChecker`, `ModelInstaller` and `PhysicalMemoryProbe` depend on no engine code. `LocalSttEngine` depends on `RecogniserClient` and `PcmCaptureService` through interfaces, so tests substitute fakes. The apps depend on `zip_core`; `zip_core` depends on neither app.
