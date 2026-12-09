"""Tabulates the phone harness results (data/results/*.json): WER against
the episode transcript plus the performance metrics. Prints metrics only.

Usage: python3 -I phone_report.py
"""
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from score import DATA, wer, words  # noqa: E402

rows = []
for f in sorted((DATA / "results").glob("*.json")):
    if f.name.startswith("failed-"):
        continue
    d = json.loads(f.read_text())
    if "error" in d:
        rows.append((d["device"]["platform"], d["engine"], d["clip"], "ERROR: " + d["error"][:80]))
        continue
    ref = words((DATA / f"{d['clip']}.ref.txt").read_text())
    e, *_ = wer(ref, words(d["hypothesis"]))
    therm = d.get("thermal_series", [])
    worst = max(therm, key=lambda s: (["0", "nominal"].count(s) == 0, s)) if therm else "?"
    rows.append((
        d["device"]["platform"], d["engine"], d["clip"],
        f"WER {100 * e / len(ref):5.1f}% | rtf {d['rtf']:.2f} | decode mean {d['decode_ms_mean']:.0f} p90 {d['decode_ms_p90']:.0f} max {d['decode_ms_max']:.0f} ms"
        f" | behind max {d['max_late_ms']:.0f} ms | peak {d['rss_mb_peak']} MB | thermal worst {worst} | load {d['load_ms']} ms",
    ))
for r in rows:
    print(f"{r[0]:8s} {r[1]:9s} {r[2]:12s} {r[3]}")
