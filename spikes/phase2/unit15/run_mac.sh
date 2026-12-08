#!/usr/bin/env bash
# Runs both engines over every manifest clip on this Mac, one at a time (no
# CPU contention), with all network access denied by the macOS sandbox.
# Results: data/<clip>.<engine>.metrics.json; scoring: score.py.
#
# Usage: run_mac.sh <whistle.cact> <libcactus-dir> <nemotron-model-dir> <python-with-sherpa_onnx>
set -euo pipefail

cact=${1:?whistle.cact}
cactus_dir=${2:?dir holding libcactus.a and cactus.h}
nemo=${3:?nemotron model dir}
py=${4:?python with sherpa_onnx 2.0.3}
here=$(cd "$(dirname "$0")" && pwd)
cd "$here"
deny='(version 1)(allow default)(deny network*)'

clang -O2 -mmacosx-version-min=12.0 -I"$cactus_dir" whistle_probe.c "$cactus_dir/libcactus.a" -lc++ -o whistle_probe 2>/dev/null

ids=$(python3 -I -c 'import json; print(" ".join(c["id"] for c in json.load(open("manifest.json"))["clips"]))')
for id in $ids; do
  wav=data/$id.wav
  lang=$(python3 -I -c "import json,sys; print([c['language'] for c in json.load(open('manifest.json'))['clips'] if c['id']==sys.argv[1]][0])" "$id")
  short=${lang%%-*}
  # Nemotron has no <en-CA> tag (en-US, en-GB only); fr-CA exists.
  nemo_lang=$lang
  [[ $lang == en-CA ]] && nemo_lang=en-US

  /usr/bin/time -l sandbox-exec -p "$deny" ./whistle_probe "$cact" "$wav" "$short" 500 \
    >"data/$id.whistle.metrics.txt" 2>"data/$id.whistle.time.txt"
  rss=$(awk '/maximum resident/ {print int($1/1e6)}' "data/$id.whistle.time.txt")
  echo "$id whistle: $(grep stream "data/$id.whistle.metrics.txt") peak_rss_mb=$rss"

  sandbox-exec -p "$deny" "$py" -I nemotron_probe.py "$nemo" "$wav" "$nemo_lang" 500 4 \
    >"data/$id.nemotron.metrics.json" 2>/dev/null
  echo "$id nemotron: $(cat "data/$id.nemotron.metrics.json")"
done
