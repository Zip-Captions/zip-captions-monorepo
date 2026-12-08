"""Scores Unit 15 spike runs: word error rate and Whistle commit lag.

Reads data/<clip>.ref.txt and each engine's hypothesis, and prints metrics
only, never words (SECURITY-03 discipline).

  Whistle:  data/<clip>.wav.calls.jsonl (one line per streaming call;
            each "out.text" is the newly committed text) plus
            data/<clip>.wav.stream.txt (the stop call's output).
  Nemotron: data/<clip>.wav.nemotron.txt (endpoint finals, joined).

Normalisation (same for both engines): lower case, typographic apostrophes
to ', punctuation removed except apostrophes and hyphens inside words.
Numbers are not normalised, so "6,000" against "six thousand" counts as
errors for any engine that writes one form; both engines face the same
references.

Usage: python3 -I score.py <clip-id> ...
"""
import json
import pathlib
import re
import sys

DATA = pathlib.Path(__file__).resolve().parent / "data"


def words(text):
    text = text.lower().replace("’", "'").replace("‘", "'")
    text = re.sub(r"[^\w'\- ]+", " ", text)
    text = re.sub(r"(?<!\w)['\-]|['\-](?!\w)", " ", text)
    return text.split()


def wer(ref, hyp):
    """Word-level Levenshtein distance; returns (errors, sub, ins, del)."""
    prev = list(range(len(hyp) + 1))
    prev_ops = [(0, j, 0) for j in range(len(hyp) + 1)]  # (sub, ins, del)
    for i, r in enumerate(ref, 1):
        cur = [i] + [0] * len(hyp)
        cur_ops = [(0, 0, i)] + [None] * len(hyp)
        for j, h in enumerate(hyp, 1):
            if r == h:
                cur[j], cur_ops[j] = prev[j - 1], prev_ops[j - 1]
                continue
            s, ins, d = prev[j - 1] + 1, cur[j - 1] + 1, prev[j] + 1
            best = min(s, ins, d)
            cur[j] = best
            if best == s:
                o = prev_ops[j - 1]; cur_ops[j] = (o[0] + 1, o[1], o[2])
            elif best == ins:
                o = cur_ops[j - 1]; cur_ops[j] = (o[0], o[1] + 1, o[2])
            else:
                o = prev_ops[j]; cur_ops[j] = (o[0], o[1], o[2] + 1)
        prev, prev_ops = cur, cur_ops
    return prev[-1], *prev_ops[-1]


def whistle_hyp(clip):
    calls = [json.loads(l) for l in (DATA / f"{clip}.wav.calls.jsonl").open()]
    text = " ".join(c["out"].get("text", "") for c in calls)
    stop = DATA / f"{clip}.wav.stream.txt"
    if stop.exists():
        text += " " + json.loads(stop.read_text()).get("text", "")
    lags = sorted(c["audio_ms"] - w["end"] * 1000 for c in calls for w in c["out"].get("words", []))
    return text, lags


def report(clip, engine, ref, hyp, extra=""):
    e, s, i, d = wer(ref, hyp)
    print(f"{clip:24s} {engine:9s} WER {100 * e / len(ref):5.1f}%  (sub {s}, ins {i}, del {d}; ref {len(ref)} words, hyp {len(hyp)}){extra}")


for clip in sys.argv[1:]:
    ref = words((DATA / f"{clip}.ref.txt").read_text())
    if (DATA / f"{clip}.wav.calls.jsonl").exists():
        text, lags = whistle_hyp(clip)
        lag = f"; commit lag median {lags[len(lags) // 2]:.0f} ms, p90 {lags[int(len(lags) * .9)]:.0f} ms" if lags else ""
        report(clip, "whistle", ref, words(text), lag)
    nemo = DATA / f"{clip}.wav.nemotron.txt"
    if nemo.exists():
        report(clip, "nemotron", ref, words(nemo.read_text()))
