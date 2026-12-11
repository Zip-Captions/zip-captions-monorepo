# Unit 15 Monitoring Design

The unit has no service and no telemetry (NFR-U15-OBS-01). Monitoring here means what is measured on purpose at Build and Test, what the local logs hold, and the one external dependency worth watching. Nothing in this document leaves a user's device.

## Metrics and measurements (Build and Test, numbers only)

| Metric | Source | Threshold | Why it matters |
|---|---|---|---|
| End-to-end caption delay, p90 and worst chunk | Engine stamps on `feed` and on delivered results (NFR Design section 1) | p90 at most 1.0 s; worst chunk at most 2.0 s behind live | NFR-U15-PERF-01 |
| Start to "listening" | Harness timer | At most 4 s phones, 3 s Mac; reported, not blocking | NFR-U15-PERF-03 |
| Resident memory over a 60-minute session | Harness sample each 5 s | At most 10% rise after the first 15 minutes; no process kill | NFR-U15-PERF-04 |
| Temperature | Android: host `adb shell dumpsys` battery temperature and thermal status; iOS: thermal level through the spike's native reader | Recorded, "serious" is not a failure | NFR-U15-PERF-04 |
| Decode cost per added input | Harness, two inputs on the Mac | Recorded | NFR-U15-PERF-06 |
| Install time per step on the phones | Harness | Recorded; estimate 1.5 to 2.5 minutes for unpacking | NFR Design section 0 |
| `behind` events | `localSttLog` counter | Any event is reported | NFR-U15-PERF-01 |

## Alerts

| Alert | Condition | Severity | Routes to |
|---|---|---|---|
| Model download check failed | Any catalog URL no longer serves the pinned size or digest | Medium: new installs fail until fixed | One repository issue, filed by the OpenHands weekly automation (Follow-up 1 = A) |
| (none for users or devices) | No telemetry exists | | |

If the automation cannot be deployed there is no alert (Follow-up 2 = B); the gap is an accepted risk in `infrastructure-specification.md` section 4.

## SLIs and SLOs

| SLI | SLO target | Measurement window |
|---|---|---|
| None set | The unit has no service. Availability of the third-party host is not ours to promise | |

## Logs and tracing

- Logs: `localSttLog` only, debug level, local, non-text numeric and enum fields (NFR Design section 5). No aggregation, no upload, no crash-report enrichment with recognised text.
- Tracing: none.
- Dashboards: none. Build and Test results are written to the unit's Build and Test report.
