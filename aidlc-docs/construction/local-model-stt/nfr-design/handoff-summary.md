# Handoff: NFR Design -> Infrastructure Design
**Unit**: local-model-stt (Unit 15)
**Date**: 2026-12-09

## Decisions Made
- One long-lived `RecogniserHost` isolate owns the model and all streams; decoding is driven by fed audio, results are sent only when the text changes; `localEngineThreads = 4`.
- Install: download on the main isolate, then a worker isolate streams bzip2 to a temporary tar on disk, copies entries in 1 MiB blocks, writes the manifest last. Measured on the Mac with the real archive: 3.9 s digest, 42 s bzip2, 1.4 s copy, 275 MB resident; phones estimated at 1.5 to 2.5 minutes (not measured).
- Archive safety: only regular files and directories; any link, absolute path, `..` or backslash rejects the whole archive.
- Falling behind: a 5 s queue per stream, drop the oldest audio, show a "captions are behind" notice; a session never ends for a slow patch.
- Physical memory: `device_info_plus` on Android, iOS, macOS, Windows; `/proc/meminfo` on Linux; unreadable counts as met; no platform channel.
- Temperature: a host-side Build and Test harness outside `packages/`; nothing extra ships.
- Logging only through `localSttLog` with typed fields (numbers, booleans, enum names).

## Key Entities / Components
| Name | Type | Constraint for Next Stage |
|---|---|---|
| Model files | Hosting | Upstream asset is `sherpa-onnx-nemotron-3.5-asr-streaming-0.6b-560ms-int8-2026-06-11.tar.bz2` (475,271,763 bytes, SHA-256 `c6bf5e0d...ae3a`, published by the GitHub release). Infrastructure Design chooses upstream or a project copy |
| Disk | Install | Peak about 1.4 GB; the confirmation says about 1.5 GB free (replaces 1.2 GB) |
| Dependencies | `sherpa_onnx` 2.0.3, `record` 7.2.0, `device_info_plus` | Drafts in `security-10-dependency-records.md` need approval before Code Generation |

## Constraints
- `SttEngine`, `SttResult` and the caption bus do not change.
- No recognised text in logs or test output; one logging helper.
- The approved NFR Requirements change only in REL-04 (1.5 GB) and PERF-03 (install shows progress and may take minutes), applied on approval.

## Open Questions for Next Stage
- Where the model files are hosted, and whether the OpenMDW-1.1 licence needs an explicit acceptance step (source: Functional Design; unchanged).
- `sherpa_onnx` 2.0.4 exists; whether to stay on the measured 2.0.3 (source: dependency record; default is stay).
- Why the workspace resolves `device_info_plus` 12.4.0 and not 13.3.0, and the third changed dependency in its dry-run (source: dependency record, "to check").
- The "to check" items in the three records: network code and permissions in the released archives (source: SECURITY-10).
- The real phones' install time and the iOS thermal reading (source: estimates; Build and Test).
