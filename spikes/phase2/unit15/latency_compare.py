"""Neutral latency comparison between the two engines (spike only).

For each reference word that BOTH engines recognised correctly (word-level
alignment against the episode transcript), compares when each engine made
it visible: Whistle's committed word (calls.jsonl: chunk end + call time)
and Nemotron's token emission (nemotron.emissions.jsonl: chunk end + decode
time). No engine's own timestamps are used, so neither is favoured.
Prints metrics only.

Usage: python3 -I latency_compare.py <clip-id> ...
"""
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from score import DATA, words  # noqa: E402


def align(ref, hyp):
    """Returns {ref_index: hyp_index} for exact matches on a minimum-edit path."""
    n, m = len(ref), len(hyp)
    prev = list(range(m + 1))
    back = []
    for i in range(1, n + 1):
        cur = [i] + [0] * m
        row = bytearray(m + 1)
        row[0] = 2
        for j in range(1, m + 1):
            if ref[i - 1] == hyp[j - 1]:
                cur[j], row[j] = prev[j - 1], 0
            else:
                s, ins, d = prev[j - 1] + 1, cur[j - 1] + 1, prev[j] + 1
                cur[j], row[j] = min((s, 0), (d, 2), (ins, 1))
        back.append(row)
        prev = cur
    out, i, j = {}, n, m
    while i > 0 and j > 0:
        op = back[i - 1][j]
        if op == 0:
            if ref[i - 1] == hyp[j - 1]:
                out[i - 1] = j - 1
            i, j = i - 1, j - 1
        elif op == 2:
            i -= 1
        else:
            j -= 1
    return out


def whistle_words(clip):
    seq, times = [], []
    for line in (DATA / f"{clip}.wav.calls.jsonl").open():
        c = json.loads(line)
        t = c["audio_ms"] / 1000 + c["call_ms"] / 1000
        for w in words(c["out"].get("text", "")):
            seq.append(w)
            times.append(t)
    return seq, times


def nemotron_words(clip):
    """Words as first made visible: a word appears with its first piece."""
    raw_words, raw_times = [], []
    for line in (DATA / f"{clip}.wav.nemotron.emissions.jsonl").open():
        e = json.loads(line)
        tok = e["tok"]
        if tok.startswith((" ", "▁")) or not raw_words:
            raw_words.append(tok.replace("▁", " ").strip())
            raw_times.append(e["t"])
        else:
            raw_words[-1] += tok
    seq, times = [], []
    for w, t in zip(raw_words, raw_times):
        for part in words(w):
            seq.append(part)
            times.append(t)
    return seq, times


for clip in sys.argv[1:]:
    ref = words((DATA / f"{clip}.ref.txt").read_text())
    wseq, wt = whistle_words(clip)
    nseq, nt = nemotron_words(clip)
    wa, na = align(ref, wseq), align(ref, nseq)
    both = sorted(set(wa) & set(na))
    diffs = sorted(wt[wa[i]] - nt[na[i]] for i in both)  # >0: Whistle later
    if not diffs:
        print(f"{clip}: no common words")
        continue
    q = lambda p: diffs[min(len(diffs) - 1, int(len(diffs) * p))]
    later = sum(d > 0 for d in diffs) / len(diffs)
    print(f"{clip:24s} words both correct {len(both)}; Whistle commit minus Nemotron emission: "
          f"median {q(.5) * 1000:+.0f} ms, p10 {q(.1) * 1000:+.0f}, p90 {q(.9) * 1000:+.0f}; Whistle later for {later:.0%}")
