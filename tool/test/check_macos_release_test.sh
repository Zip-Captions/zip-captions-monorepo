#!/usr/bin/env bash
# Tests for the macOS release guards (Unit 16, TEST-01).
#
#   bash tool/test/check_macos_release_test.sh
#
# GUARD-01 runs against a fixture tree (tool/test/fixtures/macos_release) with
# fake values only: one passing tree, and one failing tree per check, each one
# change away from passing. GUARD-02 runs against a fake bundle with test
# doubles for codesign, lipo and vtool. Every case asserts the exit code, that
# the failure line names the expected key, and that no sentinel value appears
# in any output. macOS only (plutil). Hosted CI and the local gate run it.
set -uo pipefail

root=$(cd "$(dirname "$0")/../.." && pwd)
fixtures=$root/tool/test/fixtures/macos_release
g1=$root/tool/check_macos_release_source.sh
g2=$root/tool/check_macos_signed_app.sh
work=$(mktemp -d "${TMPDIR:-/tmp}/zb-guard-test.XXXXXX")
trap 'rm -rf "$work"' EXIT

passed=0
failed=0

# Fake values the guards must never print.
sentinels=(FAKETEAM01 "Fake Identity Name" WRONGTEAM99 "Wrong Identity" FAKEAPPID)

ok() { passed=$((passed + 1)); printf 'ok - %s\n' "$1"; }
bad() {
  failed=$((failed + 1))
  printf 'not ok - %s\n' "$1"
  shift
  [[ $# -eq 0 ]] || printf '    %s\n' "$@"
}

# --- GUARD-01 -----------------------------------------------------------------

tree=$work/tree
macos=$tree/macos
pbx=$macos/Runner.xcodeproj/project.pbxproj
policy=$tree/policy.sh

new_tree() {
  rm -rf "$tree"
  cp -R "$fixtures" "$tree"
}

# The pbxproj is old-style; plutil can only write XML, so convert before editing.
pbx_xml() { plutil -convert xml1 "$pbx"; }
pbx_put() { plutil -replace "objects.$1.buildSettings.$2" -string "$3" "$pbx"; }
pbx_rm() { plutil -remove "objects.$1.buildSettings.$2" "$pbx"; }

run1() {
  ZB_GUARD_MACOS_DIR=$macos ZB_GUARD_POLICY=$policy bash "$g1" "$@" >"$work/out" 2>"$work/err"
  rc=$?
}

no_sentinels() {
  local s
  for s in "${sentinels[@]}"; do
    if grep -qF -- "$s" "$work/out" "$work/err"; then
      return 1
    fi
  done
  return 0
}

# expect_pass <name> [guard args]
expect_pass() {
  local name=$1 want=$2
  shift 2
  run1 "$@"
  local last
  last=$(tail -n 1 "$work/out")
  if [[ $rc -ne 0 ]]; then
    bad "$name" "exit $rc, expected 0" "$(cat "$work/out")"
  elif [[ $last != "$want" ]]; then
    bad "$name" "final line differs from the expected pass line"
  elif ! grep -qx 'GUARD-01 FIXTURE TREE IN USE' "$work/err"; then
    bad "$name" "stderr marker missing"
  elif [[ $last == 'GUARD-01 passed (14 checks)' ]]; then
    bad "$name" "seam run printed the real pass line"
  elif ! no_sentinels; then
    bad "$name" "a sentinel value was printed"
  else
    ok "$name"
  fi
}

# expect_fail <name> <expected fragment> [guard args]
expect_fail() {
  local name=$1 want=$2
  shift 2
  run1 "$@"
  if [[ $rc -ne 1 ]]; then
    bad "$name" "exit $rc, expected 1"
  elif ! grep -qF -- "$want" "$work/out"; then
    bad "$name" "failure line missing: $want" "$(cat "$work/out")"
  elif ! grep -q '^GUARD-01 FAIL ' "$work/out"; then
    bad "$name" "no GUARD-01 FAIL line"
  elif grep -qE 'GUARD-01 (debug-only )?passed' "$work/out"; then
    bad "$name" "printed a pass line on failure"
  elif ! grep -qx 'GUARD-01 FIXTURE TREE IN USE' "$work/err"; then
    bad "$name" "stderr marker missing"
  elif ! no_sentinels; then
    bad "$name" "a sentinel value was printed"
  else
    ok "$name"
  fi
}

# case_fail <name> <expected fragment> <setup command...> : fresh tree, mutate, run.
case_fail() {
  local name=$1 want=$2
  shift 2
  new_tree
  "$@"
  expect_fail "$name" "$want"
}

sedi() { sed -i '' "$@"; }
append() { printf '%s\n' "$2" >>"$1"; }

new_tree
expect_pass "G1 fixture passes" "GUARD-01 passed (fixture tree)"
new_tree
pbx_xml
expect_pass "G1 fixture passes with an XML project file" "GUARD-01 passed (fixture tree)"

# Usage and seam behaviour.
new_tree
ZB_GUARD_MACOS_DIR=$macos ZB_GUARD_POLICY=$policy bash "$g1" --bogus >"$work/out" 2>"$work/err"
if [[ $? -eq 2 ]]; then ok "G1 usage error exits 2"; else bad "G1 usage error exits 2"; fi

# S1
s1a() { sedi 's/^PRODUCT_BUNDLE_IDENTIFIER.*/PRODUCT_BUNDLE_IDENTIFIER = com.example.wrong/' "$macos/Runner/Configs/AppInfo.xcconfig"; }
case_fail "S1 app ID differs" "Runner/Configs/AppInfo.xcconfig: PRODUCT_BUNDLE_IDENTIFIER differs from policy" s1a
s1b() { append "$macos/Runner/Configs/AppInfo.xcconfig" "PRODUCT_BUNDLE_IDENTIFIER = app.zipcaptions.broadcast"; }
case_fail "S1 app ID set twice" "Runner/Configs/AppInfo.xcconfig: PRODUCT_BUNDLE_IDENTIFIER not set exactly once" s1b
s1c() { pbx_xml; pbx_put RR1 PRODUCT_BUNDLE_IDENTIFIER "app.zipcaptions.broadcast"; }
case_fail "S1 target overrides the app ID" "Runner.xcodeproj/project.pbxproj: PRODUCT_BUNDLE_IDENTIFIER not allowed" s1c

# S2
s2() { pbx_xml; pbx_put TP1 PRODUCT_BUNDLE_IDENTIFIER "app.zipcaptions.broadcast.Wrong"; }
case_fail "S2 test ID differs" "Runner.xcodeproj/project.pbxproj: PRODUCT_BUNDLE_IDENTIFIER differs from policy" s2

# S3
s3a() { pbx_xml; pbx_put RR1 DEVELOPMENT_TEAM WRONGTEAM99; }
case_fail "S3 team differs" "Runner.xcodeproj/project.pbxproj: DEVELOPMENT_TEAM differs from policy" s3a
s3b() { pbx_xml; pbx_rm RR1 DEVELOPMENT_TEAM; }
case_fail "S3 team unset" "Runner.xcodeproj/project.pbxproj: DEVELOPMENT_TEAM differs from policy" s3b

# S4
s4a() { pbx_xml; pbx_put RR1 CODE_SIGN_IDENTITY "-"; }
case_fail "S4 identity is ad hoc" "Runner.xcodeproj/project.pbxproj: CODE_SIGN_IDENTITY ad hoc or unset" s4a
s4b() { pbx_xml; pbx_put RR1 CODE_SIGN_IDENTITY ""; }
case_fail "S4 identity is empty" "Runner.xcodeproj/project.pbxproj: CODE_SIGN_IDENTITY ad hoc or unset" s4b
s4c() { pbx_xml; pbx_put RR1 'CODE_SIGN_IDENTITY[sdk=macosx*]' "-"; }
case_fail "S4 sdk variant wins over the plain key" "Runner.xcodeproj/project.pbxproj: CODE_SIGN_IDENTITY ad hoc or unset" s4c
s4d() { pbx_xml; pbx_put RR1 'CODE_SIGN_IDENTITY[arch=arm64]' "Wrong Identity"; }
case_fail "S4 other conditional form fails" "Runner.xcodeproj/project.pbxproj: CODE_SIGN_IDENTITY conditional form not allowed" s4d

# S5
s5a() { pbx_xml; pbx_put RR1 CODE_SIGN_STYLE Manual; }
case_fail "S5 style is Manual" "Runner.xcodeproj/project.pbxproj: CODE_SIGN_STYLE differs from policy" s5a
s5b() { pbx_xml; pbx_put RR1 PROVISIONING_PROFILE_SPECIFIER "Wrong Identity"; }
case_fail "S5 profile pinned" "Runner.xcodeproj/project.pbxproj: PROVISIONING_PROFILE_SPECIFIER not allowed" s5b

# S5: settings that no configuration of the project file may carry (R13, P16).
s5c() { pbx_xml; pbx_put RR1 OTHER_CODE_SIGN_FLAGS "--deep"; }
case_fail "S5 code sign flags in the Runner Release" "Runner.xcodeproj/project.pbxproj: OTHER_CODE_SIGN_FLAGS not allowed" s5c
s5d() { pbx_xml; pbx_put RR1 ENABLE_HARDENED_RUNTIME YES; }
case_fail "S5 hardened runtime in the Runner Release" "Runner.xcodeproj/project.pbxproj: ENABLE_HARDENED_RUNTIME not allowed" s5d
s5e() { pbx_xml; pbx_put RR1 CODE_SIGN_INJECT_BASE_ENTITLEMENTS NO; }
case_fail "S5 base entitlements switch in the Runner Release" "Runner.xcodeproj/project.pbxproj: CODE_SIGN_INJECT_BASE_ENTITLEMENTS not allowed" s5e
s5f() { pbx_xml; pbx_put RR1 PROVISIONING_PROFILE "Wrong Profile"; }
case_fail "S5 profile name in the Runner Release" "Runner.xcodeproj/project.pbxproj: PROVISIONING_PROFILE not allowed" s5f
s5g() { pbx_xml; pbx_put PD1 ENABLE_HARDENED_RUNTIME YES; }
case_fail "S5 hardened runtime in a project-level configuration" "Runner.xcodeproj/project.pbxproj: ENABLE_HARDENED_RUNTIME not allowed" s5g
s5h() { pbx_xml; pbx_put RD1 OTHER_CODE_SIGN_FLAGS "--deep"; }
case_fail "S5 code sign flags in the Runner Debug" "Runner.xcodeproj/project.pbxproj: OTHER_CODE_SIGN_FLAGS not allowed" s5h

# S6
s6() { pbx_xml; pbx_put RR1 CODE_SIGN_ENTITLEMENTS Runner/DebugProfile.entitlements; }
case_fail "S6 entitlements file differs" "Runner.xcodeproj/project.pbxproj: CODE_SIGN_ENTITLEMENTS differs from policy" s6

# S7, S8
ent=$macos/Runner/Release.entitlements
# Entitlement keys contain dots, which plutil reads as key-path separators.
ent_insert() { plutil -insert "${1//./\\.}" -bool "$2" "$ent"; }
ent_replace() { plutil -replace "${1//./\\.}" -bool "$2" "$ent"; }
ent_remove() { plutil -remove "${1//./\\.}" "$ent"; }
s7a() { ent_insert com.apple.security.files.user-selected.read-only true; }
case_fail "S7 extra entitlement" "Runner/Release.entitlements: entitlements keys differ from policy" s7a
s7b() { ent_replace com.apple.security.network.server false; }
case_fail "S7 entitlement not true" "Runner/Release.entitlements: entitlements value not true" s7b
s7c() { ent_remove com.apple.security.device.audio-input; }
case_fail "S7 entitlement missing" "Runner/Release.entitlements: entitlements keys differ from policy" s7c
s7d() { rm "$ent"; }
case_fail "S7 entitlements file missing" "Runner/Release.entitlements: file missing" s7d
s7e() { plutil -remove keychain-access-groups "$ent"; }
case_fail "S7 keychain group missing" "Runner/Release.entitlements: entitlements keys differ from policy" s7e
s7f() { plutil -replace keychain-access-groups.0 -string '$(AppIdentifierPrefix)com.example.other' "$ent"; }
case_fail "S7 keychain group is not the app's own" "Runner/Release.entitlements: entitlements keychain group differs from policy" s7f
s7g() { plutil -insert keychain-access-groups.1 -string '$(AppIdentifierPrefix)com.example.other' "$ent"; }
case_fail "S7 a second keychain group" "Runner/Release.entitlements: entitlements keychain group differs from policy" s7g
s8a() { ent_insert com.apple.security.cs.allow-jit true; }
case_fail "S8 forbidden key allow-jit" "Runner/Release.entitlements: entitlements forbidden key not allowed" s8a
s8b() { ent_insert com.apple.security.temporary-exception.mach-lookup.global-name true; }
case_fail "S8 temporary-exception key" "Runner/Release.entitlements: entitlements forbidden key not allowed" s8b
s8c() { ent_insert get-task-allow true; }
case_fail "S8 get-task-allow" "Runner/Release.entitlements: entitlements forbidden key not allowed" s8c

# S9
s9() { sedi '/<ArchiveAction/,/<\/ArchiveAction>/s/"Release"/"Debug"/' "$macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme"; }
case_fail "S9 archive action not Release" "Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme: ArchiveAction buildConfiguration differs from policy" s9

# S10, S11
info=$macos/Runner/Info.plist
s10() { plutil -replace LSApplicationCategoryType -string public.app-category.games "$info"; }
case_fail "S10 category differs" "Runner/Info.plist: LSApplicationCategoryType differs from policy" s10
s11a() { plutil -insert ITSAppUsesNonExemptEncryption -bool true "$info"; }
case_fail "S11 export key true while policy is absent" "Runner/Info.plist: ITSAppUsesNonExemptEncryption differs from policy" s11a
s11b() { echo 'ZB_EXPORT_KEY_STATE="false"' >>"$policy"; }
case_fail "S11 export key absent while policy is false" "Runner/Info.plist: ITSAppUsesNonExemptEncryption differs from policy" s11b
s11c() { echo 'ZB_EXPORT_KEY_STATE="maybe"' >>"$policy"; }
case_fail "S11 policy state is neither absent nor false" "tool/macos_release_policy.sh: EXPORT_KEY_STATE differs from policy" s11c
new_tree
echo 'ZB_EXPORT_KEY_STATE="false"' >>"$policy"
plutil -insert ITSAppUsesNonExemptEncryption -bool false "$info"
expect_pass "S11 export key false matches policy false" "GUARD-01 passed (fixture tree)"

# S12
s12a() { printf "platform :osx, '12.0'\n" >"$macos/Podfile"; }
case_fail "S12 Podfile platform differs" "Podfile: platform differs from deployment target" s12a
s12b() { pbx_xml; pbx_put PD1 MACOSX_DEPLOYMENT_TARGET 12.0; }
case_fail "S12 configurations differ" "Runner.xcodeproj/project.pbxproj: MACOSX_DEPLOYMENT_TARGET differs between configurations" s12b
s12c() { pbx_xml; pbx_put RR1 MACOSX_DEPLOYMENT_TARGET 13.0; }
case_fail "S12 target overrides the deployment target" "Runner.xcodeproj/project.pbxproj: MACOSX_DEPLOYMENT_TARGET not allowed" s12c
s12d() { plutil -replace LSMinimumSystemVersion -string 13.0 "$info"; }
case_fail "S12 LSMinimumSystemVersion is a literal" "Runner/Info.plist: LSMinimumSystemVersion differs from policy" s12d

# S13
s13a() { append "$macos/Runner/Configs/AppInfo.xcconfig" "DEVELOPMENT_TEAM = WRONGTEAM99"; }
case_fail "S13 signing key in AppInfo.xcconfig" "Runner/Configs/AppInfo.xcconfig: DEVELOPMENT_TEAM not allowed in xcconfig" s13a
s13b() { append "$macos/Runner/Configs/Release.xcconfig" "CODE_SIGN_IDENTITY[config=Release] = Wrong Identity"; }
case_fail "S13 conditional signing key in Release.xcconfig" "Runner/Configs/Release.xcconfig: CODE_SIGN_IDENTITY not allowed in xcconfig" s13b
s13c() { append "$macos/Runner/Configs/Debug.xcconfig" '#include "Extra.xcconfig"'; }
case_fail "S13 extra include" "Runner/Configs/Debug.xcconfig: #include not in the allowed set" s13c
s13d() { sedi '/Warnings/d' "$macos/Runner/Configs/Release.xcconfig"; }
case_fail "S13 include removed" "Runner/Configs/Release.xcconfig: #include not in the allowed set" s13d
s13e() {
  mkdir -p "$macos/Flutter/ephemeral"
  echo "CODE_SIGN_STYLE = Manual" >"$macos/Flutter/ephemeral/Flutter-Generated.xcconfig"
}
case_fail "S13 signing key in the generated xcconfig" "Flutter/ephemeral/Flutter-Generated.xcconfig: CODE_SIGN_STYLE not allowed in xcconfig" s13e
s13f() {
  mkdir -p "$macos/Pods/Target Support Files/Pods-Runner"
  echo "OTHER_CODE_SIGN_FLAGS = --deep" >"$macos/Pods/Target Support Files/Pods-Runner/Pods-Runner.release.xcconfig"
}
case_fail "S13 signing key in a Pods xcconfig" "Pods/Target Support Files/Pods-Runner/Pods-Runner.release.xcconfig: OTHER_CODE_SIGN_FLAGS not allowed in xcconfig" s13f
new_tree
mkdir -p "$macos/Pods/Target Support Files/Pods-Runner"
echo "FRAMEWORK_SEARCH_PATHS = x" >"$macos/Pods/Target Support Files/Pods-Runner/Pods-Runner.release.xcconfig"
expect_pass "S13 a Pods xcconfig without signing keys passes" "GUARD-01 passed (fixture tree)"

# S14
s14a() { pbx_xml; pbx_put RD1 DEVELOPMENT_TEAM FAKETEAM01; }
case_fail "S14 team in Debug" "Runner.xcodeproj/project.pbxproj: DEVELOPMENT_TEAM set in Debug or Profile" s14a
s14b() { pbx_xml; pbx_put RP1 CODE_SIGN_IDENTITY "Fake Identity Name"; }
case_fail "S14 identity in Profile" "Runner.xcodeproj/project.pbxproj: CODE_SIGN_IDENTITY not ad hoc in Debug or Profile" s14b
s14c() { pbx_xml; pbx_put PD1 DEVELOPMENT_TEAM FAKETEAM01; }
case_fail "S14 project-level team reaches Debug" "Runner.xcodeproj/project.pbxproj: DEVELOPMENT_TEAM set in Debug or Profile" s14c

# --debug-only
new_tree
pbx_xml
pbx_put RR1 DEVELOPMENT_TEAM WRONGTEAM99
expect_pass "G1 --debug-only ignores a Release failure" "GUARD-01 debug-only passed (fixture tree)" --debug-only
new_tree
pbx_xml
pbx_put RD1 DEVELOPMENT_TEAM FAKETEAM01
expect_fail "G1 --debug-only catches a Debug team" "Runner.xcodeproj/project.pbxproj: DEVELOPMENT_TEAM set in Debug or Profile" --debug-only

# Fail closed
new_tree
echo "not a plist" >"$pbx"
expect_fail "G1 unreadable project file fails closed" "Runner.xcodeproj/project.pbxproj: file unreadable"
new_tree
rm -rf "$macos/Runner/Configs"
expect_fail "G1 missing xcconfig directory fails closed" "Runner/Configs/AppInfo.xcconfig: file missing"

# --- GUARD-02 -----------------------------------------------------------------

bundle=$work/bundle/Zip.app
dd=$work/doubles
bin=$work/bin
mkdir -p "$bin"
cat >"$bin/codesign" <<'DBL'
#!/bin/bash
if [[ $1 == -dvv ]]; then cat "$ZB_TEST_DOUBLES/codesign-dvv.txt" >&2; exit 0; fi
if [[ $1 == -d && $2 == --entitlements ]]; then cat "$ZB_TEST_DOUBLES/ent.xml"; exit 0; fi
exit 1
DBL
cat >"$bin/lipo" <<'DBL'
#!/bin/bash
f="$ZB_TEST_DOUBLES/lipo.$(basename "$2")"
[[ -f $f ]] || exit 1
cat "$f"
DBL
cat >"$bin/vtool" <<'DBL'
#!/bin/bash
f="$ZB_TEST_DOUBLES/vtool.$(basename "$2")"
[[ -f $f ]] || exit 1
cat "$f"
DBL
chmod +x "$bin/codesign" "$bin/lipo" "$bin/vtool"

# vt_slice <arch> <load command> <version>: one slice in the format of vtool -show-build.
vt_slice() {
  printf 'x (architecture %s):\nLoad command 8\n' "$1"
  if [[ $2 == LC_BUILD_VERSION ]]; then
    printf '      cmd LC_BUILD_VERSION\n  cmdsize 32\n platform MACOS\n    minos %s\n      sdk 26.0\n   ntools 1\n     tool LD\n  version 1221.4\n' "$3"
  elif [[ $2 == LC_VERSION_MIN_MACOSX ]]; then
    printf '      cmd LC_VERSION_MIN_MACOSX\n  cmdsize 16\n  version %s\n      sdk 10.15\n' "$3"
  fi
}

new_bundle() {
  rm -rf "$work/bundle" "$dd"
  mkdir -p "$bundle/Contents/MacOS" "$bundle/Contents/Frameworks" "$bundle/Contents/Resources" "$dd"
  local i=$bundle/Contents/Info.plist
  plutil -create xml1 "$i"
  plutil -insert CFBundleIdentifier -string app.zipcaptions.broadcast "$i"
  plutil -insert CFBundleExecutable -string zipbroadcast "$i"
  plutil -insert CFBundleShortVersionString -string 0.1.0 "$i"
  plutil -insert CFBundleVersion -string 7 "$i"
  plutil -insert LSApplicationCategoryType -string public.app-category.productivity "$i"
  plutil -insert LSMinimumSystemVersion -string 13.0 "$i"
  # A 64-bit Mach-O magic number is enough for the guard to take a file as one.
  printf '\xcf\xfa\xed\xfe' >"$bundle/Contents/MacOS/zipbroadcast"
  printf '\xcf\xfa\xed\xfe' >"$bundle/Contents/Frameworks/libx.dylib"
  echo "not code" >"$bundle/Contents/Resources/notes.txt"
  echo placeholder >"$bundle/Contents/embedded.provisionprofile"
  cat >"$dd/codesign-dvv.txt" <<'TXT'
Executable=/x
Identifier=app.zipcaptions.broadcast
Format=app bundle with Mach-O universal (x86_64 arm64)
Authority=Apple Distribution: Fake Identity Name (FAKETEAM01)
Authority=Apple Worldwide Developer Relations Certification Authority
Authority=Apple Root CA
TeamIdentifier=FAKETEAM01
TXT
  local e=$dd/ent.xml
  plutil -create xml1 "$e"
  local k
  for k in com.apple.security.app-sandbox com.apple.security.network.client \
    com.apple.security.network.server com.apple.security.device.audio-input; do
    plutil -insert "${k//./\\.}" -bool true "$e"
  done
  plutil -insert keychain-access-groups -array "$e"
  plutil -insert keychain-access-groups.0 -string FAKETEAM01.app.zipcaptions.broadcast "$e"
  plutil -insert 'com\.apple\.application-identifier' -string FAKETEAM01.app.zipcaptions.broadcast "$e"
  plutil -insert 'com\.apple\.developer\.team-identifier' -string FAKETEAM01 "$e"
  echo "x86_64 arm64" >"$dd/lipo.zipbroadcast"
  echo "x86_64 arm64" >"$dd/lipo.libx.dylib"
  { vt_slice x86_64 LC_BUILD_VERSION 13.0; vt_slice arm64 LC_BUILD_VERSION 13.0; } >"$dd/vtool.zipbroadcast"
  { vt_slice x86_64 LC_BUILD_VERSION 10.14; vt_slice arm64 LC_BUILD_VERSION 11.0; } >"$dd/vtool.libx.dylib"
}

run2() {
  local b=${build_arg:-7}
  ZB_TEST_DOUBLES=$dd ZB_GUARD_POLICY=$fixtures/policy.sh ZB_GUARD_CODESIGN=$bin/codesign \
    ZB_GUARD_LIPO=$bin/lipo ZB_GUARD_VTOOL=$bin/vtool bash "$g2" "$bundle" "$b" >"$work/out" 2>"$work/err"
  rc=$?
}

expect2_pass() {
  local name=$1
  run2
  local last
  last=$(tail -n 1 "$work/out")
  if [[ $rc -ne 0 ]]; then
    bad "$name" "exit $rc, expected 0" "$(cat "$work/out")"
  elif [[ $last != "GUARD-02 passed (test doubles)" ]]; then
    bad "$name" "final line differs from the expected pass line"
  elif ! grep -qx 'GUARD-02 TEST DOUBLES IN USE' "$work/err"; then
    bad "$name" "stderr marker missing"
  elif ! no_sentinels; then
    bad "$name" "a sentinel value was printed"
  else
    ok "$name"
  fi
}

# case2 <name> <expected fragment> <setup command...>
case2() {
  local name=$1 want=$2
  shift 2
  new_bundle
  "$@"
  run2
  if [[ $rc -ne 1 ]]; then
    bad "$name" "exit $rc, expected 1" "$(cat "$work/out")"
  elif ! grep -qF -- "$want" "$work/out"; then
    bad "$name" "failure line missing: $want" "$(cat "$work/out")"
  elif grep -q 'GUARD-02 passed' "$work/out"; then
    bad "$name" "printed a pass line on failure"
  elif ! grep -qx 'GUARD-02 TEST DOUBLES IN USE' "$work/err"; then
    bad "$name" "stderr marker missing"
  elif ! no_sentinels; then
    bad "$name" "a sentinel value was printed"
  else
    ok "$name"
  fi
}

e2_insert() { plutil -insert "${1//./\\.}" -"$2" "$3" "$dd/ent.xml"; }
e2_replace() { plutil -replace "${1//./\\.}" -"$2" "$3" "$dd/ent.xml"; }
e2_remove() { plutil -remove "${1//./\\.}" "$dd/ent.xml"; }
set_dvv() { sedi "$1" "$dd/codesign-dvv.txt"; }
b_info() { plutil -replace "$1" -string "$2" "$bundle/Contents/Info.plist"; }

build_arg=""
new_bundle
expect2_pass "G2 fake bundle passes"
ZB_GUARD_POLICY=$fixtures/policy.sh bash "$g2" >"$work/out" 2>"$work/err"
if [[ $? -eq 2 ]]; then ok "G2 usage error exits 2"; else bad "G2 usage error exits 2"; fi

# A1
a1a() { set_dvv 's/^Authority=Apple Distribution/Authority=Apple Development/'; }
case2 "A1 Apple Development leaf authority" "GUARD-02 FAIL .: Authority not a distribution signature" a1a
a1b() { set_dvv 's/^TeamIdentifier=.*/TeamIdentifier=not set/'; }
case2 "A1 TeamIdentifier not set" "GUARD-02 FAIL .: TeamIdentifier differs from policy" a1b
a1c() { set_dvv 's/^TeamIdentifier=.*/TeamIdentifier=WRONGTEAM99/'; }
case2 "A1 TeamIdentifier differs" "GUARD-02 FAIL .: TeamIdentifier differs from policy" a1c
a1d() { echo "Signature=adhoc" >>"$dd/codesign-dvv.txt"; }
case2 "A1 ad hoc signature" "GUARD-02 FAIL .: signature ad hoc or unset" a1d
a1e() { : >"$dd/codesign-dvv.txt"; }
case2 "A1 codesign returns nothing fails closed" "GUARD-02 FAIL .: codesign returned nothing or failed" a1e

# A2, A3
a2a() { e2_insert com.apple.security.files.user-selected.read-only bool true; }
case2 "A2 extra entitlement" "GUARD-02 FAIL .: entitlements keys differ from policy" a2a
a2b() { e2_replace com.apple.security.network.server bool false; }
case2 "A2 entitlement not true" "GUARD-02 FAIL .: entitlements value not true" a2b
a2c() { e2_remove com.apple.developer.team-identifier; }
case2 "A2 profile key missing" "GUARD-02 FAIL .: entitlements keys differ from policy" a2c
a3a() { e2_insert com.apple.security.get-task-allow bool true; }
case2 "A3 get-task-allow" "GUARD-02 FAIL .: entitlements forbidden key not allowed" a3a
a3b() { e2_insert com.apple.security.temporary-exception.files.home-relative-path.read-only bool true; }
case2 "A3 temporary-exception" "GUARD-02 FAIL .: entitlements forbidden key not allowed" a3b
a3c() { e2_insert com.apple.security.cs.allow-jit bool true; }
case2 "A3 allow-jit" "GUARD-02 FAIL .: entitlements forbidden key not allowed" a3c

a2d() { plutil -remove keychain-access-groups "$dd/ent.xml"; }
case2 "A2 keychain group missing" "GUARD-02 FAIL .: entitlements keys differ from policy" a2d
a2e() { plutil -replace keychain-access-groups.0 -string FAKETEAM01.com.example.other "$dd/ent.xml"; }
case2 "A2 keychain group is not the app's own" "GUARD-02 FAIL .: entitlements keychain group differs from policy" a2e
a2f() { plutil -insert keychain-access-groups.1 -string FAKETEAM01.com.example.other "$dd/ent.xml"; }
case2 "A2 a second keychain group" "GUARD-02 FAIL .: entitlements keychain group differs from policy" a2f

# A4
a4a() { e2_replace com.apple.application-identifier string FAKEAPPID.app.zipcaptions.broadcast; }
case2 "A4 application identifier differs" "GUARD-02 FAIL .: application-identifier differs from policy" a4a
a4b() { e2_replace com.apple.developer.team-identifier string WRONGTEAM99; }
case2 "A4 team identifier differs" "GUARD-02 FAIL .: team-identifier differs from policy" a4b

# A5
a5a() { rm "$bundle/Contents/embedded.provisionprofile"; }
case2 "A5 profile missing" "GUARD-02 FAIL Contents/embedded.provisionprofile: file missing or empty" a5a
a5b() { : >"$bundle/Contents/embedded.provisionprofile"; }
case2 "A5 profile empty" "GUARD-02 FAIL Contents/embedded.provisionprofile: file missing or empty" a5b

# A6, A7
a6a() { b_info CFBundleIdentifier com.example.wrong; }
case2 "A6 bundle ID differs" "GUARD-02 FAIL Contents/Info.plist: CFBundleIdentifier differs from policy" a6a
a6b() { b_info CFBundleShortVersionString 9.9.9; }
case2 "A6 version differs" "GUARD-02 FAIL Contents/Info.plist: CFBundleShortVersionString differs from policy" a6b
a6c() { b_info CFBundleVersion 8; }
case2 "A6 build number differs from the argument" "GUARD-02 FAIL Contents/Info.plist: CFBundleVersion differs from the build number" a6c
a7a() { b_info LSApplicationCategoryType public.app-category.games; }
case2 "A7 category differs" "GUARD-02 FAIL Contents/Info.plist: LSApplicationCategoryType differs from policy" a7a
a7b() { plutil -insert ITSAppUsesNonExemptEncryption -bool true "$bundle/Contents/Info.plist"; }
case2 "A7 export key present while policy is absent" "GUARD-02 FAIL Contents/Info.plist: ITSAppUsesNonExemptEncryption differs from policy" a7b

# A8
a8a() { echo "arm64" >"$dd/lipo.libx.dylib"; vt_slice arm64 LC_BUILD_VERSION 11.0 >"$dd/vtool.libx.dylib"; }
case2 "A8 framework with only arm64" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: architectures not universal" a8a
a8b() { echo "x86_64 arm64e" >"$dd/lipo.libx.dylib"; }
case2 "A8 arm64e does not count as arm64" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: architectures not universal" a8b

# A9
a9a() { vt_slice x86_64 LC_BUILD_VERSION 14.0 >"$dd/vtool.libx.dylib"; echo "x86_64 arm64" >"$dd/lipo.libx.dylib"; vt_slice arm64 LC_BUILD_VERSION 14.0 >>"$dd/vtool.libx.dylib"; }
case2 "A9 slice above LSMinimumSystemVersion" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: minimum macOS above LSMinimumSystemVersion" a9a
a9b() { { vt_slice x86_64 LC_VERSION_MIN_MACOSX 10.13; vt_slice arm64 LC_BUILD_VERSION 11.0; } >"$dd/vtool.libx.dylib"; }
new_bundle
a9b
run2
if [[ $rc -eq 0 ]]; then ok "A9 an LC_VERSION_MIN_MACOSX slice is read from version"; else bad "A9 an LC_VERSION_MIN_MACOSX slice is read from version" "$(cat "$work/out")"; fi
a9c() { { vt_slice x86_64 LC_VERSION_MIN_MACOSX 14.0; vt_slice arm64 LC_BUILD_VERSION 11.0; } >"$dd/vtool.libx.dylib"; }
case2 "A9 LC_VERSION_MIN_MACOSX above the minimum" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: minimum macOS above LSMinimumSystemVersion" a9c
a9d() { { vt_slice x86_64 NONE ""; vt_slice arm64 LC_BUILD_VERSION 11.0; } >"$dd/vtool.libx.dylib"; }
case2 "A9 slice with no version command" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: minimum macOS no minimum version" a9d
a9e() { b_info LSMinimumSystemVersion 13.9; { vt_slice x86_64 LC_BUILD_VERSION 13.10; vt_slice arm64 LC_BUILD_VERSION 11.0; } >"$dd/vtool.libx.dylib"; }
case2 "A9 13.10 is above 13.9 (numeric, not text)" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: minimum macOS above LSMinimumSystemVersion" a9e
a9f() { rm "$dd/vtool.libx.dylib"; }
case2 "A9 vtool failure fails closed" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: minimum macOS no minimum version" a9f
# A Mach-O file that lipo cannot read fails; it is not skipped as "not code".
a8c() { rm "$dd/lipo.libx.dylib"; }
case2 "A8 lipo failure on a Mach-O file fails closed" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: architectures cannot be read" a8c
# No Mach-O in Contents/MacOS: nothing was examined, so the guard cannot pass.
a8d() { echo "not code" >"$bundle/Contents/MacOS/zipbroadcast"; }
case2 "A8 no Mach-O executable fails closed" "GUARD-02 FAIL Contents/MacOS/zipbroadcast: Mach-O executable none found" a8d
# The executable named by CFBundleExecutable must be a Mach-O; a helper beside
# a script is not enough.
a8e() {
  echo "#!/bin/sh" >"$bundle/Contents/MacOS/zipbroadcast"
  printf '\xcf\xfa\xed\xfe' >"$bundle/Contents/MacOS/helper"
  echo "x86_64 arm64" >"$dd/lipo.helper"
  { vt_slice x86_64 LC_BUILD_VERSION 13.0; vt_slice arm64 LC_BUILD_VERSION 13.0; } >"$dd/vtool.helper"
}
case2 "A8 a helper Mach-O does not stand in for the executable" "GUARD-02 FAIL Contents/MacOS/zipbroadcast: Mach-O executable none found" a8e
a8f() { plutil -remove CFBundleExecutable "$bundle/Contents/Info.plist"; }
case2 "A8 Info.plist without CFBundleExecutable fails" "GUARD-02 FAIL Contents/Info.plist: CFBundleExecutable missing" a8f
# 64-bit fat archives are Mach-O too: with no lipo answer they fail, not skip.
a8g() { printf '\xca\xfe\xba\xbf' >"$bundle/Contents/Frameworks/libx.dylib"; rm "$dd/lipo.libx.dylib"; }
case2 "A8 a fat-64 file lipo cannot read fails" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: architectures cannot be read" a8g
a8h() { printf '\xbf\xba\xfe\xca' >"$bundle/Contents/Frameworks/libx.dylib"; rm "$dd/lipo.libx.dylib"; }
case2 "A8 a byte-swapped fat-64 file lipo cannot read fails" "GUARD-02 FAIL Contents/Frameworks/libx.dylib: architectures cannot be read" a8h
# A file the guard cannot read is a failure, not a skip.
a8i() { echo secret >"$bundle/Contents/Resources/locked.bin"; chmod 000 "$bundle/Contents/Resources/locked.bin"; }
case2 "A8 an unreadable file fails closed" "GUARD-02 FAIL Contents/Resources/locked.bin: file cannot be read" a8i


printf '\n%d passed, %d failed\n' "$passed" "$failed"
[[ $failed -eq 0 ]]
