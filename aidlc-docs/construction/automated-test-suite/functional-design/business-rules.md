# Unit 14 Tier A, desktop - Business Rules

| Rule | Statement |
|---|---|
| BR-U14-01 | Tests drive the app through its screens. Fakes are scripted and read directly, but app state is never set by calling a notifier. |
| BR-U14-02 | No test reads or writes the developer's real settings, keychain or transcript database. |
| BR-U14-03 | No traffic leaves the machine. The only socket is the loopback browser source. |
| BR-U14-04 | No fixed sleeps. A test waits for a named condition with a bounded timeout; a timeout is a failure. |
| BR-U14-05 | Test input is synthetic marker text. Assertions use counts and states. No caption text, token or password is printed or saved to an artifact. |
| BR-U14-06 | Each test builds its own test world, releases it, and passes in any order. |
| BR-U14-07 | No automatic retries in the suite or in CI. A flaky test is a defect to fix, or a skip with an issue number. |
| BR-U14-08 | A desktop test passes only when it is green in CI on the OS it claims: macOS, Linux and Windows. A local macOS run is not a pass for the others. |
| BR-U14-09 | A desktop pass claims nothing about real speech recognition, microphones, real second windows, real displays, OBS itself, Supabase or WebRTC. Those stay manual or belong to other units. |
| BR-U14-10 | Production code does not change. A defect or an unreachable flow is raised with the owner; if not fixed here, it gets an issue and the test is skipped with the issue number. |

## Decisions (2026-12-07, all option A)

Q1 core flows; Q2 no real second windows; Q3 all storage in memory or faked; Q4 `MockSttEngine`; Q5 real browser source, mocked OBS; Q6 drop `zip_captions` desktop; Q7 stop and ask on defects.

**Reading of Q1 with Q5**: Q1 A did not list OBS and browser source, while Q5 A says how to test them. They are included.

## Observation from design (not verified at run time)

The app shows `http://localhost:<port>/captions` as the browser source address. In the server code, `/captions` is the raw event stream and `/` is the page that renders captions. Pasting the shown address into OBS would therefore not render captions as intended. **Decided 2026-12-07 (James Petersen): fix it in this unit.** Code Generation writes a failing test first, then makes the app show the page address (`/`). BR-U14-10 stays for any other defect. BRS-1 uses the address the app shows.

## Extension compliance

| Rule | Status |
|---|---|
| SECURITY-03 (no sensitive data in logs) | Compliant: BR-U14-05 |
| SECURITY-10 (supply chain) | Compliant: SDK package, plus `drift` already locked; Patrol is covered by its own record |
| Other Security Baseline rules | N/A: test code only; no data store, endpoint, access control or infrastructure is added |
| Property-Based Testing | N/A: no new business logic, transformation or serialisation; the flows are example-based UI scenarios |
