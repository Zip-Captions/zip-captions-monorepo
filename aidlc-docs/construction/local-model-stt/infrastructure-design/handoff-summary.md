# Handoff: Infrastructure Design -> Code Generation
**Unit**: local-model-stt (Unit 15)
**Date**: 2026-12-10

## Decisions Made
- Zip Captions' Android release manifest gains `INTERNET` (download and joining a broadcast), plus a network security configuration forbidding cleartext; download code allows https only and only hosts listed in the catalog.
- The model comes from the upstream GitHub release asset, pinned by size and SHA-256; the catalog holds a list of URLs per file set, so a mirror is a data change.
- No licence acceptance step. The licence page is `docs/licences/nemotron-3.5.md`, linked by its GitHub address and registered with Flutter's licence list.
- The catalog is `packages/zip_core/assets/models/catalog.json`, bundled as an asset; the dead `cdn.zipcaptions.app` URL and the code that fetched from it are removed.
- Zip Broadcast on macOS gets the `device.audio-input` entitlement (release and debug) and `NSMicrophoneUsageDescription`.
- No new workflow. Existing CI already compiles Zip Broadcast on macOS, Linux and Windows. `release-check.yml` gains a manifest-permissions and network-configuration check.
- Availability of the upstream file is watched by a weekly OpenHands automation (one issue on failure, a comment if an issue is open). If it cannot be deployed, nothing replaces it.

## Key Entities / Components
| Name | Type | Constraint for Code Generation |
|---|---|---|
| `catalog.json` | Bundled asset | Schema version; 64-hex digests; https URLs; a parse test in `ci.yml` (TP-5) |
| Android manifest and `network_security_config.xml` | Platform config | Exact edits in `infrastructure-specification.md` section 3 |
| macOS entitlements and `Info.plist` | Platform config | Proposed usage text in section 1 |
| Download code | Installer | Refuses non-https and hosts not in the catalog; tested with a local server, never the real asset |
| `release-check.yml` | CI | Expected permission set is fixed from the first run's merged manifest |
| Hand-off issue text | Document | `openhands-model-check-spec.md` |

## Constraints
- `pubspec.yaml` changes wait for the owner's approval of the three SECURITY-10 records (drafts in `nfr-design/`).
- Play Console data-safety and any "no network" store copy are the owner's to update at release; they are not code.
- No recognised text in logs or test output.

## Open Questions for Code Generation
- The exact set of Android permissions the existing plugins add, to fix the release-check allowlist (source: first release build).
- Whether `record_linux` or `sherpa_onnx_linux` needs a system library on the Ubuntu runner (source: first Linux build in CI).
- The three "to check" items in the SECURITY-10 drafts and the unidentified third dependency in the `device_info_plus` dry-run (source: NFR Design handoff).
- Code Generation Part 1 plan: example tests for AC24.1 to AC24.9 (PBT-10).
