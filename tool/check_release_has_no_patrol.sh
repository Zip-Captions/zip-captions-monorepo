#!/usr/bin/env bash
# Fails if an Android build holds Patrol or the test-only libraries it brings
# (patrol-security-10.md, obligation 1).
#
# Usage: check_release_has_no_patrol.sh <apk-or-aab> [r8-mapping.txt]
# A minified build renames classes, so pass its mapping file as well.
# An app bundle (.aab) is read directly: its base module's dex files are
# listed with the SDK's dexdump.
set -euo pipefail

build=${1:?usage: $0 <apk-or-aab> [mapping.txt]}
mapping=${2:-}
sdk=${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}}
banned='(pl\.leancode\.patrol|org\.http4k|io\.ktor|com\.squareup\.okhttp|org\.junit|androidx\.test)\.'

case $build in
  *.aab)
    dexdump=${DEXDUMP:-$(ls -d "$sdk"/build-tools/*/dexdump 2>/dev/null | sort -V | tail -1)}
    [[ -x $dexdump ]] || { echo "dexdump not found; set ANDROID_HOME or DEXDUMP" >&2; exit 2; }
    work=$(mktemp -d)
    trap 'rm -rf "$work"' EXIT
    unzip -q "$build" 'base/dex/*.dex' -d "$work"
    names=$(for dex in "$work"/base/dex/*.dex; do "$dexdump" "$dex"; done |
      sed -nE "s/^ *Class descriptor *: *'L(.*);'$/\1/p" | tr / .)
    ;;
  *.apk)
    analyzer=${APKANALYZER:-$sdk/cmdline-tools/latest/bin/apkanalyzer}
    names=$("$analyzer" dex packages "$build" | awk -F'\t' '{print $NF}')
    ;;
  *)
    echo "Not an .apk or .aab: $build" >&2
    exit 2
    ;;
esac

if [[ -n $mapping ]]; then
  names+=$'\n'$(grep -E '^[^ #].* -> ' "$mapping" | sed 's/ -> .*//')
fi

# A broken listing must not pass: the app's own code has to be in it.
if ! grep -q 'app\.zipcaptions\.captions' <<<"$names"; then
  echo "Cannot read the app's classes from $build" >&2
  exit 2
fi

if found=$(grep -E "$banned" <<<"$names"); then
  echo "Test-only code found in $build:" >&2
  head -20 <<<"$found" >&2
  exit 1
fi
echo "No test-only code in $build"
