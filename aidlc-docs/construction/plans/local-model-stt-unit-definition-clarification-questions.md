# Unit 15 Definition: Clarification Questions

**Raised**: 2026-12-06, after James Petersen completed `local-model-stt-unit-definition-questions.md`.
**Answers so far**: Q1 A, Q2 (revised) A, Q3 A, Q4 A on every platform, Q5 A, Q6 B with extensible options, Q7 A, Q8 A, Q9 A plus an optional pause-after-silence, Q10 A, Q11 A, Q12 A.

The answers are consistent overall. Four points need a decision before the unit definition is final. Put a letter after each `[Answer]:` tag; the recommended option comes first.

---

## Ambiguity 1: which apps Q4 covers on the desktop
Q4 says "A for all environments … android, mac, windows and linux as well". The recorded product decision (2026-10-31) is that **Zip Captions ships on iOS and Android only**. Its macOS, Windows and Linux builds exist for CI, not as products. **Zip Broadcast ships on desktop**, with macOS as its alpha target.

### Clarification Question 1
On the desktop, which app gets the Q4 first-run flow (download onboarding, with a fallback while the model downloads)?

A) **(Recommended)** Zip Broadcast on macOS, Windows and Linux. Zip Captions' desktop builds share the same `zip_core` flow because it is common code, but they stay non-product. The 2026-10-31 platform decision is unchanged.
B) Both apps on every desktop platform. **Zip Captions becomes a desktop product too**, which changes the 2026-10-31 platform decision and adds desktop distribution for Zip Captions to the roadmap.
C) Other (please describe after [Answer]: tag below)

[Answer]:  A

## Ambiguity 2: there is no device recogniser to fall back to on some desktops
Q4 A says captioning uses the **device recogniser** while the model downloads, and Q5 A keeps that fallback fail-closed on-device (Unit 10 Amendment 02). Our existing device engine, `speech_to_text`, supports **macOS and Windows but not Linux**:
- macOS's recogniser can be asked to stay on-device.
- The Windows implementation (`speech_to_text_windows` 1.0.1) has never been checked for on-device behaviour here.
- Zip Broadcast also captions **several inputs at once** (Q7), which the platform recognisers are not built for.

### Clarification Question 2
What does the desktop do before the local model is installed?

A) **(Recommended)** Download onboarding on every desktop platform, with **no device-recogniser fallback on the desktop**. Captioning or going live with captions waits until the model is installed, with the download's progress shown. The device fallback stays mobile only, where it is proven. If Q2's bake-off picks a bundled model (Whistle), this wait disappears: the bundled model is there from the first launch.
B) A device fallback on macOS only (Apple's on-device recogniser, one input at a time, fail-closed); Windows and Linux wait for the download.
C) A device fallback on macOS and Windows, with Windows verified as on-device first; Linux waits.
D) Other (please describe after [Answer]: tag below)

[Answer]: A

## Ambiguity 3: Q6's "multiple options"
Q6 B adds a Settings picker (Automatic, Local model, Device recogniser). It also says "ensure the design allows us to spec multiple options that the user can choose from". The Q2 bake-off measures two local models.

### Clarification Question 3
Does this unit **ship** more than one local model for the user to pick, or only **design for** it?

A) **(Recommended)** Design for several; ship one. The picker and the catalog treat local models as a list (each with an engine id, languages, size and licence), so adding a model is a catalog row and an engine registration, not a redesign. This unit ships the bake-off winner. The runner-up becomes a follow-up item, and Nemotron and Whistle can coexist later.
B) Ship both bake-off candidates as user choices in this unit (both engines, both integrations: the sherpa plugin and the new Cactus FFI plugin). This roughly doubles the engine work and the device verification.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Ambiguity 4: the pause-after-silence option (Q9)
Q9: broadcasts never stop on silence by default, but "include an option that users can enable for an automatic pause-after-silence and a configurable time input with a default of 5". Two points are open:
- **Resuming.** A pause stops the recogniser, so it cannot hear speech start again.
- **Scope.** Zip Captions today has a **fixed** 5-minute stop (Amendment 05). Amendment 05 itself says the 5 minutes should "become a user setting in a future release".

### Clarification Question 4a
How does a broadcast come back from an automatic pause?

A) **(Recommended)** The broadcaster resumes it by hand from the dashboard, as with a manual pause. Viewers see the existing "captions paused" state (FR-7.4) and the broadcast stays live. The dashboard shows that the pause was automatic and how long the silence was.
B) It resumes automatically: during the "pause" the app keeps listening for voice activity (a voice-activity detector only, no recognition, nothing captioned) and resumes when speech returns.
C) Other (please describe after [Answer]: tag below)

[Answer]: A

### Clarification Question 4b
Does Zip Captions get the same configurable setting?

A) **(Recommended)** Yes, in this unit. Zip Captions' existing stop-after-silence (`speechInactivityTimeoutProvider`) gets a Settings control: on by default (today's behaviour), with a minutes field defaulting to 5. Zip Broadcast's new pause-after-silence uses the same control, off by default. The setting lives in one `zip_core` model, and each app gets its own default and its own action (stop or pause).
B) No. Zip Captions keeps its fixed 5-minute stop. Only Zip Broadcast gets the new configurable option.
C) Other (please describe after [Answer]: tag below)

[Answer]:  A
