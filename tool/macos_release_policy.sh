# Policy for the Zip Broadcast macOS release guards (Unit 16).
# Sourced by tool/check_macos_release_source.sh (GUARD-01) and
# tool/check_macos_signed_app.sh (GUARD-02). Plain variables, no logic.
# Never print a value from this file: the guards compare, they do not echo.
# Adding a key under ENT-03 or ENT-04 changes this file and cites the evidence
# row in the commit (infrastructure-design.md, section 5.2).

# shellcheck shell=bash disable=SC2034

ZB_APP_ID="app.zipcaptions.broadcast"
ZB_TEST_ID="app.zipcaptions.broadcast.RunnerTests"

# Public Apple team identifier (NFR P-03). Used for comparison only.
ZB_TEAM_ID="6RFWZWPM8H"

# ENT-01: the four source entitlement keys, each boolean true.
ZB_ENTITLEMENT_KEYS=(
  "com.apple.security.app-sandbox"
  "com.apple.security.network.client"
  "com.apple.security.network.server"
  "com.apple.security.device.audio-input"
)

# ENT-04: the keychain group, an array of exactly one entry, the app's own.
# In the source file the group starts with the build variable; in the signed
# app it starts with the team ID.
ZB_KEYCHAIN_KEY="keychain-access-groups"
ZB_KEYCHAIN_GROUP_SOURCE='$(AppIdentifierPrefix)app.zipcaptions.broadcast'

# ENT-02: the two keys the distribution profile adds to a signed app.
ZB_PROFILE_KEYS=(
  "com.apple.application-identifier"
  "com.apple.developer.team-identifier"
)

# ENT-02, ENT-06: never allowed in any entitlements file or signed app.
ZB_FORBIDDEN_KEYS=(
  "com.apple.security.cs.allow-jit"
  "com.apple.security.get-task-allow"
  "get-task-allow"
)
ZB_FORBIDDEN_SUBSTRING="temporary-exception"

# R13, P16: signing settings that may not appear in any xcconfig file.
ZB_SIGNING_SETTINGS=(
  DEVELOPMENT_TEAM
  CODE_SIGN_IDENTITY
  CODE_SIGN_STYLE
  CODE_SIGN_ENTITLEMENTS
  PROVISIONING_PROFILE_SPECIFIER
  PROVISIONING_PROFILE
  OTHER_CODE_SIGN_FLAGS
  CODE_SIGN_INJECT_BASE_ENTITLEMENTS
  ENABLE_HARDENED_RUNTIME
)

# R13, P16: settings that no configuration of the project file (Runner target or
# project level, any configuration) may set. PROVISIONING_PROFILE_SPECIFIER is
# also checked for Release by S5 (its own message).
ZB_PROJECT_BANNED_SETTINGS=(
  PROVISIONING_PROFILE
  OTHER_CODE_SIGN_FLAGS
  CODE_SIGN_INJECT_BASE_ENTITLEMENTS
  ENABLE_HARDENED_RUNTIME
)

# R13: the only #include lines the committed xcconfig files may hold.
# Format: <file relative to the macos folder>|<exact line>
ZB_ALLOWED_INCLUDES=(
  'Flutter/Flutter-Debug.xcconfig|#include? "Pods/Target Support Files/Pods-Runner/Pods-Runner.debug.xcconfig"'
  'Flutter/Flutter-Debug.xcconfig|#include "ephemeral/Flutter-Generated.xcconfig"'
  'Flutter/Flutter-Release.xcconfig|#include? "Pods/Target Support Files/Pods-Runner/Pods-Runner.release.xcconfig"'
  'Flutter/Flutter-Release.xcconfig|#include "ephemeral/Flutter-Generated.xcconfig"'
  'Runner/Configs/Debug.xcconfig|#include "../../Flutter/Flutter-Debug.xcconfig"'
  'Runner/Configs/Debug.xcconfig|#include "Warnings.xcconfig"'
  'Runner/Configs/Release.xcconfig|#include "../../Flutter/Flutter-Release.xcconfig"'
  'Runner/Configs/Release.xcconfig|#include "Warnings.xcconfig"'
)

# PLIST-01
ZB_CATEGORY="public.app-category.productivity"

# PLIST-02, EXP-05: "absent" or "false", nothing else.
ZB_EXPORT_KEY_STATE="false"

# SIGN-03
ZB_SHORT_VERSION="0.1.0"
