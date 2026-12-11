# Business Rules: Unit 15, Local-Model Speech Engine

**Stage**: Functional Design. Source tags: `AC24.n` (S-24 criteria), `Qn` (answers in `construction/plans/local-model-stt-functional-design-plan.md`), `Fn` (findings in that plan), `C2`/`C3` (unit definition clarifications), `D` (derived by this design; listed for your review in `functional-spec.md` section 10).

```yaml
# Source of truth for the Unit 15 business rules.
rules:

  # ---- Group 1: engine selection --------------------------------------
  - id: BR1.1
    category: policy
    applies: EngineChoice
    rule: "IF the stored engine setting is absent, unreadable or not one of automatic, local(modelId), device THEN it is read as automatic. device is valid only where the platform has a device recogniser."
    violation: "Treated as automatic; nothing shown."
    source: [AC24.4, F8]
  - id: BR1.2
    category: policy
    applies: Engine picker
    rule: "The picker lists Automatic (the default), every catalog model that passes this device's hard limits (installed or not, each with its state), and Device recogniser on phones only. A model that fails a hard limit is never listed or offered."
    violation: "n/a (display rule)"
    source: [AC24.4, AC24.11]
  - id: BR1.3
    category: policy
    applies: Automatic on a phone
    rule: "IF a candidate model is installed and ready THEN use the best ranked one. ELSE use the device recogniser, labelled as the fallback, with the reason, and offer the download. The device recogniser stays fail-closed on the device (Unit 10 Amendment 02)."
    violation: "n/a"
    source: [AC24.1, AC24.2]
  - id: BR1.4
    category: policy
    applies: Automatic on the desktop (Zip Broadcast)
    rule: "IF a candidate model is installed and ready THEN use the best ranked one. ELSE captioning waits for the download (outcome needsDownload). No platform recogniser is ever used on the desktop."
    violation: "n/a"
    source: [AC24.3, C2]
  - id: BR1.5
    category: constraint
    applies: Explicit local or device choice
    rule: "IF the chosen engine cannot be used for this start (model deleted or corrupt, hardware below its limits, language not covered, failed to start) THEN captioning does not start. A message gives the reason and offers the actions that apply (download again, check model, change language, Use Automatic for this session). The stored choice is kept. No other engine is substituted."
    violation: "Start refused with the message; never a blank caption screen."
    source: [Q1, AC24.6]
  - id: BR1.6
    category: policy
    applies: Automatic, local engine fails to start
    rule: "IF the local engine fails to initialise on a phone THEN use the device recogniser for this session only, labelled with reason localFailedUsingDevice. The next start tries the local model again. A model is marked corrupt only when its files fail verification (BR5.3). On the desktop THEN the start fails with actions retry and check model."
    violation: "n/a"
    source: [AC24.6, Q2]
  - id: BR1.7
    category: policy
    applies: Session display and mid-session failure
    rule: "The engine in use (model display name, or Device recogniser with the word fallback) is always shown during a session and on the Zip Broadcast dashboard. Engines are never switched silently. A mid-session local-engine failure stops the Zip Captions session with a notice, and puts the affected Zip Broadcast input in error (BR12.2)."
    violation: "n/a"
    source: [AC24.4, definition scope 5]
  - id: BR1.8
    category: policy
    applies: Start
    rule: "The engine is resolved once per start. A model that finishes downloading during a session takes effect at the next start; the session shows the notice modelReadyNextStart."
    violation: "n/a"
    source: [Q3]
  - id: BR1.9
    category: constraint
    applies: Every start
    rule: "A start ends in exactly one of: captions running on a local model, captions running on a labelled device fallback, waiting for a download (desktop), or a visible failure with a way forward. Never a blank caption screen."
    violation: "Treated as a defect."
    source: [AC24.6]
  - id: BR1.10
    category: policy
    applies: Session language
    rule: "IF no candidate model covers the session language THEN on a phone use the device recogniser labelled (languageNotCoveredUsingDevice); on the desktop show noModelCoversLanguage. This is not the hardware banner."
    violation: "n/a"
    source: [AC24.10, Q6]
  - id: BR1.11
    category: constraint
    applies: Debug and test engines
    rule: "The debug fake engine and its registration rules (Unit 10 BR-U10-01 to 07a) are unchanged, so Unit 14's deterministic suites keep working."
    violation: "n/a"
    source: [D]

  # ---- Group 2: catalog ------------------------------------------------
  - id: BR2.1
    category: constraint
    applies: Catalog loading
    rule: "The catalog is one versioned JSON file bundled with the app. The app makes no catalog request at run time. IF the file fails validation THEN no local model is offered, the failure is logged as a kind only, and phones use the device recogniser."
    violation: "Fail closed (SECURITY-15)."
    source: [Q4, AC24.12]
  - id: BR2.2
    category: validation
    applies: ModelEntry
    rule: "Every entry has the fields in entities.md. licenceUrl and downloadUrl must be https. licenceName and licenceUrl are shown to the user; no licence text is stored in the catalog."
    violation: "The entry is dropped from the list and the drop is logged as a kind."
    source: [Q5, AC24.12]
  - id: BR2.3
    category: constraint
    applies: Hashes
    rule: "archiveSha256 is required when upstream publishes a digest (Nemotron does) and optional otherwise. Per-file hashes are recorded at install in every case (BR4.7)."
    violation: "A published digest missing from the entry is a catalog validation failure."
    source: [AC24.7, owner decision 2026-12-08]
  - id: BR2.4
    category: constraint
    applies: Hard limits
    rule: "A model passes when platform, architecture, minimum OS and minimum physical memory all pass. A limit on a device value that cannot be read is treated as met and noted. The Nemotron entry carries a 3.5 GB minimum; the iPhone 11 Pro result is a test case, not a promise."
    violation: "A failing model is excluded everywhere (BR1.2)."
    source: [AC24.10, Q7]
  - id: BR2.5
    category: constraint
    applies: Languages
    rule: "An entry lists every language the model supports. Measured languages show their labels; the others show not yet tested. en-CA maps to en-US."
    violation: "n/a"
    source: [Q6, spike locale finding]
  - id: BR2.6
    category: constraint
    applies: Measurements
    rule: "Measurements are per language and per device class (platform plus architecture). A language or device class with no measurement is shown as not yet tested and ranks after measured ones."
    violation: "n/a"
    source: [AC24.12, Q6]
  - id: BR2.7
    category: calculation
    applies: Labels
    rule: "Labels are derived, never stored, then localised. Provisional tiers (confirmed at NFR Requirements): accuracy from word error rate for the session language: up to 15 percent High, up to 25 Good, up to 35 Fair, above Lower. Caption delay from the p90: under 500 ms about half a second, under 1000 ms under a second, under 2000 ms a second or two, otherwise can lag by several seconds. Size from downloadSizeBytes. Memory from peakMemoryBytes, rounded to the nearest 0.5 GB. The mapping is monotonic: a better measurement never gives a lower tier."
    violation: "n/a"
    source: [AC24.12, Q5]
  - id: BR2.8
    category: constraint
    applies: Catalog versioning
    rule: "The app reads only schema versions it knows. The file is the single source for the app and the later model-finder page."
    violation: "Unknown version fails validation (BR2.1)."
    source: [definition 2026-12-08 addition]

  # ---- Group 3: Automatic ranking --------------------------------------
  - id: BR3.1
    category: calculation
    applies: Automatic
    rule: "Candidates are the catalog models that pass the hard limits for this device and cover the session language."
    violation: "n/a"
    source: [AC24.10]
  - id: BR3.2
    category: calculation
    applies: Automatic
    rule: "Candidates are ordered by: installed before not installed; lower word error rate for the session language and device class (unmeasured last); lower caption delay p90; lower peak memory; smaller download; modelId ascending. The first is chosen."
    violation: "n/a"
    source: [AC24.10, Q7]
  - id: BR3.3
    category: policy
    applies: Automatic
    rule: "Automatic always shows one line giving the reason, chosen from ReasonKind with the language and model name filled in, for example Fits this phone and covers French."
    violation: "n/a"
    source: [AC24.10]
  - id: BR3.4
    category: constraint
    applies: Automatic
    rule: "The result depends only on the catalog, the device profile, the installed state and the session language, never on the order of catalog entries."
    violation: "Treated as a defect."
    source: [D]

  # ---- Group 4: download, verification and storage ---------------------
  - id: BR4.1
    category: policy
    applies: Offering the download
    rule: "A first-run step shows the size with Not now, once. The offer returns at Start captioning while no model is installed; on a phone, Not now starts the device recogniser and the offer is not repeated until the next app launch. Settings always has it. The same applies in Zip Broadcast, where Not now leaves captioning waiting (BR1.4)."
    violation: "n/a"
    source: [Q8, AC24.2, AC24.3]
  - id: BR4.2
    category: policy
    applies: Download confirmation
    rule: "The confirmation (required above the existing 100 MB threshold) shows the size, the licence name with its link, Wi-Fi recommended, and a visually obvious warning that the app cannot tell whether the device is on Wi-Fi or mobile data."
    violation: "The download does not start."
    source: [Q9, Q5, AC24.2]
  - id: BR4.3
    category: policy
    applies: Download behaviour
    rule: "The download runs in the foreground and resumes after interruption (range requests). The screen stays awake while the download view is visible. The user may leave the view while the app is open. Cancel keeps the partial file for resume; Remove download deletes it."
    violation: "n/a"
    source: [Q9]
  - id: BR4.4
    category: constraint
    applies: Network use
    rule: "Only https is used, including every redirect. A non-https address is refused."
    violation: "Refused; logged as a kind."
    source: [SECURITY-13, existing SEC-U2.2]
  - id: BR4.5
    category: validation
    applies: Archive integrity
    rule: "IF the entry has archiveSha256 THEN the downloaded archive is hashed in a stream and compared before any extraction. A mismatch deletes the archive, leaves the model absent and offers a fresh download."
    violation: "Model not installed; failure integrity."
    source: [AC24.7, Q10]
  - id: BR4.6
    category: constraint
    applies: Extraction
    rule: "Extraction reads and writes one entry at a time with bounded memory. It rejects absolute paths, parent-directory segments, links and device entries, and stops when the extracted size would exceed 1.1 times unpackedSizeBytes. It works in a temporary directory and renames to the final directory only when complete. The archive is deleted afterwards."
    violation: "The whole install fails (unsafeArchive); nothing is left installed."
    source: [F1, SECURITY-11, SECURITY-13]
  - id: BR4.7
    category: constraint
    applies: Install manifest
    rule: "After extraction the app writes a manifest listing each file's relative path, size and SHA-256, and writes it last. A model is installed only when its manifest exists."
    violation: "Without a manifest the model counts as absent."
    source: [Q10]
  - id: BR4.8
    category: constraint
    applies: Storage
    rule: "Models live in app-private storage, one directory per model, excluded from device backups. Stale partial and temporary files left by an earlier run are removed at launch."
    violation: "n/a"
    source: [D]
  - id: BR4.9
    category: validation
    applies: Free space
    rule: "IF a write fails for lack of space THEN the install fails with notEnoughStorage and a message with the space needed. A check before the download is decided at NFR Requirements (F9)."
    violation: "Install fails; partial data removed."
    source: [F9]
  - id: BR4.10
    category: constraint
    applies: Delete and replace
    rule: "A model cannot be removed while a session uses it. A partial download from an older modelVersion is discarded. Removing the last installed model leaves Automatic working through BR1.3 and BR1.4."
    violation: "Remove refused with a message."
    source: [D]
  - id: BR4.11
    category: policy
    applies: Zip Broadcast first start
    rule: "IF the user starts captioning or goes live with captions and no model is installed THEN the download is offered, its progress is shown, and the pending start proceeds by itself when the model becomes ready, unless the user cancelled it. The broadcast itself is not blocked from going live."
    violation: "n/a"
    source: [AC24.3]

  # ---- Group 5: readiness -----------------------------------------------
  - id: BR5.1
    category: validation
    applies: Every start
    rule: "Readiness runs in this order: manifest present, every listed file present with the recorded size, then the model loads when the engine initialises. Hashes are not computed at this point."
    violation: "missing or corrupt, see BR5.2."
    source: [Q10, AC24.7]
  - id: BR5.2
    category: validation
    applies: Size or presence mismatch
    rule: "IF a file is missing or its size differs THEN the model is corrupt, is not loaded, and a fresh download is offered."
    violation: "Start refused or fallback per BR1.5 and BR1.6."
    source: [AC24.7]
  - id: BR5.3
    category: validation
    applies: Load failure
    rule: "IF the model fails to load THEN the app hashes every file against the manifest. Any mismatch marks the model corrupt (BR5.2). Matching hashes mean an initialisation failure such as low memory, handled by BR1.6. A same-size change made by someone with access to the app's private storage is not detected at start; this is accepted under Q10."
    violation: "n/a"
    source: [Q10, AC24.7]
  - id: BR5.4
    category: policy
    applies: Check model action
    rule: "Settings has a Check model action that hashes every file against the manifest, shows progress, can be cancelled, and reports ok or corrupt. Hashing runs off the user-interface thread."
    violation: "n/a"
    source: [Q10]
  - id: BR5.5
    category: constraint
    applies: Readiness output
    rule: "Readiness reports states only (ReadinessResult). File names, sizes and hashes are not written to logs."
    violation: "n/a"
    source: [SECURITY-03]

  # ---- Group 6: PCM capture ---------------------------------------------
  - id: BR6.1
    category: constraint
    applies: Capture service
    rule: "Capture delivers 16-bit PCM, 16 kHz, mono, in the chunks the platform produces. The app plays no audio. Audio is never written to disk or sent anywhere."
    violation: "n/a"
    source: [AC24.1, definition scope 1]
  - id: BR6.2
    category: calculation
    applies: PCM to float conversion
    rule: "IF a chunk is a view into a larger buffer or has an odd number of bytes THEN conversion respects the view's offset and length, and a trailing odd byte is carried to the next chunk. Output samples equal the 16-bit value divided by 32768."
    violation: "n/a (defect if wrong)"
    source: [F4]
  - id: BR6.3
    category: policy
    applies: Inputs
    rule: "One capture per input. Phones use the system default input. On the desktop the user may pick the input (existing preferred-input setting). Stopping or pausing closes the capture and releases the microphone."
    violation: "n/a"
    source: [definition scope 1]
  - id: BR6.4
    category: policy
    applies: Microphone taken on a phone
    rule: "IF the system takes the microphone (call, another app, audio route lost) THEN the session pauses with the notice audioInterrupted and the user resumes by hand. A permission revoked mid-session is a lasting engine error (BR1.7)."
    violation: "n/a"
    source: [Q11]
  - id: BR6.5
    category: policy
    applies: Capture processing
    rule: "Platform echo cancellation, noise suppression and automatic gain are left off by default. NFR Requirements confirms this on the real devices."
    violation: "n/a"
    source: [D]

  # ---- Group 7: per-stream language -------------------------------------
  - id: BR7.1
    category: calculation
    applies: Locale resolution
    rule: "Normalise the session locale (ignore case, treat _ and - alike). IF it equals a LocaleMapping.appLocaleId THEN use that modelTag. ELSE IF the language part has a LanguageCoverage THEN use its defaultModelTag. ELSE the language is not covered (BR1.10). The result is always one of the model's own tags, and normalising twice gives the same result."
    violation: "Not covered."
    source: [AC24.10, decision en-CA to en-US]
  - id: BR7.2
    category: constraint
    applies: Language per stream
    rule: "The resolved tag is set on every new stream through the stream's language option before any audio, including the lead-in. The language is fixed for the session; changing it needs a new session."
    violation: "n/a"
    source: [spike S2, Q13]
  - id: BR7.3
    category: policy
    applies: Zip Broadcast
    rule: "One session language applies to every input. Per-input language is a later feature."
    violation: "n/a"
    source: [Q13]

  # ---- Group 8: silence --------------------------------------------------
  - id: BR8.1
    category: constraint
    applies: SilencePolicy
    rule: "One shared setting: enabled, and whole minutes from 1 to 60, default 5. A stored value outside the range is clamped. The action (stop or pause) is fixed by the app."
    violation: "Clamped."
    source: [Q14, C4b]
  - id: BR8.2
    category: policy
    applies: Zip Captions
    rule: "Enabled by default; after the set minutes without activity the session stops exactly as Amendment 05 does (BR-U10-51, BR-U10-52 unchanged except that the value comes from the setting; when disabled the timer is never armed)."
    violation: "n/a"
    source: [AC24.5, C4b]
  - id: BR8.3
    category: policy
    applies: Zip Broadcast
    rule: "Disabled by default. When enabled, after the set minutes without activity the recording pauses, the broadcast stays live, viewers see the existing captions-paused state (FR-7.4), the dashboard says the pause was automatic, and the broadcaster resumes by hand. There is no automatic resume."
    violation: "n/a"
    source: [AC24.5, C4a]
  - id: BR8.4
    category: constraint
    applies: Activity
    rule: "Activity is any result delivered by the engine. The local engine delivers a result only when the text changes (BR11.1), so repeated identical text is not activity. A paused session does not count. In Zip Broadcast any input's activity restarts the one shared timer."
    violation: "n/a"
    source: [F2, AC24.5]
  - id: BR8.5
    category: policy
    applies: Changing the setting
    rule: "A change applies at once to a running session: the timer restarts from now with the new minutes; disabling cancels it; enabling starts it when recording."
    violation: "n/a"
    source: [Q14]

  # ---- Group 9: notices ---------------------------------------------------
  - id: BR9.1
    category: policy
    applies: Banner noEngineAvailable
    rule: "IF the platform has no device recogniser and no catalog model passes the hard limits THEN a banner says no speech engine is available on this computer, and no model is offered. Phones never show this banner; Automatic's reason line explains the device fallback."
    violation: "n/a"
    source: [AC24.11, Q15]
  - id: BR9.2
    category: policy
    applies: Banner untestedHardware
    rule: "IF the platform has no device recogniser and the model that applies has no measurement for this device class THEN a banner says it has not been tested on this kind of computer. It is dismissible until the next launch. It has no accept or decline button in this unit."
    violation: "n/a"
    source: [Q15, D]
  - id: BR9.3
    category: policy
    applies: Intel Macs
    rule: "An Intel Mac passes the Nemotron hard limits and is offered the model. It shows BR9.2, not BR9.1."
    violation: "n/a"
    source: [Q15, spike S6]
  - id: BR9.4
    category: policy
    applies: Future reporting
    rule: "The anonymous performance report with an accept or decline call to action, remembered once answered, is recorded in the Backlog beside S-30. It is not built here, and nothing in this unit sends performance data."
    violation: "n/a"
    source: [Q15]

  # ---- Group 10: first word ------------------------------------------------
  - id: BR10.1
    category: policy
    applies: New stream
    rule: "Each new stream is fed a short silent lead-in, default 0.5 seconds, before the first real chunk. The lead-in is fed immediately and adds no waiting time. Its length is a named parameter."
    violation: "n/a"
    source: [Q16]
  - id: BR10.2
    category: constraint
    applies: Evidence
    rule: "On real English speech, 0 of 37 fresh streams lost the first word against a 1.0 s lead-in. In French, 2 of 39 did and the comparison was too noisy to settle. Build and Test measures French on the Pixel 6 and iPhone 11 Pro and sets the final value."
    violation: "n/a"
    source: [Q16]

  # ---- Group 11: engine behaviour ------------------------------------------
  - id: BR11.1
    category: constraint
    applies: Result emission
    rule: "The decode loop runs while a decode step is ready, then reads the current text. It delivers an interim result only when the trimmed text is non-empty and differs from the last text delivered for this segment. It never repeats a result."
    violation: "n/a (defect if repeated)"
    source: [F2]
  - id: BR11.2
    category: constraint
    applies: Endpoints
    rule: "IF the recogniser reports an endpoint THEN deliver the segment text as a final result and reset the stream for the next segment."
    violation: "n/a"
    source: [F3, AC24.1]
  - id: BR11.3
    category: constraint
    applies: Stop and pause
    rule: "Stop and pause feed a short silent tail so the last words decode, deliver the pending text as a final result, then release the stream. Resume opens a new stream (BR7.2 and BR10.1 apply). All of this stays inside the existing 5 second Stop bound (BR-U10-58)."
    violation: "n/a"
    source: [F3]
  - id: BR11.4
    category: constraint
    applies: SttResult
    rule: "Results use SttResult as it is. The local engine has no per-result confidence, so it sets 1.0 as the existing engine does. sourceId is the engine id; Zip Broadcast retags it with the input id as today."
    violation: "n/a"
    source: [definition scope 2]
  - id: BR11.5
    category: constraint
    applies: Recogniser sharing
    rule: "A model loads once, on first use, and is shared by every stream. It is released when the last stream's engine is disposed. Loading takes about 1.7 to 2.8 seconds on the phones, so the start shows a preparing state."
    violation: "n/a"
    source: [AC24.8, spike S1]
  - id: BR11.6
    category: constraint
    applies: Error reporting
    rule: "The local engine implements the existing sibling capability SttErrorSource and reports native failures and revoked permission through its existing kinds. No new error kind is added. Both apps listen, so a mid-session failure is seen (BR1.7)."
    violation: "n/a"
    source: [F7]
  - id: BR11.7
    category: constraint
    applies: Logging
    rule: "No recognised text appears in logs, telemetry, crash reports or test output. Errors from the native layer are logged as a type or kind only. Real-recognition tests assert counts and states, never words."
    violation: "Treated as a security defect."
    source: [AC24.9, SECURITY-03]
  - id: BR11.8
    category: constraint
    applies: Offline operation
    rule: "Recognition makes no network request and works in airplane mode. The only network uses are the model download and the licence link."
    violation: "n/a"
    source: [AC24.1]

  - id: BR11.9
    category: policy
    applies: Segment length (added 2026-12-11 at James Petersen's direction)
    rule: "A live segment ends at a natural point and its length is limited. A finished sentence is delivered as final once the next one has started. Without a sentence end, a segment past 140 characters breaks after a clause, and one past 200 characters breaks before its last word. The recogniser is not reset by these breaks. Its own forced utterance end is 60 seconds."
    violation: "n/a"
    source: [James Petersen 2026-12-11]

  # ---- Group 12: Zip Broadcast inputs ---------------------------------------
  - id: BR12.1
    category: constraint
    applies: Multiple inputs
    rule: "Each model is loaded once. Each input gets its own stream and capture on that shared recogniser."
    violation: "n/a"
    source: [AC24.8]
  - id: BR12.2
    category: policy
    applies: Input in error
    rule: "An input with an error stops capturing and recognising and shows its error. The other inputs keep captioning. It returns only when the broadcaster taps Retry on that input or resumes the whole session. Nothing reopens by itself."
    violation: "n/a"
    source: [Q12]
  - id: BR12.3
    category: policy
    applies: Last input lost
    rule: "IF every input is in error THEN captioning pauses with the notice inputLost, the broadcast stays live, viewers see captions paused, and the broadcaster resumes by hand."
    violation: "n/a"
    source: [Q12]
  - id: BR12.4
    category: policy
    applies: Partial start
    rule: "IF some inputs fail to start THEN captioning continues with the rest (existing REL-U6.1), the failed ones show their error. IF all fail THEN the session stays idle with a failure and a way forward."
    violation: "n/a"
    source: [AC24.8]
  - id: BR12.5
    category: constraint
    applies: Microphone permission on macOS
    rule: "The first captioning start asks for microphone access through the system prompt. The entitlement and usage string are Code Generation work."
    violation: "n/a"
    source: [AC24.8]
  - id: BR12.6
    category: constraint
    applies: One microphone per recogniser (added 2026-12-11 at James Petersen's direction)
    rule: "No two inputs open the same microphone. The system default can be any device, so an input on the default captures only when it is alone, or first among inputs that are all on the default. A refused input shows why."
    violation: "The input does not capture."
    source: [James Petersen 2026-12-11]

  # ---- Group 13: security and supply chain ---------------------------------
  - id: BR13.1
    category: constraint
    applies: Dependencies
    rule: "sherpa_onnx 2.0.3 and record 7.2.0 are adopted together, the record_platform_interface override is removed in the same change, and each has a SECURITY-10 record approved before Code Generation starts."
    violation: "Code Generation does not start."
    source: [definition scope 9]
  - id: BR13.2
    category: constraint
    applies: Failure handling
    rule: "Every file, archive and engine call has explicit error handling, fails closed, releases resources in error paths and shows a generic message. No path, URL, file name or text from the model appears in a user message."
    violation: "n/a"
    source: [SECURITY-15, SECURITY-09]
```

## Rules summary

| Group | Rules | Covers |
|---|---|---|
| 1 Engine selection | BR1.1 to BR1.11 | Choice values, Automatic per platform, explicit choice unavailable, fallback, display, no blank screen |
| 2 Catalog | BR2.1 to BR2.8 | Bundled source, entry shape, hashes, hard limits, languages, measurements, derived labels |
| 3 Automatic ranking | BR3.1 to BR3.4 | Filter, order, reason line, determinism |
| 4 Download and storage | BR4.1 to BR4.11 | Offer points, confirmation, behaviour, https, integrity, bounded extraction, manifest, storage, space, desktop wait |
| 5 Readiness | BR5.1 to BR5.5 | Start check, mismatch, load failure, Check model |
| 6 Capture | BR6.1 to BR6.5 | PCM format, conversion, inputs, interruption, processing |
| 7 Language | BR7.1 to BR7.3 | Mapping, per-stream option, one language |
| 8 Silence | BR8.1 to BR8.5 | Setting, per-app action, activity, live change |
| 9 Notices | BR9.1 to BR9.4 | No-engine banner, untested banner, Intel, future reporting |
| 10 First word | BR10.1 to BR10.2 | Lead-in parameter and the evidence |
| 11 Engine behaviour | BR11.1 to BR11.9 | Emission, endpoints, stop, contract, sharing, errors, logging, offline, segment length |
| 12 Zip Broadcast inputs | BR12.1 to BR12.6 | Shared recogniser, input errors, partial start, macOS prompt, one microphone each |
| 13 Security | BR13.1 to BR13.2 | Dependency records, fail closed |
