#!/usr/bin/env bash
# GUARD-02: checks an exported, signed Zip Broadcast app bundle before it is
# validated or uploaded (Unit 16, infrastructure-design.md section 5.4).
#
#   bash tool/check_macos_signed_app.sh <path to the .app> <build number>
#
# Reads only the given bundle through codesign, plutil, lipo and vtool. It never
# opens Contents/embedded.provisionprofile (it only tests that it is a
# non-empty regular file). Prints no value read from the bundle or a tool: a
# failure line is "GUARD-02 FAIL <file in the bundle>: <key> <fixed phrase>".
# Runs every check, lists every failure, exits 1 if there was any; 2 on a usage
# error. Only this exact last line means a pass:
#   GUARD-02 passed (9 checks)
# Test seams (the local gate refuses them): ZB_GUARD_CODESIGN, ZB_GUARD_LIPO,
# ZB_GUARD_VTOOL, ZB_GUARD_POLICY.
set -uo pipefail

usage() {
  echo "usage: $0 <path to the .app> <build number>" >&2
  exit 2
}
[[ $# -eq 2 ]] || usage
app=${1%/}
build=$2
[[ -d $app ]] || usage
[[ $build =~ ^[0-9]+$ ]] || usage

root=$(cd "$(dirname "$0")/.." && pwd)
# shellcheck source=tool/macos_release_policy.sh
source "$root/tool/macos_release_policy.sh"

seam=0
CODESIGN=(/usr/bin/codesign)
LIPO=(xcrun lipo)
VTOOL=(xcrun vtool)
if [[ -n ${ZB_GUARD_POLICY:-} ]]; then
  # shellcheck source=/dev/null
  source "$ZB_GUARD_POLICY"
  seam=1
fi
[[ -z ${ZB_GUARD_CODESIGN:-} ]] || { CODESIGN=("$ZB_GUARD_CODESIGN"); seam=1; }
[[ -z ${ZB_GUARD_LIPO:-} ]] || { LIPO=("$ZB_GUARD_LIPO"); seam=1; }
[[ -z ${ZB_GUARD_VTOOL:-} ]] || { VTOOL=("$ZB_GUARD_VTOOL"); seam=1; }
[[ $seam -eq 0 ]] || echo "GUARD-02 TEST DOUBLES IN USE" >&2

tmp=$(mktemp -d "${TMPDIR:-/tmp}/guard02.XXXXXX")
trap 'rm -rf "$tmp"' EXIT
errf=$tmp/stderr # every tool's stderr lands here and is never shown

failures=0
seen=""
fail() { # <file in the bundle> <key> <phrase>; each distinct line once
  local line="GUARD-02 FAIL $1: $2 $3"
  case $seen in *"|$line|"*) return ;; esac
  seen="$seen|$line|"
  printf '%s\n' "$line"
  failures=$((failures + 1))
}

if ! command -v plutil >/dev/null 2>&1; then
  fail tool plutil missing
  exit 1
fi

info_rel=Contents/Info.plist
info=$app/$info_rel
esc() { printf '%s' "${1//./\\.}"; }

# --- A1: distribution signature ---------------------------------------------

sig=$tmp/codesign.txt
if ! "${CODESIGN[@]}" -dvv "$app" >"$sig" 2>&1 || [[ ! -s $sig ]]; then
  fail . codesign "returned nothing or failed"
  : >"$sig"
fi
if grep -q '^Signature=adhoc' "$sig"; then
  fail . signature "ad hoc or unset"
fi
first_auth=$(grep -m1 '^Authority=' "$sig" || true)
[[ $first_auth == "Authority=Apple Distribution:"* ]] || fail . Authority "not a distribution signature"
team_line=$(grep -m1 '^TeamIdentifier=' "$sig" || true)
[[ $team_line == "TeamIdentifier=$ZB_TEAM_ID" ]] || fail . TeamIdentifier "differs from policy"

# --- A2 to A4: entitlements ----------------------------------------------------

ent=$tmp/entitlements.plist
ent_ok=0
if "${CODESIGN[@]}" -d --entitlements - --xml "$app" >"$ent" 2>>"$errf" && [[ -s $ent ]] &&
  plutil -lint "$ent" >/dev/null 2>>"$errf"; then
  ent_ok=1
else
  fail . entitlements "unreadable"
fi

if [[ $ent_ok -eq 1 ]]; then
  keys=$(plutil -p "$ent" 2>>"$errf" | sed -nE 's/^  "([^"]+)" => .*$/\1/p')
  want=$(printf '%s\n' "${ZB_ENTITLEMENT_KEYS[@]}" "$ZB_KEYCHAIN_KEY" "${ZB_PROFILE_KEYS[@]}" | sort)
  have=$(printf '%s\n' "$keys" | sort)
  [[ $want == "$have" ]] || fail . entitlements "keys differ from policy"
  if printf '%s\n' "$keys" | grep -Fxq -- "$ZB_KEYCHAIN_KEY"; then
    kc_count=$(plutil -extract "$ZB_KEYCHAIN_KEY" raw -o - "$ent" 2>>"$errf") || kc_count=""
    kc_first=$(plutil -extract "$ZB_KEYCHAIN_KEY.0" raw -o - "$ent" 2>>"$errf") || kc_first=""
    { [[ $kc_count == 1 && $kc_first == "$ZB_TEAM_ID.$ZB_APP_ID" ]]; } ||
      fail . entitlements "keychain group differs from policy"
  fi
  for k in "${ZB_ENTITLEMENT_KEYS[@]}"; do
    if printf '%s\n' "$keys" | grep -Fxq -- "$k"; then
      [[ $(plutil -type "$(esc "$k")" "$ent" 2>>"$errf") == bool &&
        $(plutil -extract "$(esc "$k")" raw -o - "$ent" 2>>"$errf") == true ]] ||
        fail . entitlements "value not true"
    fi
  done
  forbidden=0
  while IFS= read -r k; do
    [[ -n $k ]] || continue
    for f in "${ZB_FORBIDDEN_KEYS[@]}"; do [[ $k == "$f" ]] && forbidden=1; done
    [[ $k == *"$ZB_FORBIDDEN_SUBSTRING"* ]] && forbidden=1
  done <<<"$keys"
  [[ $forbidden -eq 0 ]] || fail . entitlements "forbidden key not allowed"

  appid=$(plutil -extract "$(esc com.apple.application-identifier)" raw -o - "$ent" 2>>"$errf") || appid=""
  [[ $appid == "$ZB_TEAM_ID.$ZB_APP_ID" ]] || fail . application-identifier "differs from policy"
  teamid=$(plutil -extract "$(esc com.apple.developer.team-identifier)" raw -o - "$ent" 2>>"$errf") || teamid=""
  [[ $teamid == "$ZB_TEAM_ID" ]] || fail . team-identifier "differs from policy"
fi

# --- A5: provisioning profile ---------------------------------------------------

profile=$app/Contents/embedded.provisionprofile
{ [[ -f $profile && ! -L $profile && -s $profile ]]; } ||
  fail Contents/embedded.provisionprofile file "missing or empty"

# --- A6, A7: Info.plist ---------------------------------------------------------

if [[ -f $info ]] && plutil -lint "$info" >/dev/null 2>>"$errf"; then
  get() { plutil -extract "$1" raw -o - "$info" 2>>"$errf" || true; }
  [[ $(get CFBundleIdentifier) == "$ZB_APP_ID" ]] || fail "$info_rel" CFBundleIdentifier "differs from policy"
  [[ $(get CFBundleShortVersionString) == "$ZB_SHORT_VERSION" ]] ||
    fail "$info_rel" CFBundleShortVersionString "differs from policy"
  [[ $(get CFBundleVersion) == "$build" ]] || fail "$info_rel" CFBundleVersion "differs from the build number"
  [[ $(get LSApplicationCategoryType) == "$ZB_CATEGORY" ]] || fail "$info_rel" LSApplicationCategoryType "differs from policy"
  case $ZB_EXPORT_KEY_STATE in
    absent)
      plutil -type ITSAppUsesNonExemptEncryption "$info" >/dev/null 2>>"$errf" &&
        fail "$info_rel" ITSAppUsesNonExemptEncryption "differs from policy"
      ;;
    false)
      { [[ $(plutil -type ITSAppUsesNonExemptEncryption "$info" 2>>"$errf") == bool && $(get ITSAppUsesNonExemptEncryption) == false ]]; } ||
        fail "$info_rel" ITSAppUsesNonExemptEncryption "differs from policy"
      ;;
    *) fail "$info_rel" ITSAppUsesNonExemptEncryption "differs from policy" ;;
  esac
  minos_policy=$(get LSMinimumSystemVersion)
  exe_name=$(get CFBundleExecutable)
  case $exe_name in
    "" | */* | . | ..) fail "$info_rel" CFBundleExecutable missing; exe_name="" ;;
  esac
else
  fail "$info_rel" file "missing or unreadable"
  minos_policy=""
  exe_name=""
fi

# --- A8, A9: every Mach-O file ----------------------------------------------------

# ver_le a b : a <= b, field by field, as numbers.
ver_le() {
  local IFS=. i
  local -a a=($1) b=($2)
  local n=${#a[@]}
  [[ ${#b[@]} -gt $n ]] && n=${#b[@]}
  for ((i = 0; i < n; i++)); do
    local x=${a[i]:-0} y=${b[i]:-0}
    [[ $x =~ ^[0-9]+$ && $y =~ ^[0-9]+$ ]] || return 1
    ((10#$x < 10#$y)) && return 0
    ((10#$x > 10#$y)) && return 1
  done
  return 0
}

# is_macho file : the first four bytes are a Mach-O or fat-archive magic number.
# Decided by content, never by whether lipo succeeds: a failing lipo must not
# make a binary look like data.
is_macho() {
  local magic
  magic=$(head -c 4 "$1" 2>>"$errf" | od -An -tx1 | tr -d ' \n')
  case $magic in
    feedface | feedfacf | cefaedfe | cffaedfe | cafebabe | bebafeca | cafebabf | bfbafeca) return 0 ;;
  esac
  return 1
}

exe_examined=0
while IFS= read -r -d '' f; do
  rel=${f#"$app"/}
  # A file that cannot be read cannot be shown to be data: it fails.
  if [[ ! -r $f ]]; then
    fail "$rel" file "cannot be read"
    continue
  fi
  is_macho "$f" || continue
  { [[ -n $exe_name && $rel == "Contents/MacOS/$exe_name" ]]; } && exe_examined=1
  if ! archs=$("${LIPO[@]}" -archs "$f" 2>>"$errf") || [[ -z $archs ]]; then
    fail "$rel" architectures "cannot be read"
    continue
  fi
  have_x86=0 have_arm=0 count=0
  for a in $archs; do
    count=$((count + 1))
    [[ $a == x86_64 ]] && have_x86=1
    [[ $a == arm64 ]] && have_arm=1
  done
  { [[ $have_x86 -eq 1 && $have_arm -eq 1 ]]; } || fail "$rel" architectures "not universal"

  if ! vt=$("${VTOOL[@]}" -show-build "$f" 2>>"$errf"); then
    fail "$rel" "minimum macOS" "no minimum version"
    continue
  fi
  mins=$(printf '%s\n' "$vt" | awk '
    /\(architecture / { if (inslice) print cur; inslice = 1; cur = "none"; cmd = ""; next }
    /^Load command/ { if (!inslice) { inslice = 1; cur = "none" }; cmd = ""; next }
    $1 == "cmd" { cmd = $2; next }
    cmd == "LC_BUILD_VERSION" && $1 == "minos" { if (cur == "none") cur = $2 }
    cmd == "LC_VERSION_MIN_MACOSX" && $1 == "version" { if (cur == "none") cur = $2 }
    END { if (inslice) print cur }
  ')
  got=0
  while IFS= read -r m; do
    [[ -n $m ]] || continue
    got=$((got + 1))
    if [[ $m == none ]]; then
      fail "$rel" "minimum macOS" "no minimum version"
    elif [[ -z $minos_policy ]] || ! ver_le "$m" "$minos_policy"; then
      fail "$rel" "minimum macOS" "above LSMinimumSystemVersion"
    fi
  done <<<"$mins"
  [[ $got -ge $count ]] || fail "$rel" "minimum macOS" "no minimum version"
done < <(find "$app/Contents" -type f -print0 2>>"$errf")
# The executable that CFBundleExecutable names must have been examined; a
# helper beside a script does not count.
if [[ -n $exe_name && $exe_examined -ne 1 ]]; then
  fail "Contents/MacOS/$exe_name" "Mach-O executable" "none found"
fi

# --- result -----------------------------------------------------------------------

[[ $failures -eq 0 ]] || exit 1
if [[ $seam -eq 1 ]]; then
  echo "GUARD-02 passed (test doubles)"
else
  echo "GUARD-02 passed (9 checks)"
fi
