#!/usr/bin/env bash
# Runs Zip Captions' app tests on an iOS Simulator.
#
# Usage: run_ios_app_tests.sh <simulator-udid>
#
# The Simulator cannot clear app data between tests, so each test that needs an
# unasked microphone (tagged "fresh") gets its own run: Patrol removes the app
# after a run.
set -euo pipefail

udid=${1:?usage: $0 <simulator-udid>}
cd "$(dirname "$0")/../packages/zip_captions"
export PATROL_ANALYTICS_ENABLED=false

# A leftover install would carry an earlier permission answer.
xcrun simctl uninstall "$udid" app.zipcaptions.captions || true

failed=0
for tag in perm1 perm4 exp1; do
  patrol test --device "$udid" --tags "$tag" || failed=1
done
patrol test --device "$udid" --exclude-tags fresh || failed=1
exit $failed
