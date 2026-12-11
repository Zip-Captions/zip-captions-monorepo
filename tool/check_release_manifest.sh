#!/usr/bin/env bash
# Prints the permissions of the merged Android release manifest and fails if
# the network security configuration is missing or allows cleartext.
#
# Which permissions are allowed is not repeated here: the Gradle task
# checkReleaseManifestPermissions already fails the release build on any other.
#
# Usage: check_release_manifest.sh <merged AndroidManifest.xml> <res/xml dir>
set -euo pipefail

manifest=${1:?merged AndroidManifest.xml}
config=${2:?res/xml directory}/network_security_config.xml

if [ ! -f "$manifest" ]; then
  echo "No merged manifest at $manifest" >&2
  exit 1
fi

echo "Release permissions:"
# Attributes may be on the lines after the tag, so join them first.
tr '\n' ' ' < "$manifest" |
  grep -o '<uses-permission[^>]*>' |
  sed -E 's/.*android:name="([^"]+)".*/  \1/' |
  sort -u

if ! grep -q 'android:networkSecurityConfig="@xml/network_security_config"' "$manifest"; then
  echo "The release manifest names no network security configuration." >&2
  exit 1
fi
if ! grep -q 'cleartextTrafficPermitted="false"' "$config" ||
  grep -q 'cleartextTrafficPermitted="true"' "$config"; then
  echo "The network security configuration does not forbid cleartext." >&2
  exit 1
fi
echo "Network security configuration: cleartext forbidden."
