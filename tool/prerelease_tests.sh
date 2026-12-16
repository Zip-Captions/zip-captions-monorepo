#!/usr/bin/env bash
# Pre-release test validation for Zip Captions (#76).
#
# Usage: tool/prerelease_tests.sh android|ios|macos
#
# Runs on the release Mac the checks that hosted CI cannot be relied on for:
# GitHub often provides no Mac runner, and the Android emulator job fails at
# random. It builds, signs and uploads nothing. Releases stay the manual steps
# in docs/RELEASING.md.
#
# The macos mode (Zip Broadcast, Unit 16) runs analyze and unit tests, the
# guard tests, GUARD-01 --debug-only, the macOS integration test, then GUARD-01
# in full. It never runs `flutter build macos` or `flutter run`, and it refuses
# to start when any ZB_GUARD_* test seam is set in the environment.
#
# Steps, stopping at the first failure (no retry, no skip):
#   1. preconditions: no modified tracked files (opencode.json aside), the
#      Flutter version CI pins, the patrol_cli version CI pins;
#   2. analyze and unit tests across the workspace;
#   3. the app tests on an emulator or Simulator this script starts and stops.
#      The device is always passed by id, so an attached phone is never used.
set -euo pipefail

platform=${1:-}
case $platform in
  android | ios | macos) ;;
  *)
    echo "usage: $0 android|ios|macos" >&2
    exit 64
    ;;
esac

root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
if [[ $platform == macos ]]; then
  seams=$(env | sed -nE 's/^(ZB_GUARD_[A-Za-z0-9_]*)=.*/\1/p' || true)
  if [[ -n $seams ]]; then
    printf 'STOPPED: test seam variables are set (the guards would not run for real):\n%s\n' "$seams" >&2
    exit 1
  fi
fi
export PATROL_ANALYTICS_ENABLED=false
sdk=${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}}
tmp=${TMPDIR:-/tmp}
logs=$(mktemp -d "${tmp%/}/prerelease-tests.XXXXXX")

android_avd=ZipCaptions_CI_API_34 # API 34, the CI emulator's level
android_port=5580
ios_sim_name="ZipCaptions Release"
ios_sim_type="iPhone 17"

step() { printf '\n=== %s\n' "$*"; }
fail() {
  printf '\nSTOPPED: %s\n' "$*" >&2
  if [[ -n $(ls -A "$logs") ]]; then
    echo "Logs: $logs" >&2
  else
    rmdir "$logs"
  fi
  exit 1
}

# --- 1. Preconditions ------------------------------------------------------

step "Preconditions"

dirty=$(git status --porcelain --untracked-files=no | grep -v ' opencode\.json$' || true)
[[ -z $dirty ]] || fail "modified tracked files (commit or stash them):
$dirty"

flutter_pin=$(sed -nE 's/^ *FLUTTER_VERSION: *"([^"]+)".*/\1/p' .github/workflows/ci.yml)
flutter_have=$(flutter --version --machine 2>/dev/null |
  python3 -c 'import json, sys; print(json.load(sys.stdin)["frameworkVersion"])')
[[ $flutter_have == "$flutter_pin" ]] ||
  fail "Flutter $flutter_have; CI pins $flutter_pin (.github/workflows/ci.yml)"

patrol_have="not used"
if [[ $platform != macos ]]; then
  patrol_pin=$(sed -nE 's/^ *PATROL_CLI_VERSION: *"([^"]+)".*/\1/p' .github/workflows/mobile-tests.yml)
  patrol_have=$(patrol --version 2>/dev/null | sed -nE 's/^patrol_cli v([^ ]+).*/\1/p' | head -1 || true)
  [[ $patrol_have == "$patrol_pin" ]] ||
    fail "patrol_cli '${patrol_have:-not found}'; CI pins $patrol_pin. Run: dart pub global activate patrol_cli $patrol_pin"
fi

branch=$(git branch --show-current)
commit=$(git rev-parse --short HEAD)
echo "Branch $branch, commit $commit, Flutter $flutter_have, patrol_cli $patrol_have"

# --- 2. Analyze and unit tests --------------------------------------------

step "Analyze"
melos run analyze --no-select 2>&1 | tee "$logs/analyze.log" || fail "analyze"

step "Unit tests"
melos run test --no-select 2>&1 | tee "$logs/unit-tests.log" || fail "unit tests"
# melos prefixes each package's lines with "[package]: "; flutter test ends
# with "mm:ss +passed ~skipped: All tests passed!".
unit_summary=$(sed -nE 's/^\[([^]]+)\]: .*\+([0-9]+)( ~([0-9]+))?: All tests passed.*/\1 \2 \4/p' \
  "$logs/unit-tests.log" |
  awk '{ s = $1 " " $2 " passed"; if ($3 != "") s = s ", " $3 " skipped"; print s }' |
  paste -sd';' - | sed 's/;/; /g')

# --- 3. App tests on a device this script starts -----------------------------

run_android() {
  local emulator=$sdk/emulator/emulator device=emulator-$android_port
  [[ -x $emulator ]] || fail "Android emulator not found under $sdk; set ANDROID_HOME"
  "$emulator" -list-avds | grep -qx "$android_avd" || fail "AVD $android_avd not found"
  if adb -s "$device" get-state >/dev/null 2>&1; then
    fail "$device is already running; close it first"
  fi

  step "Starting $android_avd as $device (fresh data, no window)"
  "$emulator" -avd "$android_avd" -port "$android_port" -wipe-data -no-snapshot \
    -no-window -no-audio -no-boot-anim >"$logs/emulator.log" 2>&1 &
  local pid=$!
  trap 'adb -s "'"$device"'" emu kill >/dev/null 2>&1 || true; kill '"$pid"' 2>/dev/null || true' EXIT

  local deadline=$((SECONDS + 600))
  until [[ $(adb -s "$device" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r') == 1 ]]; do
    kill -0 "$pid" 2>/dev/null || fail "the emulator exited (is $android_avd open elsewhere?); see emulator.log"
    ((SECONDS < deadline)) || fail "the emulator did not boot within 10 minutes"
    sleep 3
  done
  for scale in window_animation_scale transition_animation_scale animator_duration_scale; do
    adb -s "$device" shell settings put global "$scale" 0
  done

  step "App tests (Android, $device)"
  (cd packages/zip_captions && bash ../../tool/ci_android_app_tests.sh "$device") ||
    fail "app tests on $device"
  device_summary="Android emulator $android_avd"
}

run_ios() {
  local udid runtime
  udid=$(xcrun simctl list devices available -j | python3 -c '
import json, sys
name = sys.argv[1]
for devices in json.load(sys.stdin)["devices"].values():
    for d in devices:
        if d["name"] == name:
            print(d["udid"]); raise SystemExit' "$ios_sim_name")
  if [[ -z $udid ]]; then
    runtime=$(xcrun simctl list runtimes available -j | python3 -c '
import json, sys
ios = [r for r in json.load(sys.stdin)["runtimes"] if r["platform"] == "iOS"]
print(max(ios, key=lambda r: [int(x) for x in r["version"].split(".")])["identifier"] if ios else "")')
    [[ -n $runtime ]] || fail "no iOS Simulator runtime installed"
    step "Creating Simulator \"$ios_sim_name\" ($ios_sim_type, $runtime)"
    udid=$(xcrun simctl create "$ios_sim_name" "$ios_sim_type" "$runtime") ||
      fail "could not create the Simulator"
  fi

  step "Erasing and booting \"$ios_sim_name\" ($udid)"
  xcrun simctl shutdown "$udid" >/dev/null 2>&1 || true
  xcrun simctl erase "$udid"
  trap 'xcrun simctl shutdown "'"$udid"'" >/dev/null 2>&1 || true' EXIT
  xcrun simctl boot "$udid"
  xcrun simctl bootstatus "$udid" -b >/dev/null
  # The tests expect English (mobile-code-summary.md, Runbook).
  xcrun simctl spawn "$udid" defaults write -g AppleLanguages -array en
  xcrun simctl spawn "$udid" defaults write -g AppleLocale -string en_US

  step "App tests (iOS, $udid)"
  bash tool/run_ios_app_tests.sh "$udid" 2>&1 | tee "$logs/app-tests.log" ||
    fail "app tests on the Simulator"
  # Report the Simulator that actually ran, which may be a reused one with a
  # different device type or runtime than this script would create.
  device_summary=$(xcrun simctl list -j | python3 -c '
import json, sys
udid, data = sys.argv[1], json.load(sys.stdin)
runtimes = {r["identifier"]: r["name"] for r in data["runtimes"]}
types = {t["identifier"]: t["name"] for t in data["devicetypes"]}
for runtime, devices in data["devices"].items():
    for d in devices:
        if d["udid"] == udid:
            kind = types.get(d.get("deviceTypeIdentifier"), "unknown device")
            print("iOS Simulator %s (%s)" % (kind, runtimes.get(runtime, runtime)))
            raise SystemExit' "$udid")
}

run_macos() {
  local pass_debug='GUARD-01 debug-only passed (2 checks)' pass_full='GUARD-01 passed (14 checks)' out

  step "Guard tests"
  bash tool/test/check_macos_release_test.sh 2>&1 | tee "$logs/guard-tests.log" || fail "guard tests"
  guard_tests=$(tail -n 1 "$logs/guard-tests.log")

  step "GUARD-01 --debug-only (before any integration test run)"
  out=$(bash tool/check_macos_release_source.sh --debug-only) || {
    printf '%s\n' "$out"
    fail "GUARD-01 --debug-only"
  }
  printf '%s\n' "$out"
  [[ $(printf '%s\n' "$out" | tail -n 1) == "$pass_debug" ]] || fail "GUARD-01 --debug-only did not print its exact pass line"

  step "App tests (macOS, ad-hoc Debug build)"
  (cd packages/zip_broadcast && flutter test integration_test/app_test.dart -d macos 2>&1 | tee "$logs/app-tests.log") ||
    fail "app tests on macOS"
  device_summary="macOS desktop ($(sw_vers -productVersion))"

  step "GUARD-01"
  out=$(bash tool/check_macos_release_source.sh) || {
    printf '%s\n' "$out"
    fail "GUARD-01"
  }
  printf '%s\n' "$out"
  [[ $(printf '%s\n' "$out" | tail -n 1) == "$pass_full" ]] || fail "GUARD-01 did not print its exact pass line"
  guard_lines="$pass_debug; $pass_full; guard tests $guard_tests"
}

"run_$platform"

# --- Result ------------------------------------------------------------------

step "Passed ($platform)"
cat <<EOF
For the release-log.md Gates column:
  branch $branch, commit $commit, Flutter $flutter_have
  analyze clean; unit tests ${unit_summary:-passed}; app tests passed on $device_summary${guard_lines:+
  $guard_lines}
  (tool/prerelease_tests.sh $platform, $(date -u +%Y-%m-%dT%H:%MZ))
Next: build, check and upload by hand (docs/RELEASING.md).
EOF
rm -rf "$logs"
