#!/usr/bin/env bash
# Runs the Android app tests. Run from packages/zip_captions.
#
# Usage: ci_android_app_tests.sh [device-id]   (default emulator-5554, CI's)
# Also used by tool/prerelease_tests.sh on the release Mac.
#
# Patrol shows Gradle's error only with --verbose, which also prints device
# logs. The full output stays in a file on the runner; only result and error
# lines are printed (SECURITY-03).
set -uo pipefail

device=${1:-emulator-5554}
log=${RUNNER_TEMP:-${TMPDIR:-/tmp}}/patrol.log

# A slow hosted emulator can report its own launcher as "not responding". That
# popup covers the app and blocks every permission dialog and Back press.
adb -s "$device" shell settings put global hide_error_dialogs 1
adb -s "$device" shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null
patrol test --verbose --device "$device" >"$log" 2>&1
status=$?

grep -aE '📝|✅|❌|⏩|⏱' "$log" | grep -av 'flutter:'

if [ "$status" -ne 0 ]; then
  echo '--- error lines'
  grep -aE 'What went wrong|FAILED|FAILURE|Test run failed|Tests on .* failed|Instrumentation|INSTRUMENTATION_|Process crashed|OutOfMemory|No space left|Exception:|should have run|did not run|^[[:space:]]*: +- ' "$log" |
    grep -av 'flutter:' | cut -c1-300 | head -80
  # Gradle gives its reason on the lines after "What went wrong" (a task
  # name and a message about the build, never recognised text).
  echo '--- Gradle failure reason'
  grep -a -A4 'What went wrong' "$log" | grep -av 'flutter:' | cut -c1-300 | head -20
  echo '--- focused window and "not responding" reports'
  adb -s "$device" shell dumpsys window | grep -E 'mCurrentFocus|mFocusedApp'
  adb -s "$device" logcat -d -s ActivityManager:E | grep -E 'ANR in|Reason:' | head -20
  python3 ../../tool/android_test_failures.py build/app/outputs/androidTest-results
fi
exit "$status"
