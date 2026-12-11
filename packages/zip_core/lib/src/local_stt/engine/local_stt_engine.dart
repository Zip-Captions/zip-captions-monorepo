import 'dart:async';

import 'package:zip_core/src/local_stt/audio/pcm_capture_service.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/host/host_messages.dart';
import 'package:zip_core/src/local_stt/host/recogniser_client.dart';
import 'package:zip_core/src/local_stt/local_stt_log.dart';
import 'package:zip_core/src/local_stt/selection/locale_resolution.dart';
import 'package:zip_core/src/models/speech_locale.dart';
import 'package:zip_core/src/models/stt_result.dart';
import 'package:zip_core/src/stt/stt_engine.dart';
import 'package:zip_core/src/stt/stt_error_source.dart';
import 'package:zip_core/src/stt/stt_session_event_source.dart';

/// One open microphone and the stream it feeds.
class _Run {
  _Run(this.capture, this.stream);

  final PcmCapture capture;
  final RecogniserStream stream;
  final Completer<void> repliesDone = Completer();
  StreamSubscription<CaptureEvent>? audio;
  StreamSubscription<HostReply>? replies;
  DateTime? lastFed;
  int results = 0;

  Future<void> cancel() async {
    await audio?.cancel();
    await replies?.cancel();
  }
}

/// [SttEngine] over a downloaded model, for one input.
///
/// The recogniser is shared through [RecogniserClient]; this engine owns a
/// capture and a stream while listening. Recognised text only goes to the
/// result callback (SECURITY-03).
class LocalSttEngine
    implements SttEngine, SttErrorSource, SttSessionEventSource {
  /// Creates a [LocalSttEngine] for [model], installed as [files].
  ///
  /// [onResultDelay] gets the time from the last audio chunk to a result
  /// (NFR-U15-PERF-01).
  LocalSttEngine({
    required ModelEntry model,
    required RecogniserModel files,
    required RecogniserClient client,
    required PcmCaptureService capture,
    this.captureDeviceId,
    void Function(Duration delay)? onResultDelay,
  }) : _model = model,
       _files = files,
       _client = client,
       _captureService = capture,
       _onResultDelay = onResultDelay;

  final ModelEntry _model;
  final RecogniserModel _files;
  final RecogniserClient _client;
  final PcmCaptureService _captureService;
  final void Function(Duration)? _onResultDelay;

  /// The input to open; `null` is the system default (BR6.3).
  final String? captureDeviceId;

  RecogniserHandle? _handle;
  _Run? _run;
  String? _languageTag;
  void Function(SttResult)? _onResult;
  void Function(SttEngineError)? _onError;
  void Function(SttSessionEvent)? _onEvent;

  /// Bumped by every stop, so that a start still opening gives up.
  int _generation = 0;
  bool _paused = false;

  /// Set once; a disposed engine takes no recogniser and opens no microphone.
  bool _disposed = false;

  @override
  String get engineId => _model.modelId;

  @override
  String get displayName => _model.displayName;

  @override
  bool get requiresNetwork => false;

  @override
  bool get requiresDownload => true;

  @override
  bool get requiresMicrophone => true;

  @override
  void setErrorListener(void Function(SttEngineError error)? listener) =>
      _onError = listener;

  @override
  void setSessionEventListener(
    void Function(SttSessionEvent event)? listener,
  ) => _onEvent = listener;

  @override
  Future<bool> initialize() async {
    if (_disposed) return false;
    if (_handle != null) return true;
    final RecogniserHandle handle;
    try {
      handle = await _client.acquire(_files);
    } on RecogniserLoadException {
      return false;
    }
    // Disposed while the model was loading, or another call got there first.
    if (_disposed || _handle != null) {
      await handle.release();
    } else {
      _handle = handle;
    }
    return !_disposed;
  }

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<List<SpeechLocale>> supportedLocales() async => [
    for (final language in _model.languages)
      for (final locale in language.locales)
        SpeechLocale(
          localeId: locale.appLocaleId,
          displayName: locale.appLocaleId,
        ),
  ];

  @override
  Future<bool> startListening({
    required String localeId,
    required void Function(SttResult result) onResult,
  }) async {
    final tag = resolveModelTag(_model, localeId);
    if (tag == null) return false;
    await _end(finish: false);
    _languageTag = tag;
    _onResult = onResult;
    _paused = false;
    return _open();
  }

  @override
  Future<void> stopListening() async {
    _paused = false;
    await _end(finish: true);
    _onResult = null;
  }

  @override
  Future<bool> pause() async {
    if (_run == null) return false;
    _paused = true;
    await _end(finish: true);
    return true;
  }

  @override
  Future<bool> resume() async {
    if (!_paused || _onResult == null) return false;
    // After a reload failure the handle is gone.
    if (!await initialize()) return false;
    _paused = false;
    final resumed = await _open();
    if (!resumed) _paused = true;
    return resumed;
  }

  @override
  void dispose() {
    _disposed = true;
    _onResult = null;
    _onError = null;
    _onEvent = null;
    unawaited(_end(finish: false).then((_) => _release()));
  }

  Future<void> _release() async {
    final handle = _handle;
    _handle = null;
    await handle?.release();
  }

  Future<bool> _open() async {
    final handle = _handle;
    final tag = _languageTag;
    if (handle == null || tag == null) return false;
    final generation = _generation;
    final PcmCapture capture;
    try {
      capture = await _captureService.open(deviceId: captureDeviceId);
    } on CaptureException {
      return false;
    }
    if (generation != _generation) {
      await capture.close();
      return false;
    }
    final run = _run = _Run(capture, handle.openStream(tag));
    run.replies = run.stream.replies.listen(
      (reply) => _reply(run, reply),
      onDone: run.repliesDone.complete,
    );
    run.audio = capture.events.listen((event) => _captured(run, event));
    localSttLog(LocalSttEvent.streamOpened);
    return true;
  }

  /// Closes the microphone, then either takes the pending text or discards
  /// the stream.
  Future<void> _end({required bool finish}) async {
    _generation++;
    final run = _run;
    if (run == null) return;
    _run = null;
    await run.capture.close();
    if (finish) {
      await run.stream.finish();
      await run.repliesDone.future;
    } else {
      run.stream.close();
    }
    unawaited(run.cancel());
    localSttLog(
      LocalSttEvent.resultCount,
      fields: {LocalSttField.count: LogValue.number(run.results)},
    );
  }

  void _captured(_Run run, CaptureEvent event) {
    if (!identical(run, _run)) return;
    switch (event) {
      case CaptureData(:final pcm16):
        run
          ..lastFed = DateTime.now()
          ..stream.feed(pcm16);
      case CaptureInterrupted():
        _onEvent?.call(SttSessionEvent.interrupted);
      case CaptureFailed(:final kind):
        unawaited(
          _fail(
            kind == CaptureFailureKind.permissionDenied
                ? SttEngineErrorKind.permissionRevoked
                : SttEngineErrorKind.recognizerUnavailable,
          ),
        );
    }
  }

  void _reply(_Run run, HostReply reply) {
    switch (reply) {
      case HostResult(:final text, :final isFinal):
        final onResult = _onResult;
        if (onResult == null) return;
        final fed = run.lastFed;
        if (fed != null) _onResultDelay?.call(DateTime.now().difference(fed));
        run.results++;
        onResult(
          SttResult(
            text: text,
            isFinal: isFinal,
            confidence: 1,
            timestamp: DateTime.now().toUtc(),
            sourceId: engineId,
          ),
        );
      case HostBehind():
        _onEvent?.call(SttSessionEvent.behind);
      case HostCaughtUp():
        _onEvent?.call(SttSessionEvent.caughtUp);
      case HostStreamError():
        if (identical(run, _run)) {
          unawaited(_fail(SttEngineErrorKind.recognizerUnavailable));
        }
      case HostStreamFinished():
        break;
    }
  }

  /// A lasting error (BR11.6). The recogniser is given up, so that a restart
  /// loads it afresh.
  Future<void> _fail(SttEngineErrorKind kind) async {
    final report = _onError;
    await _end(finish: false);
    await _release();
    report?.call(SttEngineError(kind));
  }
}
