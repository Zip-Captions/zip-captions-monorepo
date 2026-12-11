/// Named constants of the local speech engine (Unit 15).
library;

/// Sample rate of captured audio and of the model's input (BR6.1).
const int localSampleRate = 16000;

/// Decode threads on every platform (NFR-U15-PERF-02).
const int localEngineThreads = 4;

/// Most audio inputs on one shared recogniser (NFR-U15-SCAL-01).
const int maxBroadcastInputs = 4;

/// Most audio a stream may queue before the oldest is dropped.
const double maxBehindSeconds = 5;

/// Silence fed to a new stream before the first chunk (BR10.1). The French
/// value is set from real-phone measurements at Build and Test (BR10.2).
const double leadInSeconds = 0.5;

/// Characters after which a live segment with no sentence end breaks after a
/// clause (BR11.9).
const int segmentSoftLength = 140;

/// Characters a live segment never grows far beyond (BR11.9).
const int segmentMaxLength = 200;

/// The shortest part a clause break may leave behind (BR11.9).
const int segmentMinClauseLength = 40;

/// Seconds after which the recogniser itself ends an utterance, whatever the
/// grammar. Long, because [segmentMaxLength] already bounds what is shown.
const double maxUtteranceSeconds = 60;

/// Silence fed on stop and pause so the last words decode (BR11.3); the value
/// the measurement spike used.
const double tailSeconds = 1.12;

/// Extraction stops above this multiple of the catalog's unpacked size
/// (BR4.6).
const double unpackedSizeCapFactor = 1.1;

/// Word error rate tiers (BR2.7), provisional until Build and Test.
const double accuracyHighMaxWer = 0.15;

/// See [accuracyHighMaxWer].
const double accuracyGoodMaxWer = 0.25;

/// See [accuracyHighMaxWer].
const double accuracyFairMaxWer = 0.35;

/// Caption delay tiers in milliseconds (BR2.7), provisional.
const int delayHalfSecondUnderMs = 500;

/// See [delayHalfSecondUnderMs].
const int delayUnderSecondUnderMs = 1000;

/// See [delayHalfSecondUnderMs].
const int delaySecondOrTwoUnderMs = 2000;
