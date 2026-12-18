# Minimum macOS Measurement (PLIST-04), Unit 16

**Date**: 2026-12-14. **Built by**: James Petersen, in his own Terminal (`flutter clean && flutter build macos`, Release, ad hoc, Flutter 3.47.9; NFR-U16-P-03). **Read by**: an AI session with `xcrun lipo -archs`, `xcrun vtool -show-build` and `plutil` only, on `build/macos/Build/Products/Release/zip_broadcast.app`. **Method**: every regular file under `Contents/` that `lipo -archs` accepts; both slices; `LC_BUILD_VERSION` `minos` (no file used `LC_VERSION_MIN_MACOSX`). Source for the method: Infrastructure Design GUARD-02 check A9 and Apple's `vtool` man page (`xcrun man vtool`), checked at Step 15 of the plan with the guard itself.

| File under `Contents/` | Architectures | minos (x86_64 / arm64) |
|---|---|---|
| `MacOS/zip_broadcast` | x86_64 arm64 | 12.0 / 12.0 |
| `Frameworks/App.framework/Versions/A/App` | x86_64 arm64 | 12.0 / 12.0 |
| `Frameworks/FlutterMacOS.framework/Versions/A/FlutterMacOS` | x86_64 arm64 | 12.0 / 12.0 |
| `Frameworks/desktop_multi_window.framework/.../desktop_multi_window` | x86_64 arm64 | 12.0 / 12.0 |
| `Frameworks/flutter_secure_storage_macos.framework/.../flutter_secure_storage_macos` | x86_64 arm64 | 12.0 / 12.0 |
| `Frameworks/libsherpa-onnx-c-api.dylib` | x86_64 arm64 | 10.14 / 11.0 |
| `Frameworks/WebRTC.framework/Versions/A/WebRTC` | x86_64 arm64 | 10.15 / 11.0 |
| **`Frameworks/objective_c.framework/Versions/A/objective_c`** | x86_64 arm64 | **13.0 / 13.0** |
| **`Frameworks/sqlite3.framework/Versions/A/sqlite3`** | x86_64 arm64 | **13.0 / 13.0** |

Every file is universal (both slices).

## Result

- **The declared minimum (`LSMinimumSystemVersion` = `$(MACOSX_DEPLOYMENT_TARGET)` = 12.0) was lower than two bundled libraries need (13.0).** This confirms the October measurement (R5) after Unit 15.
- **Change made** (NFR-U16-PLIST-04): `MACOSX_DEPLOYMENT_TARGET` raised from 12.0 to 13.0 in the three project configurations of `Runner.xcodeproj/project.pbxproj` (Debug, Profile, Release; lines 570, 652, 702) and the `Podfile` platform (`platform :osx, '13.0'`). No Runner target configuration overrides it. `Info.plist` keeps `LSMinimumSystemVersion = $(MACOSX_DEPLOYMENT_TARGET)`, so the built app will declare 13.0.
- **Forcing files**: `objective_c.framework` and `sqlite3.framework`. 13.0 is the highest value found.
- **Consequence**: the app no longer runs on macOS 12 (Monterey). `docs/PLATFORM_SETUP.md` already says "macOS 13+", so it is consistent; no `docs/` change is needed for this. The `build_runner`, Pods and test targets inherit the new value.
- **To confirm on the next owner build** (step 14): the built `Info.plist` shows `LSMinimumSystemVersion` 13.0 and the guard check A9 passes.
