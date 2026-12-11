# Unit 15 CI/CD Pipeline

The unit adds no workflow. It reuses the existing ones and adds checks inside them.

## Stage to gate mapping

| Stage | Existing workflow | What this unit adds | Gate |
|---|---|---|---|
| Analyse and unit tests | `ci.yml` (`melos` analyze and test) | The unit's tests, including TP-1 to TP-15 with the shim; a test that parses `assets/models/catalog.json` (schema version, 64-hex digests, https URLs, every file's URL host listed) so a bad catalog fails the build (TP-5) | Red suite is not merged, by convention |
| Compile, mobile | `build-verify.yml` Android (debug) and iOS | Nothing; the new `sherpa_onnx` and `record` native packages build here for the first time | Build passes |
| Compile, desktop | `build-verify.yml` Zip Broadcast on macOS, Linux (Ubuntu 24.04) and Windows (2025) | Nothing; this is the unit definition's "Windows and Linux compiled in CI". The first run may show a missing system library on Linux for `record_linux` or `sherpa_onnx_linux`; if so, the library is added to `tool/ci_apt_install.sh`'s argument list in that workflow, not discovered by a user | Build passes |
| Release artefact check | `release-check.yml` (Android app bundle, no test code) | A second step on the same bundle: print the merged manifest's permissions and fail if a permission outside the expected set appears (expected set: `RECORD_AUDIO`, `INTERNET`, plus the ones the existing plugins add, fixed from the first run's output at Code Generation) or if the network security configuration is missing | Check passes |
| Desktop and mobile app tests | `desktop-tests.yml`, `mobile-tests.yml` | The flows for the first-run offer, download (against a local test server, never the real asset), engine selection and notices; fakes for the recogniser host | Per Unit 14 conventions |
| Model availability | None in CI | See below | |

## Model availability check (Q5, Follow-ups 1 to 3)

A weekly check that every catalog URL still serves the pinned size and digest is specified for an OpenHands automation, not a GitHub workflow. The full hand-off text is in `openhands-model-check-spec.md`. By Follow-up 3 = B the owner wants the hand-off issue opened as soon as this stage is approved. If the automation cannot be deployed, nothing replaces it (Follow-up 2 = B).

## Environments, promotion and rollback

| Topic | Decision |
|---|---|
| Environments | Local, CI, and the store tracks used by Unit 11 and Unit 12 (internal alpha). No new environment |
| Promotion | As today: PR to `develop`, then release branches. The catalog file travels with the app build |
| Rollback | A bad catalog entry or a removed upstream file is fixed by an app release that edits the catalog (data only). An already installed model is untouched. A bad model version is removed from the picker by the same release |
| Feature flags | None. The engine picker's Automatic default decides which engine runs |
| Secrets in CI | None added. The model download needs no credential; no new workflow permission beyond read-only |
| Actions | No new third-party action. Any workflow edit keeps actions pinned by commit SHA (SECURITY-10) |
| Artefacts | Size of the Android bundle, the iOS archive and the macOS app is recorded at Build and Test (expected growth 28 MB, 26 MB, 60 MB); not a gate |
