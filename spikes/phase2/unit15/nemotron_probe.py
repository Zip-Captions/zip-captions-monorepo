"""Unit 15 spike probe (throwaway): Nemotron 3.5 streaming through sherpa-onnx 2.0.3.

Feeds a 16 kHz mono PCM16 WAV in fixed chunks, as live audio would arrive,
and records per-chunk decode time, when each token first appears (against
its own timestamp), endpoint finals, and peak memory. Writes the final text
next to the clip; prints only metrics.

Usage: nemotron_probe.py <model-dir> <clip.wav> <language> <chunk_ms> <threads>
"""
import json
import resource
import sys
import time
import wave

import numpy as np
import sherpa_onnx

model_dir, clip, language, chunk_ms, threads = sys.argv[1:6]
chunk = 16 * int(chunk_ms)

with wave.open(clip) as w:
    assert w.getframerate() == 16000 and w.getnchannels() == 1 and w.getsampwidth() == 2
    pcm = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).astype(np.float32) / 32768

t0 = time.perf_counter()
rec = sherpa_onnx.OnlineRecognizer.from_transducer(
    encoder=f"{model_dir}/encoder.int8.onnx",
    decoder=f"{model_dir}/decoder.int8.onnx",
    joiner=f"{model_dir}/joiner.int8.onnx",
    tokens=f"{model_dir}/tokens.txt",
    num_threads=int(threads),
    sample_rate=16000,
    feature_dim=80,
    enable_endpoint_detection=True,
    decoding_method="greedy_search",
)
load_ms = (time.perf_counter() - t0) * 1000

stream = rec.create_stream()
stream.set_option("language", language)

calls, lags, finals, seen = [], [], [], 0
segment_offset = 0.0  # audio seconds before the current segment
# Emission log: for each newly emitted token, the time it became visible,
# as audio time at the chunk's end plus the decode time (comparable with
# whistle_probe's calls.jsonl). Written next to the clip, never printed.
emissions = open(f"{clip}.nemotron.emissions.jsonl", "w")
for off in range(0, len(pcm) + 16 * 1120, chunk):  # tail padding flushes the last chunk
    part = pcm[off:off + chunk] if off < len(pcm) else np.zeros(chunk, dtype=np.float32)
    stream.accept_waveform(16000, part)
    t = time.perf_counter()
    while rec.is_ready(stream):
        rec.decode_stream(stream)
    calls.append((time.perf_counter() - t) * 1000)
    now_s = min(off + chunk, len(pcm)) / 16000
    result = rec.get_result_all(stream)
    stamps = list(result.timestamps)
    visible_s = now_s + calls[-1] / 1000
    for ts, tok in zip(stamps[seen:], list(result.tokens)[seen:]):
        lags.append((now_s - (segment_offset + ts)) * 1000)
        emissions.write(json.dumps({"t": round(visible_s, 3), "tok": tok}) + "\n")
    seen = len(stamps)
    if rec.is_endpoint(stream):
        if result.text.strip():
            finals.append(result.text.strip())
        segment_offset = (off + chunk) / 16000
        rec.reset(stream)
        seen = 0

result = rec.get_result(stream).strip()
if result:
    finals.append(result)
emissions.close()
with open(f"{clip}.nemotron.txt", "w") as f:
    f.write(" ".join(finals))

peak_mb = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 1e6  # bytes on macOS
lags = sorted(l for l in lags if l >= 0)
print(json.dumps({
    "audio_s": round(len(pcm) / 16000, 2),
    "load_ms": round(load_ms),
    "chunk_ms": int(chunk_ms),
    "threads": int(threads),
    "language": language,
    "decode_ms_mean": round(sum(calls) / len(calls), 1),
    "decode_ms_max": round(max(calls), 1),
    "rtf": round(sum(calls) / 1000 / (len(pcm) / 16000), 3),
    "tokens": len(lags),
    "token_lag_ms_median": round(lags[len(lags) // 2]) if lags else None,
    "token_lag_ms_p90": round(lags[int(len(lags) * 0.9)]) if lags else None,
    "token_lag_ms_max": round(lags[-1]) if lags else None,
    "finals": len(finals),
    "peak_rss_mb": round(peak_mb),
}))
