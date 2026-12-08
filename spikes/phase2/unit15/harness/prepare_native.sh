#!/usr/bin/env bash
# Prepares the Cactus 4.0.0 runtime for the harness (spike only, never merged).
#   Android: links the verified android-arm64/libcactus.a into libcactus.so
#            (jniLibs), with libc++ linked statically.
#   iOS:     copies the verified ios-arm64/libcactus.a for -force_load.
# Also copies whistle.cact into assets. Binaries are git-ignored.
#
# Usage: prepare_native.sh <dir holding manifest.json, android-arm64/, ios-arm64/, whistle.cact>
set -euo pipefail

src=${1:?cactus download dir}
here=$(cd "$(dirname "$0")" && pwd)
ndk=${ANDROID_NDK:-$(ls -d "$HOME"/Library/Android/sdk/ndk/* | sort -V | tail -1)}
cxx=$ndk/toolchains/llvm/prebuilt/darwin-x86_64/bin/aarch64-linux-android24-clang++

check() {  # file, manifest key
  want=$(python3 -I -c "import json,sys; print(json.load(open(sys.argv[1]))['files'][sys.argv[2]]['sha256'])" "$src/manifest.json" "$2")
  have=$(shasum -a 256 "$1" | cut -d' ' -f1)
  [[ $want == "$have" ]] || { echo "SHA-256 mismatch: $1" >&2; exit 1; }
}
check "$src/android-arm64/libcactus.a" android-arm64/libcactus.a
check "$src/ios-arm64/libcactus.a" ios-arm64/libcactus.a
[[ $(shasum -a 256 "$src/whistle.cact" | cut -d' ' -f1) == b6e02f048568ac5d01a2042556c658061e699acbc0aa2a1439f52f3d461dffeb ]] ||
  { echo "SHA-256 mismatch: whistle.cact" >&2; exit 1; }

jni=$here/android/app/src/main/jniLibs/arm64-v8a
mkdir -p "$jni" "$here/native/ios" "$here/assets"
"$cxx" -shared -o "$jni/libcactus.so" \
  -Wl,--whole-archive "$src/android-arm64/libcactus.a" -Wl,--no-whole-archive \
  -static-libstdc++ -lm -llog -Wl,-z,max-page-size=16384
cp "$src/ios-arm64/libcactus.a" "$here/native/ios/libcactus.a"
cp "$src/whistle.cact" "$here/assets/whistle.cact"
echo "Android: $(ls -l "$jni/libcactus.so" | awk '{print $5}') bytes; iOS archive and whistle.cact copied."
