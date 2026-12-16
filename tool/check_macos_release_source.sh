#!/usr/bin/env bash
# GUARD-01: checks the committed macOS signing and release settings of Zip
# Broadcast (Unit 16, infrastructure-design.md section 5.3).
#
#   bash tool/check_macos_release_source.sh [--debug-only]
#
# Reads only committed files (and, if present, the generated and Pods xcconfig
# files). Prints no value read from any file: a failure line is
# "GUARD-01 FAIL <file>: <key> <fixed phrase>". It runs every check, lists every
# failure and exits 1 if there was any; 2 on a usage error. Only these exact
# last lines mean a pass:
#   GUARD-01 passed (14 checks)
#   GUARD-01 debug-only passed (2 checks)     (--debug-only: S13 and S14)
# Test seams (the local gate refuses them): ZB_GUARD_MACOS_DIR, ZB_GUARD_POLICY.
set -uo pipefail

usage() {
  echo "usage: $0 [--debug-only]" >&2
  exit 2
}

mode=full
case ${1:-} in
  "") ;;
  --debug-only) mode=debug ;;
  *) usage ;;
esac
[[ $# -le 1 ]] || usage

root=$(cd "$(dirname "$0")/.." && pwd)
# shellcheck source=tool/macos_release_policy.sh
source "$root/tool/macos_release_policy.sh"

seam=0
macos=$root/packages/zip_broadcast/macos
if [[ -n ${ZB_GUARD_POLICY:-} ]]; then
  # shellcheck source=/dev/null
  source "$ZB_GUARD_POLICY"
  seam=1
fi
if [[ -n ${ZB_GUARD_MACOS_DIR:-} ]]; then
  macos=$ZB_GUARD_MACOS_DIR
  seam=1
fi
[[ $seam -eq 0 ]] || echo "GUARD-01 FIXTURE TREE IN USE" >&2

tmp=$(mktemp -d "${TMPDIR:-/tmp}/guard01.XXXXXX")
trap 'rm -rf "$tmp"' EXIT
errf=$tmp/stderr # every tool's stderr lands here and is never shown

failures=0
seen=""
fail() { # <file> <key> <phrase>; each distinct line once
  local line="GUARD-01 FAIL $1: $2 $3"
  case $seen in *"|$line|"*) return ;; esac
  seen="$seen|$line|"
  printf '%s\n' "$line"
  failures=$((failures + 1))
}

if ! command -v plutil >/dev/null 2>&1; then
  fail "tool" "plutil" missing
  exit 1
fi

pbx_rel=Runner.xcodeproj/project.pbxproj
pbx=$macos/$pbx_rel
ent_rel=Runner/Release.entitlements
ent=$macos/$ent_rel
info_rel=Runner/Info.plist
info=$macos/$info_rel
scheme_rel=Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme
policy_rel=tool/macos_release_policy.sh

contains() { # <needle> <list...>
  local n=$1 x
  shift
  for x in "$@"; do [[ $x == "$n" ]] && return 0; done
  return 1
}

# A committed file that is absent is a failure, reported once.
have_file() { # <relative path>
  [[ -f $macos/$1 ]] && return 0
  fail "$1" file missing
  return 1
}

# --- project file model ---------------------------------------------------------

pget() { plutil -extract "$1" raw -o - "$pbx" 2>>"$errf"; }

pbx_ok=0
runner_list="" tests_list="" proj_list=""
load_pbx() {
  [[ -f $pbx ]] || { fail "$pbx_rel" file missing; return; }
  if ! plutil -lint "$pbx" >/dev/null 2>>"$errf"; then
    fail "$pbx_rel" file unreadable
    return
  fi
  local rootobj id isa name
  rootobj=$(pget rootObject) || { fail "$pbx_rel" file unreadable; return; }
  proj_list=$(pget "objects.$rootobj.buildConfigurationList") || true
  for id in $(plutil -extract objects raw -o - "$pbx" 2>>"$errf"); do
    isa=$(pget "objects.$id.isa") || continue
    [[ $isa == PBXNativeTarget ]] || continue
    name=$(pget "objects.$id.name") || continue
    case $name in
      Runner) runner_list=$(pget "objects.$id.buildConfigurationList") || true ;;
      RunnerTests) tests_list=$(pget "objects.$id.buildConfigurationList") || true ;;
    esac
  done
  [[ -n $proj_list ]] || fail "$pbx_rel" "project build configurations" missing
  [[ -n $runner_list ]] || fail "$pbx_rel" "Runner target" missing
  [[ -n $tests_list ]] || fail "$pbx_rel" "RunnerTests target" missing
  [[ -n $proj_list && -n $runner_list && -n $tests_list ]] && pbx_ok=1
}

cfg_id() { # <list id> <configuration name> -> configuration id
  local i=0 c n
  while c=$(pget "objects.$1.buildConfigurations.$i"); do
    n=$(pget "objects.$c.name") || n=""
    if [[ $n == "$2" ]]; then
      printf '%s\n' "$c"
      return 0
    fi
    i=$((i + 1))
  done
  return 1
}

cfg_names() { # <list id>
  local i=0 c
  while c=$(pget "objects.$1.buildConfigurations.$i"); do
    pget "objects.$c.name" || true
    i=$((i + 1))
  done
}

cfg_keys() { plutil -extract "objects.$1.buildSettings" raw -o - "$pbx" 2>>"$errf" || true; }

# Effective value of a setting for one configuration, by Apple's precedence for
# these settings (S13 keeps the xcconfig levels empty): the Runner target's
# build settings, then the project's. The [sdk=macosx*] form wins over the plain
# key. Sets EFF and EFF_SET.
EFF="" EFF_SET=0
eff() { # <configuration name> <setting>
  EFF=""
  EFF_SET=0
  local list c keys k
  for list in "$runner_list" "$proj_list"; do
    c=$(cfg_id "$list" "$1") || continue
    keys=$(cfg_keys "$c")
    for k in "$2[sdk=macosx*]" "$2"; do
      if printf '%s\n' "$keys" | grep -Fxq -- "$k"; then
        EFF=$(pget "objects.$c.buildSettings.$k") || EFF=""
        EFF_SET=1
        return 0
      fi
    done
  done
  return 0
}

# Does a configuration set the setting in any form (plain or conditional)?
cfg_sets() { # <configuration id> <setting>
  cfg_keys "$1" | grep -Eq "^$2(\\[.*\\])?\$"
}

# Any conditional form other than [sdk=macosx*] fails, so nothing is resolved
# by guesswork (S3 to S6, S14).
check_conditionals() {
  local list c n k s keys
  for list in "$runner_list" "$proj_list"; do
    i=0
    while c=$(pget "objects.$list.buildConfigurations.$i"); do
      keys=$(cfg_keys "$c")
      for s in "${ZB_SIGNING_SETTINGS[@]}" PRODUCT_BUNDLE_IDENTIFIER MACOSX_DEPLOYMENT_TARGET; do
        while IFS= read -r k; do
          [[ -n $k ]] || continue
          [[ $k == "$s[sdk=macosx*]" ]] && continue
          fail "$pbx_rel" "$s" "conditional form not allowed"
        done < <(printf '%s\n' "$keys" | grep -F -- "$s[" || true)
      done
      i=$((i + 1))
    done
  done
}

xcconfig_value() { # <file> <setting> -> value after "="
  sed -nE "s/^[[:space:]]*$2[[:space:]]*=[[:space:]]*(.*[^[:space:]])[[:space:]]*\$/\\1/p" "$1" | head -n 1
}

# --- S1 to S6, S12 (project file) ----------------------------------------------

check_s1() {
  local f=Runner/Configs/AppInfo.xcconfig n v c
  if have_file "$f"; then
    n=$(grep -cE '^[[:space:]]*PRODUCT_BUNDLE_IDENTIFIER[[:space:]]*=' "$macos/$f" || true)
    if [[ $n -ne 1 ]]; then
      fail "$f" PRODUCT_BUNDLE_IDENTIFIER "not set exactly once"
    else
      v=$(xcconfig_value "$macos/$f" PRODUCT_BUNDLE_IDENTIFIER)
      [[ $v == "$ZB_APP_ID" ]] || fail "$f" PRODUCT_BUNDLE_IDENTIFIER "differs from policy"
    fi
  fi
  [[ $pbx_ok -eq 1 ]] || return 0
  local i=0
  while c=$(pget "objects.$runner_list.buildConfigurations.$i"); do
    cfg_sets "$c" PRODUCT_BUNDLE_IDENTIFIER && fail "$pbx_rel" PRODUCT_BUNDLE_IDENTIFIER "not allowed"
    i=$((i + 1))
  done
}

check_s2() {
  [[ $pbx_ok -eq 1 ]] || return 0
  local name c v
  for name in Debug Release Profile; do
    if c=$(cfg_id "$tests_list" "$name"); then
      v=$(pget "objects.$c.buildSettings.PRODUCT_BUNDLE_IDENTIFIER") || v=""
    else
      v=""
    fi
    [[ $v == "$ZB_TEST_ID" ]] || fail "$pbx_rel" PRODUCT_BUNDLE_IDENTIFIER "differs from policy"
  done
}

check_s3_to_s6() {
  [[ $pbx_ok -eq 1 ]] || return 0
  check_conditionals
  eff Release DEVELOPMENT_TEAM
  { [[ $EFF_SET -eq 1 && $EFF == "$ZB_TEAM_ID" ]]; } || fail "$pbx_rel" DEVELOPMENT_TEAM "differs from policy"
  eff Release CODE_SIGN_IDENTITY
  { [[ $EFF_SET -eq 1 && -n $EFF && $EFF != "-" ]]; } || fail "$pbx_rel" CODE_SIGN_IDENTITY "ad hoc or unset"
  eff Release CODE_SIGN_STYLE
  { [[ $EFF_SET -eq 1 && $EFF == Automatic ]]; } || fail "$pbx_rel" CODE_SIGN_STYLE "differs from policy"
  eff Release PROVISIONING_PROFILE_SPECIFIER
  { [[ $EFF_SET -eq 0 || -z $EFF ]]; } || fail "$pbx_rel" PROVISIONING_PROFILE_SPECIFIER "not allowed"
  eff Release CODE_SIGN_ENTITLEMENTS
  { [[ $EFF_SET -eq 1 && $EFF == "$ent_rel" ]]; } || fail "$pbx_rel" CODE_SIGN_ENTITLEMENTS "differs from policy"
  # Nothing the policy bans may be set in any configuration, in any form.
  local list c i s
  for list in "$runner_list" "$proj_list"; do
    i=0
    while c=$(pget "objects.$list.buildConfigurations.$i"); do
      for s in "${ZB_PROJECT_BANNED_SETTINGS[@]}"; do
        ! cfg_sets "$c" "$s" || fail "$pbx_rel" "$s" "not allowed"
      done
      i=$((i + 1))
    done
  done
}

# --- S7, S8 (entitlements) ---------------------------------------------------

check_s7_s8() {
  have_file "$ent_rel" || return 0
  if ! plutil -lint "$ent" >/dev/null 2>>"$errf"; then
    fail "$ent_rel" file unreadable
    return 0
  fi
  local keys k esc forbidden=0
  keys=$(plutil -p "$ent" 2>>"$errf" | sed -nE 's/^  "([^"]+)" => .*$/\1/p')
  local want have
  want=$(printf '%s\n' "${ZB_ENTITLEMENT_KEYS[@]}" "$ZB_KEYCHAIN_KEY" | sort)
  have=$(printf '%s\n' "$keys" | sort)
  [[ $want == "$have" ]] || fail "$ent_rel" entitlements "keys differ from policy"
  if printf '%s\n' "$keys" | grep -Fxq -- "$ZB_KEYCHAIN_KEY"; then
    local kc_count kc_first
    kc_count=$(plutil -extract "$ZB_KEYCHAIN_KEY" raw -o - "$ent" 2>>"$errf") || kc_count=""
    kc_first=$(plutil -extract "$ZB_KEYCHAIN_KEY.0" raw -o - "$ent" 2>>"$errf") || kc_first=""
    { [[ $kc_count == 1 && $kc_first == "$ZB_KEYCHAIN_GROUP_SOURCE" ]]; } ||
      fail "$ent_rel" entitlements "keychain group differs from policy"
  fi
  for k in "${ZB_ENTITLEMENT_KEYS[@]}"; do
    esc=${k//./\\.}
    if printf '%s\n' "$keys" | grep -Fxq -- "$k"; then
      [[ $(plutil -type "$esc" "$ent" 2>>"$errf") == bool && $(plutil -extract "$esc" raw -o - "$ent" 2>>"$errf") == true ]] ||
        fail "$ent_rel" entitlements "value not true"
    fi
  done
  while IFS= read -r k; do
    [[ -n $k ]] || continue
    if contains "$k" "${ZB_FORBIDDEN_KEYS[@]}" || [[ $k == *"$ZB_FORBIDDEN_SUBSTRING"* ]]; then
      forbidden=1
    fi
  done <<<"$keys"
  [[ $forbidden -eq 0 ]] || fail "$ent_rel" entitlements "forbidden key not allowed"
}

# --- S9 (scheme) ---------------------------------------------------------------

check_s9() {
  have_file "$scheme_rel" || return 0
  local cfg
  cfg=$(awk '
    /<ArchiveAction/ { in_a = 1 }
    in_a && /buildConfiguration[[:space:]]*=/ {
      sub(/.*buildConfiguration[[:space:]]*=[[:space:]]*"/, ""); sub(/".*/, ""); print; exit
    }
    in_a && />/ { exit }
  ' "$macos/$scheme_rel")
  [[ $cfg == Release ]] || fail "$scheme_rel" "ArchiveAction buildConfiguration" "differs from policy"
}

# --- S10, S11, S12 (Info.plist, Podfile) --------------------------------------

check_s10_s11() {
  have_file "$info_rel" || return 0
  if ! plutil -lint "$info" >/dev/null 2>>"$errf"; then
    fail "$info_rel" file unreadable
    return 0
  fi
  local v t
  v=$(plutil -extract LSApplicationCategoryType raw -o - "$info" 2>>"$errf") || v=""
  [[ $v == "$ZB_CATEGORY" ]] || fail "$info_rel" LSApplicationCategoryType "differs from policy"
  case $ZB_EXPORT_KEY_STATE in
    absent)
      plutil -type ITSAppUsesNonExemptEncryption "$info" >/dev/null 2>>"$errf" &&
        fail "$info_rel" ITSAppUsesNonExemptEncryption "differs from policy"
      ;;
    false)
      t=$(plutil -type ITSAppUsesNonExemptEncryption "$info" 2>>"$errf") || t=""
      v=$(plutil -extract ITSAppUsesNonExemptEncryption raw -o - "$info" 2>>"$errf") || v=""
      { [[ $t == bool && $v == false ]]; } || fail "$info_rel" ITSAppUsesNonExemptEncryption "differs from policy"
      ;;
    *)
      fail "$policy_rel" EXPORT_KEY_STATE "differs from policy"
      ;;
  esac
}

check_s12() {
  local target="" name c v first="" same=1 i=0
  if [[ $pbx_ok -eq 1 ]]; then
    for name in $(cfg_names "$proj_list"); do
      c=$(cfg_id "$proj_list" "$name") || continue
      v=$(pget "objects.$c.buildSettings.MACOSX_DEPLOYMENT_TARGET") || v=""
      [[ -n $v ]] || same=0
      if [[ -z $first ]]; then first=$v; elif [[ $v != "$first" ]]; then same=0; fi
    done
    if [[ $same -eq 1 && -n $first ]]; then
      target=$first
    else
      fail "$pbx_rel" MACOSX_DEPLOYMENT_TARGET "differs between configurations"
    fi
    while c=$(pget "objects.$runner_list.buildConfigurations.$i"); do
      cfg_sets "$c" MACOSX_DEPLOYMENT_TARGET && fail "$pbx_rel" MACOSX_DEPLOYMENT_TARGET "not allowed"
      i=$((i + 1))
    done
  fi
  if have_file Podfile; then
    v=$(sed -nE "s/^platform :osx, '([^']*)'.*\$/\\1/p" "$macos/Podfile" | head -n 1)
    { [[ -n $target && $v == "$target" ]]; } || { [[ -z $target ]] || fail Podfile platform "differs from deployment target"; }
    [[ -n $v ]] || fail Podfile platform "differs from deployment target"
  fi
  if [[ -f $info ]] && plutil -lint "$info" >/dev/null 2>>"$errf"; then
    v=$(plutil -extract LSMinimumSystemVersion raw -o - "$info" 2>>"$errf") || v=""
    [[ $v == '$(MACOSX_DEPLOYMENT_TARGET)' ]] || fail "$info_rel" LSMinimumSystemVersion "differs from policy"
  fi
}

# --- S13 (xcconfig layers) ---------------------------------------------------

committed_xcconfigs=(
  Flutter/Flutter-Debug.xcconfig
  Flutter/Flutter-Release.xcconfig
  Runner/Configs/AppInfo.xcconfig
  Runner/Configs/Debug.xcconfig
  Runner/Configs/Release.xcconfig
  Runner/Configs/Warnings.xcconfig
)

check_s13() {
  local f s inc line want have d
  local extra=()
  [[ -f $macos/Flutter/ephemeral/Flutter-Generated.xcconfig ]] && extra+=(Flutter/ephemeral/Flutter-Generated.xcconfig)
  # Only the Pods xcconfig files that layer onto the app and its test target.
  # CocoaPods writes an empty CODE_SIGN_IDENTITY into each pod target's own
  # files; those never reach the Runner target.
  for d in Pods-Runner Pods-RunnerTests; do
    if [[ -d $macos/Pods/Target\ Support\ Files/$d ]]; then
      while IFS= read -r f; do
        extra+=("${f#"$macos"/}")
      done < <(find "$macos/Pods/Target Support Files/$d" -name '*.xcconfig' -type f 2>>"$errf" | sort)
    fi
  done
  for f in "${committed_xcconfigs[@]}" ${extra[@]+"${extra[@]}"}; do
    [[ -f $macos/$f ]] || { have_file "$f"; continue; }
    for s in "${ZB_SIGNING_SETTINGS[@]}"; do
      grep -Eq "^[[:space:]]*$s([[:space:]]*\\[[^]]*\\])*[[:space:]]*=" "$macos/$f" &&
        fail "$f" "$s" "not allowed in xcconfig"
    done
  done
  for f in "${committed_xcconfigs[@]}"; do
    [[ -f $macos/$f ]] || continue
    have=$(grep -E '^[[:space:]]*#include' "$macos/$f" | sed -E 's/[[:space:]]+$//' | sort || true)
    want=""
    for inc in "${ZB_ALLOWED_INCLUDES[@]}"; do
      [[ ${inc%%|*} == "$f" ]] && want="$want${inc#*|}"$'\n'
    done
    want=$(printf '%s' "$want" | sed '/^$/d' | sort)
    [[ $have == "$want" ]] || fail "$f" "#include" "not in the allowed set"
  done
}

# --- S14 (Debug and Profile stay team-free) -------------------------------------

check_s14() {
  [[ $pbx_ok -eq 1 ]] || return 0
  local name
  for name in Debug Profile; do
    eff "$name" DEVELOPMENT_TEAM
    { [[ $EFF_SET -eq 0 || -z $EFF ]]; } || fail "$pbx_rel" DEVELOPMENT_TEAM "set in Debug or Profile"
    eff "$name" CODE_SIGN_IDENTITY
    { [[ $EFF_SET -eq 1 && $EFF == "-" ]]; } || fail "$pbx_rel" CODE_SIGN_IDENTITY "not ad hoc in Debug or Profile"
  done
}

# --- run -------------------------------------------------------------------------

load_pbx
if [[ $mode == full ]]; then
  check_s1
  check_s2
  check_s3_to_s6
  check_s7_s8
  check_s9
  check_s10_s11
  check_s12
fi
check_s13
check_s14

[[ $failures -eq 0 ]] || exit 1

if [[ $mode == debug ]]; then
  if [[ $seam -eq 1 ]]; then
    echo "GUARD-01 debug-only passed (fixture tree)"
  else
    echo "GUARD-01 debug-only passed (2 checks)"
  fi
elif [[ $seam -eq 1 ]]; then
  echo "GUARD-01 passed (fixture tree)"
else
  echo "GUARD-01 passed (14 checks)"
fi
