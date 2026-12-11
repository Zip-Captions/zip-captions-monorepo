# Zip Broadcast QA Gaps

Found during the first real-captioning QA of Zip Broadcast on macOS (Unit 15, 2026-12-11).
Zip Broadcast had not been tested with a real speech engine before.

## ZB-QA-1: Inputs that open the same microphone are not detected

**Status**: Fixed (BR12.6).

**Observed**: three saved audio inputs, none with a capture device, all opened the Mac's default
microphone. The screen showed three live lines with the same speech.

**Fix**: no two inputs open the same microphone. With several inputs, each needs a microphone
chosen. The refused ones say why on the input settings and broadcast screens. Run on the Mac with
the three saved inputs: one captured, two were refused.

## ZB-QA-2: One shared live line for all inputs

**Status**: Fixed.

**Observed**: with several inputs, the live line switched between words (for example "boom" and
"bloom") until the segment was finalized. Each input's partial result replaced the previous one.
The browser source page behaved the same way.

**Fix**: the on-screen target and the browser source keep one live line per input.

**Measured** (Mac, 90 s clip per language, three inputs on one microphone): replaying one run's
events into a single shared line, 101 of 383 English and 260 of 354 French updates changed words
more than two back, as far as 58 words. Within one input, none did.

## ZB-QA-3: Live segments run long

**Status**: Fixed (BR11.9).

**Observed**: on continuous speech the median segment lasted 9 to 18 s, the longest about 19 s,
and lines reached 53 to 62 words.

**Fix**: segments end at sentence ends, with clause and word breaks as the length limit.

**Measured** (same clips, one input):

| | English | French |
|---|---|---|
| Segments | 13 | 16 |
| Median / longest, seconds | 6.7 / 12.3 | 4.9 / 12.6 |
| Longest line, words | 36 | 34 |
| Segments ending on a sentence mark | 5 | 3 |
| Word errors | 32 of 242 | 47 of 235 |

Earlier runs without the change: 28 to 37 English errors, 37 to 54 French. What ended the other
segments (a pause, a clause break or a length break) was not counted.

**After review fixes** (same clips, one input):

| | English | French |
|---|---|---|
| Segments | 13 | 15 |
| Ended on a sentence mark | 4 | 6 |
| Ended on a clause mark | 1 | 1 |
| No mark, over 140 characters (length break) | 3 | 1 |
| No mark, shorter (probably a pause) | 5 | 7 |
| Longest, seconds | 11.8 | 7.9 |
| Word errors | 31 of 242 | 36 of 235 |

The largest group of breaks outside a sentence end is probably the 1.2 s pause rule. Whether to
lengthen it is undecided.

## Two microphones at once (Mac, 2026-12-11)

**Method**: BlackHole 2ch (a virtual loopback microphone) and the built-in microphone, set as the
two inputs through the settings screen. Clip A is played to BlackHole only, with `ffmpeg -f
audiotoolbox -audio_device_index <BlackHole index>`, so nothing comes out of the speakers. Clip B
plays through the speakers to the built-in microphone. Both start together. Each input is scored
against both references.

**Result** (two English clips of 90 s, one session):

| | Against clip A | Against clip B |
|---|---|---|
| Built-in microphone (heard clip B) | 210 errors of 174 | 13 errors of 256 |
| BlackHole (heard clip A) | 31 errors of 242 | 203 errors of 107 |

Each input captioned only its own clip. The screen showed entries from both. Not covered: a real
USB microphone, and unplugging one microphone while the other keeps going.

## Later feature: noise cancellation

Requested by James Petersen (2026-12-11), to isolate each speaker when speakers are near one
another. Not designed. The recognition model offers no such option as configured here; the
candidates are platform audio processing, which BR6.5 keeps off, or a separate denoising step.
Neither has been checked on macOS.
