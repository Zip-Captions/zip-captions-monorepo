#!/usr/bin/env bash
# Runs the Android app tests in CI. Run from packages/zip_captions.
#
# Patrol shows Gradle's error only with --verbose, which also prints device
# logs. The full output stays in a file on the runner; only result and error
# lines are printed (SECURITY-03).
set -uo pipefail

log=${RUNNER_TEMP:-/tmp}/patrol.log

# A slow hosted emulator can report its own launcher as "not responding". That
# popup covers the app and blocks every permission dialog and Back press.
adb shell settings put global hide_error_dialogs 1
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null
patrol test --verbose --device emulator-5554 >"$log" 2>&1
status=$?

grep -aE '📝|✅|❌|⏩|⏱' "$log" | grep -av 'flutter:'

if [ "$status" -ne 0 ]; then
  echo '--- error lines'
  grep -aE 'What went wrong|FAILED|FAILURE|Test run failed|Tests on .* failed|Instrumentation|INSTRUMENTATION_|Process crashed|OutOfMemory|No space left|Exception:|should have run|did not run|^[[:space:]]*: +- ' "$log" |
    grep -av 'flutter:' | cut -c1-300 | head -80
  echo '--- focused window and "not responding" reports'
  adb shell dumpsys window | grep -E 'mCurrentFocus|mFocusedApp'
  adb logcat -d -s ActivityManager:E | grep -E 'ANR in|Reason:' | head -20
  python3 ../../tool/android_test_failures.py build/app/outputs/androidTest-results
fi
exit "$status"
