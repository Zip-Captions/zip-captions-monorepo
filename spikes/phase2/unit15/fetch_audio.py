"""Fetches the Unit 15 spike test audio and reference transcripts (S0).

For each clip in manifest.json: downloads the MP3, records or checks its
SHA-256, converts it to 16 kHz mono PCM16 WAV with macOS afconvert, and
extracts the episode transcript from its Statistics Canada page into a plain
reference text with speaker labels removed. Everything lands in data/, which
is git-ignored. Prints only ids, sizes and hashes, never transcript text.

Usage: python3 -I fetch_audio.py [clip-id ...]
"""
import hashlib
import html
import json
import pathlib
import re
import subprocess
import sys
import urllib.request

HERE = pathlib.Path(__file__).resolve().parent
DATA = HERE / "data"
MANIFEST = HERE / "manifest.json"
UA = {"User-Agent": "Mozilla/5.0 (spike test-audio fetch)"}


def get(url):
    with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=120) as r:
        return r.read()


def transcript_text(page):
    text = page.decode("utf-8", errors="replace")
    text = html.unescape(re.sub(r"\s+", " ", re.sub(r"<[^>]+>", " ", text)))
    # The transcript follows the second "Transcript"/"Transcription" heading
    # and runs to the page footer.
    starts = [m.end() for m in re.finditer(r"\bTranscri(?:pt|ption)\b", text)]
    if len(starts) < 2:
        raise SystemExit("transcript heading not found")
    body = text[starts[1]:]
    end = re.search(r"\b(Download Eh Sayers|Téléchargement|Date modified|Date de modification|Report a problem|Signaler un problème)\b", body)
    body = body[: end.start()] if end else body
    # Drop speaker labels ("Max:", "Annik :"), sometimes glued to the heading
    # before them ("SmokeAnnik :"). A capitalised word is a label when it is
    # followed by a colon at least twice and in at least half its uses.
    # French typography puts a (narrow) no-break space before the colon.
    gap = "[   ]?"
    labelled = {}
    for name in re.findall(rf"([A-ZÀ-Ý][a-zà-ÿ]+){gap}:", body):
        labelled[name] = labelled.get(name, 0) + 1
    for name, n in labelled.items():
        if n >= 2 and n >= 0.5 * len(re.findall(rf"{name}(?![a-zà-ÿ])", body)):
            body = re.sub(rf"{name}{gap}:", " ", body)
    # Drop bracketed production notes ("[Music]", "(Musique)").
    body = re.sub(r"[\[(][^\])]{0,40}[\])]", " ", body)
    return re.sub(r"\s+", " ", body).strip()


def main():
    manifest = json.loads(MANIFEST.read_text())
    wanted = set(sys.argv[1:])
    DATA.mkdir(exist_ok=True)
    changed = False
    for clip in manifest["clips"]:
        if wanted and clip["id"] not in wanted:
            continue
        mp3 = DATA / f"{clip['id']}.mp3"
        if not mp3.exists():
            mp3.write_bytes(get(clip["audio"]))
        digest = hashlib.sha256(mp3.read_bytes()).hexdigest()
        if clip["sha256"] is None:
            clip["sha256"] = digest
            changed = True
        elif clip["sha256"] != digest:
            raise SystemExit(f"{clip['id']}: SHA-256 mismatch, expected {clip['sha256']}")
        wav = DATA / f"{clip['id']}.wav"
        if not wav.exists():
            subprocess.run(["afconvert", "-f", "WAVE", "-d", "LEI16@16000", "-c", "1", str(mp3), str(wav)], check=True)
        ref = DATA / f"{clip['id']}.ref.txt"
        ref.write_text(transcript_text(get(clip["transcript"])))
        print(f"{clip['id']}: mp3 {mp3.stat().st_size // 1024} KiB sha256 {digest[:16]}…, wav {wav.stat().st_size // 1024} KiB, reference {len(ref.read_text().split())} words")
    if changed:
        MANIFEST.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()
