# NFR Requirements Clarification Questions: Unit 16, macOS Distribution

**Raised**: 2026-12-13, after the answers to `macos-distribution-nfr-requirements-plan.md` (Q1 to Q9, Q11 and Q12 are A; Q10 is "A but the USB microphone is optional"). Everything else is recorded as answered. Three points need a decision before the artifacts are written.

## What the answers settled

- **Q1 A, Q2 A**: you run every signing, archive and upload step on the build Mac; no AI session touches a certificate, key, profile or credential. Xcode path with automatic signing, `DEVELOPMENT_TEAM = 6RFWZWPM8H` committed, `flutter build macos --build-name 0.1.0 --build-number N`, then Archive, Validate, Distribute.
- **Q3 A, Q4 A**: exact entitlement allow-list (`app-sandbox`, `network.client`, `network.server`, `device.audio-input`, plus the identifiers the profile adds), checked on the source file and on the signed app. If the audit shows a keychain failure, `keychain-access-groups` limited to the app's own group is added with an evidence row. Any other key needs an evidence row and your approval.
- **Q5 A**: no camera string unless Validate asks for it; the category key is added regardless. No camera entitlement.
- **Q6 A**: Unit 11's classifications carry over as ratified; the new items (`obs_websocket`, the browser source, `sherpa_onnx`, `record`, `speech_to_text`, `local_auth_darwin`, the native frameworks) are classified with sources. The export key is `false` only if every item is exempt; otherwise you decide.
- **Q7 A**: a source guard in CI (unsigned) and a signed-app guard you run on the build Mac; both name a key or file and never a value.
- **Q8 A**: the notice makes no network call, the alpha build sends no backend request at launch or while captioning (the audit checks `Supabase.initialize`), and the text comes from the ARB file with no error detail or address.
- **Q9 A**: the deployment target equals the highest minimum of any binary in the signed bundle, re-measured on a fresh Release build (13.0 by the October evidence).
- **Q11 A, Q12 A**: as written.

---

Please put a letter after each `[Answer]:` tag. The recommended option is first.

## Clarification 1 (Q10: the USB microphone is optional)
The definition's Q7 A and Unit 15's "not verified" list both include "a real USB microphone and unplugging an input". Making it optional means the gate can pass without that check. The item then stays unproven. One more point: Unit 15 tested two microphones using a virtual device (BlackHole), which is not the same as unplugging real USB hardware.

A) **(Recommended)** The gate can be declared passed without it. The evidence file records the item as **not verified, with the reason**, and it is carried to the Backlog as an open Unit 15 item (it is not closed by this unit). If a tester does run it, the result is recorded as pass or fail against the Q10 pass rule (the app shows the input gone, and captions from the microphone again within 10 s of plugging it in, without a restart). A virtual device or a software mute does not count as a USB unplug.
B) The gate passes without it, and the item is dropped from the Unit 15 "not verified" list as not required for the alpha.
C) Not optional after all: the gate is not declared until someone has run it.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Clarification 2 (Q10: which caption event the delay is timed against)
Q10 A says the tester reads "the gap from the end of each sentence to its caption" and the threshold is p90 at or below 1.0 s, no sentence more than 2.0 s late. Those two do not fit together. Unit 15's 1.0 s and 2.0 s limits (PERF-01) time an audio chunk reaching the engine to the delivered result. Zip Broadcast also closes a caption sentence only after a pause of 1.2 s (the pause rule, an open Unit 15 item), so a sentence's final text cannot appear sooner than 1.2 s after the speaker stops. Timed that way, every sentence would fail by construction.

A) **(Recommended)** Time the **first word** of each sentence: the gap between the speaker saying it and that word first appearing on screen (live text counts). Same thresholds: p90 at or below 1.0 s and no sentence more than 2.0 s late, at minutes 1 to 5 and 55 to 60, at least ten sentences each. This is closest to what PERF-01 measures. The sentence close (the 1.2 s pause rule) is not timed.
B) Time the sentence's **final text** after the speaker stops, with limits that include the 1.2 s pause. Please give the numbers after [Answer]: (I have no basis to propose them; for a pause of 1.2 s I would expect a p90 above 2 s).
C) Both: A as the gate threshold, and B recorded as numbers only, with no threshold.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Clarification 3 (Q2: build numbers for a new App Store Connect record)
Unit 11's rule (`docs/RELEASING.md`) says the two stores share one increasing build-number sequence, and the last row in the release log is build 3 (iOS, 2026-12-06), so the next number is 4. That rule was about one app on two stores. Zip Broadcast is a separate app record with its own bundle ID (`app.zipcaptions.broadcast`), and Apple identifies a build by the bundle ID, version and build string (P1), so a macOS number cannot collide with a Zip Captions one.

A) **(Recommended)** Zip Broadcast has its **own sequence**, starting at 1, recorded in the same `release-log.md` with the app named in each row. `docs/RELEASING.md` is updated at Documentation Refinement to say "per app", with your per-change approval. Each upload still needs a number higher than the last for that app.
B) Continue the shared sequence: the first Zip Broadcast build is 4.
C) Other (please describe after [Answer]: tag below)

[Answer]: A
