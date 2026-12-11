# Entities: Unit 15, Local-Model Speech Engine

**Stage**: Functional Design. **Stories**: S-24 (criteria numbered AC24.1 to AC24.12, see `traceability.json`).
**Method**: technology-agnostic. Names are logical. `SttEngine`, `SttResult` and the caption bus contract are used as they are and do not change.

```yaml
# Source of truth for the Unit 15 entity model.
entities:

  CatalogDocument:
    description: The one versioned, machine-readable list of local speech models. Bundled in the app (Q4). The later model-finder page reads the same file.
    attributes:
      - {name: schemaVersion, type: integer, required: true, constraints: "an app only reads versions it knows"}
      - {name: catalogVersion, type: string, required: true, constraints: "changes with every edit; recorded in logs as a number only"}
      - {name: models, type: "list<ModelEntry>", required: true, min: 1, constraints: "modelId unique"}
    relationships:
      - {to: ModelEntry, cardinality: "1..*", direction: contains}

  ModelEntry:
    description: One local speech model and everything the app and the page need to decide whether, how and for whom it runs.
    attributes:
      - {name: modelId, type: string, required: true, unique: true, constraints: "letters, digits, hyphen, underscore"}
      - {name: displayName, type: string, required: true}
      - {name: runtime, type: enum, allowed: [sherpa-onnx], required: true, constraints: "one runtime today; a second model row needs an engine registration, not a new design (C3)"}
      - {name: modelVersion, type: string, required: true}
      - {name: licenceName, type: string, required: true}
      - {name: licenceUrl, type: https-url, required: true, constraints: "a page we control (Q5 follow-up); no licence text in the catalog"}
      - {name: delivery, type: enum, allowed: [downloaded, bundled], required: true, default: downloaded}
      - {name: downloadUrl, type: https-url, required: "when delivery is downloaded"}
      - {name: downloadSizeBytes, type: integer, required: true}
      - {name: unpackedSizeBytes, type: integer, required: true}
      - {name: archiveSha256, type: hex-string, required: false, constraints: "present when upstream publishes a digest; absent means no archive hash requirement (owner decision 2026-12-08)"}
    relationships:
      - {to: HardLimits, cardinality: "1..1", direction: has}
      - {to: LanguageCoverage, cardinality: "1..*", direction: has}
      - {to: Measurement, cardinality: "0..*", direction: has}

  HardLimits:
    description: What a device must have for the model to be offered at all. Absent fields mean no limit.
    attributes:
      - {name: platforms, type: "set<Platform>", required: true}
      - {name: architectures, type: "set<Architecture>", required: true}
      - {name: minOsByPlatform, type: "map<Platform, version>", required: true}
      - {name: minPhysicalMemoryBytes, type: integer, required: true}
      - {name: storageNeededBytes, type: integer, required: true, constraints: "download plus unpacked size, the peak during install"}
    constraints:
      - "a limit on a device value that cannot be read is treated as met and noted (see BR2.4)"

  LanguageCoverage:
    description: One language the model recognises, with the app locales that map to it.
    attributes:
      - {name: languageCode, type: string, required: true, constraints: "lower-case, for example en, fr"}
      - {name: locales, type: "list<LocaleMapping>", required: true, min: 1}
      - {name: defaultModelTag, type: string, required: true, constraints: "one of the model's own tags"}

  LocaleMapping:
    description: An app locale and the model tag used for it.
    attributes:
      - {name: appLocaleId, type: string, required: true, constraints: "compared ignoring case and treating _ and - alike"}
      - {name: modelTag, type: string, required: true}
    examples: ["en-CA maps to en-US (the model has no en-CA)", "fr-CA maps to fr-CA"]

  Measurement:
    description: A measured result for one language on one device class, from the benchmark set used in the measurement spike.
    attributes:
      - {name: languageCode, type: string, required: true}
      - {name: deviceClass, type: string, required: true, constraints: "platform plus architecture, for example ios-arm64, android-arm64, macos-arm64"}
      - {name: wordErrorRate, type: ratio, required: true}
      - {name: captionDelayP90Ms, type: integer, required: true}
      - {name: realTimeFactor, type: decimal, required: true}
      - {name: peakMemoryBytes, type: integer, required: true}
      - {name: measuredOn, type: date, required: true}
      - {name: testSet, type: string, required: true}
      - {name: deviceNote, type: string, required: false}

  DeviceProfile:
    description: What the app knows about the device it runs on, read at run time. Never sent anywhere.
    attributes:
      - {name: platform, type: enum, allowed: [ios, android, macos, windows, linux], required: true}
      - {name: architecture, type: enum, allowed: [arm64, x86_64], required: true}
      - {name: osVersion, type: version, required: true}
      - {name: physicalMemoryBytes, type: integer, required: false, constraints: "unknown allowed"}
      - {name: hasDeviceRecogniser, type: boolean, required: true, constraints: "true on iOS and Android only (C2)"}

  EngineChoice:
    description: The user's stored engine setting. Replaces the unused stored engine id.
    attributes:
      - {name: kind, type: enum, allowed: [automatic, local, device], required: true, default: automatic}
      - {name: modelId, type: string, required: "when kind is local"}
    constraints:
      - "device is only valid where hasDeviceRecogniser is true"
      - "any stored value that is not one of these is read as automatic (BR1.1)"

  SelectionResult:
    description: The outcome of resolving the engine for one start. Computed once per start.
    attributes:
      - {name: outcome, type: enum, allowed: [useLocal, useDeviceFallback, useDeviceChosen, needsDownload, blocked, noEngine], required: true}
      - {name: modelId, type: string, required: "for useLocal and needsDownload"}
      - {name: reason, type: ReasonKind, required: true}
      - {name: reasonParams, type: map, required: false, constraints: "language name, model name; never transcript text"}
      - {name: actions, type: "list<RecoveryAction>", required: "for blocked and needsDownload"}
      - {name: isFallback, type: boolean, required: true}

  ReasonKind:
    description: The fixed set of one-line reasons shown to the user.
    allowed:
      - fitsAndCoversLanguage
      - onlyModelFits
      - noModelInstalledUsingDevice
      - localFailedUsingDevice
      - deviceBelowRequirementsUsingDevice
      - languageNotCoveredUsingDevice
      - explicitChoiceNotInstalled
      - explicitChoiceNeedsDownloadAgain
      - explicitChoiceNotSupportedHere
      - explicitChoiceLanguageNotCovered
      - explicitChoiceFailedToStart
      - waitingForModel
      - noModelFitsThisComputer
      - noModelCoversLanguage

  RecoveryAction:
    allowed: [downloadModel, downloadAgain, checkModel, changeLanguage, useAutomaticThisSession, retry, openEngineSettings]

  InstalledModel:
    description: A model's state on this device.
    attributes:
      - {name: modelId, type: string, required: true, unique: true}
      - {name: modelVersion, type: string, required: true}
      - {name: state, type: enum, allowed: [absent, downloading, paused, verifying, extracting, installed, corrupt], required: true, default: absent}
      - {name: files, type: "list<InstalledFile>", required: "when installed"}
    relationships:
      - {to: ModelEntry, cardinality: "1..1", direction: refers}
      - {to: InstalledFile, cardinality: "0..*", direction: has}

  InstalledFile:
    description: One extracted file, recorded at install into a manifest written last.
    attributes:
      - {name: relativePath, type: string, required: true, constraints: "inside the model directory; no .. and no absolute path"}
      - {name: sizeBytes, type: integer, required: true}
      - {name: sha256, type: hex-string, required: true}

  DownloadProgress:
    attributes:
      - {name: modelId, type: string, required: true}
      - {name: phase, type: enum, allowed: [waiting, downloading, verifying, extracting, done, failed], required: true}
      - {name: receivedBytes, type: integer, required: true}
      - {name: totalBytes, type: integer, required: true}
      - {name: failure, type: enum, allowed: [network, integrity, unsafeArchive, notEnoughStorage, cancelled], required: "when failed"}

  ReadinessResult:
    attributes:
      - {name: status, type: enum, allowed: [ready, missing, corrupt, loadFailed, unsupportedHardware], required: true}
      - {name: checkedHashes, type: boolean, required: true}

  CaptureSession:
    description: The stream of microphone audio for one input.
    attributes:
      - {name: inputId, type: string, required: false, constraints: "system default when absent"}
      - {name: format, type: fixed, constraints: "16-bit signed PCM, 16 kHz, mono"}
      - {name: state, type: enum, allowed: [closed, open, interrupted, failed], required: true, default: closed}
    constraints:
      - "no audio is written to disk or sent anywhere"

  InputBinding:
    description: Zip Broadcast only. One audio input and its caption stream.
    attributes:
      - {name: deviceId, type: string, required: true, unique: true}
      - {name: state, type: enum, allowed: [starting, active, paused, error], required: true}
      - {name: errorKind, type: string, required: "when error"}
    relationships:
      - {to: CaptureSession, cardinality: "1..1", direction: owns}
      - {to: RecogniserHandle, cardinality: "1..1", direction: "uses one stream of"}

  RecogniserHandle:
    description: The loaded model, shared by every stream for one model. Reference counted.
    attributes:
      - {name: modelId, type: string, required: true, unique: true}
      - {name: streamCount, type: integer, required: true, min: 0}

  SilencePolicy:
    description: The one setting that replaces the fixed inactivity timeout, in both apps.
    attributes:
      - {name: enabled, type: boolean, required: true}
      - {name: minutes, type: integer, required: true, default: 5, min: 1, max: 60}
      - {name: action, type: enum, allowed: [stop, pause], required: true, constraints: "fixed by the app, not a user setting"}
    constraints:
      - "Zip Captions defaults: enabled true, action stop"
      - "Zip Broadcast defaults: enabled false, action pause"

  Notice:
    description: A banner or session notice.
    attributes:
      - {name: kind, type: enum, allowed: [noEngineAvailable, untestedHardware, fallbackInUse, modelReadyNextStart, audioInterrupted, autoPaused, inputLost], required: true}
      - {name: dismissible, type: boolean, required: true}
```

## Summary

Three groups. The **catalog** (`CatalogDocument`, `ModelEntry` and its parts) is static data bundled with the app. **Device and installation** (`DeviceProfile`, `InstalledModel`, `InstalledFile`, `DownloadProgress`, `ReadinessResult`) is what this device has and can do. **Session** (`EngineChoice`, `SelectionResult`, `CaptureSession`, `InputBinding`, `RecogniserHandle`, `SilencePolicy`, `Notice`) is what one captioning run uses. Plain-language labels are not entities: they are derived from `Measurement` by rule BR2.7.

The existing catalog entry (one locale, no limits, no measurements, mandatory checksum) is replaced by `ModelEntry`. The stored engine id is replaced by `EngineChoice`.
