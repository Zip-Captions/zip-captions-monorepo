# Unit 14 Tier A, mobile - Business Rules

BR-U14-01 to 07 and 10 (`business-rules.md`) apply unchanged, with these additions.

| Rule | Statement |
|---|---|
| BR-U14-11 | Permission state is changed only through system dialogs and the Settings app. No `adb pm grant` and no `simctl privacy`. |
| BR-U14-12 | A test that needs an unasked or denied permission starts from cleared app data. How each platform clears it is settled in NFR Design; if the Simulator cannot, that is raised with the owner. |
| BR-U14-13 | A mobile test passes only when green in CI on the virtual device it claims. Android comes first; iOS is added if its measured run time is accepted by the owner. |
| BR-U14-14 | The emulator and Simulator run in English, which Patrol's iOS permission handling requires. |
| BR-U14-15 | The `patrol-security-10.md` section 5 obligations are binding, including the check that release builds carry no Patrol code. |

## Decisions (2026-12-07, all option A)

Q1 scripted engine that needs the microphone; Q2 overridden device check, with one no-lock test; Q3 Android first, then iOS; Q4 full flow list; Q5 app composed in the test.

Q1 replaces the unit definition's "debug fake engine" for mobile: that engine never asks for the microphone.

## Extension compliance

| Rule | Status |
|---|---|
| SECURITY-03 (no sensitive data in logs) | Compliant: BR-U14-05 |
| SECURITY-10 (supply chain) | Compliant: approved Patrol record, BR-U14-15 |
| Other Security Baseline rules | N/A: test code only |
| Property-Based Testing | N/A: no new business logic, transformation or serialisation |
