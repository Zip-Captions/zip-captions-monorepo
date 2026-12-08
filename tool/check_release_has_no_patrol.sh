#!/usr/bin/env bash
# Fails if an Android build holds Patrol or the test-only libraries it brings
# (patrol-security-10.md, obligation 1).
#
# Usage: check_release_has_no_patrol.sh <apk> [r8-mapping.txt]
# A minified build renames classes, so pass its mapping file as well.
set -euo pipefail

apk=${1:?usage: $0 <apk> [mapping.txt]}
mapping=${2:-}
analyzer=${APKANALYZER:-${ANDROID_HOME:?set ANDROID_HOME}/cmdline-tools/latest/bin/apkanalyzer}
banned='(pl\.leancode\.patrol|org\.http4k|io\.ktor|com\.squareup\.okhttp|org\.junit|androidx\.test)\.'

names=$("$analyzer" dex packages "$apk" | awk -F'\t' '{print $NF}')
if [[ -n $mapping ]]; then
  names+=$'\n'$(grep -E '^[^ #].* -> ' "$mapping" | sed 's/ -> .*//')
fi

# A broken listing must not pass: the app's own code has to be in it.
if ! grep -q 'app\.zipcaptions\.captions' <<<"$names"; then
  echo "Cannot read the app's classes from $apk" >&2
  exit 2
fi

if found=$(grep -E "$banned" <<<"$names"); then
  echo "Test-only code found in $apk:" >&2
  head -20 <<<"$found" >&2
  exit 1
fi
echo "No test-only code in $apk"
