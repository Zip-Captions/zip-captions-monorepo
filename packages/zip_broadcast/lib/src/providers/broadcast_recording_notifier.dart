import 'dart:async';

import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:zip_broadcast/src/models/audio_input_config.dart';
import 'package:zip_broadcast/src/models/broadcast_session_state.dart';
import 'package:zip_broadcast/src/models/input_state_machine.dart';
import 'package:zip_broadcast/src/providers/audio_input_config_notifier.dart';
import 'package:zip_broadcast/src/providers/broadcast_engine_source_provider.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle;

part 'broadcast_recording_notifier.g.dart';

const _uuid = Uuid();

const _initFailed = 'Initialisation failed';
const _startFailed = 'Failed to start listening';
const _lost = 'The audio input stopped';
const _overLimit = 'Only one input can be open on this computer';

/// The error of an input whose microphone another input uses (BR12.6).
const sharedMicrophoneError = 'Another input uses this microphone';

/// Multi-engine recording state machine for Zip Broadcast (Q1=A, FD B2).
///
/// Starts one [SttEngine] per configured [AudioInputConfig], all on one
/// loaded recogniser (BR12.1). Tags each [SttResult] with the config's
/// [AudioInputConfig.deviceId] before publishing to [CaptionBus].
///
/// Each input follows [nextInputState]. An input with an error stops and the
/// others keep captioning; with every input in error the session pauses
/// (BR12.2, BR12.3). If all fail at the start the session stays idle with a
/// non-null [BroadcastIdleState.lastError] (BR12.4).
@Riverpod(keepAlive: true)
class BroadcastRecordingNotifier extends _$BroadcastRecordingNotifier {
  static final _log = Logger('zip_broadcast.BroadcastRecordingNotifier');

  /// The engines of the inputs that are not in error.
  final Map<String, SttEngine> _engines = {};

  /// The state of every configured input of the session.
  final Map<String, EngineSessionState> _inputs = {};

  /// The microphone each engine in [_engines] was made for.
  final Map<String, String?> _microphones = {};

  /// What each input has said that is not yet final.
  final Map<String, SttResult> _live = {};

  InputEnginePlan? _plan;
  String _localeId = '';
  CaptionBus? _captionBus;
  WakeLockService? _wakeLockService;
  bool _starting = false;

  /// Bumped by every stop, so that work still awaiting gives up.
  int _epoch = 0;

  /// The epoch of the resume in progress, if any.
  int? _resumingEpoch;

  /// An interruption that arrived before the session was captioning.
  bool _interruptedWhileOpening = false;

  /// Non-null while a captioning session is counting silence (BR8.3).
  Timer? _silenceTimer;

  @override
  BroadcastSessionState build() {
    _captionBus = ref.read(captionBusProvider);
    _wakeLockService = ref.read(wakeLockServiceProvider);
    ref.onDispose(() {
      _cancelSilenceTimer();
      _disposeEngines();
    });
    if (_pausesOnSilence) {
      // BR8.5: a change applies at once to a running session.
      ref.listen(silencePolicyNotifierProvider, (previous, next) {
        if (previous?.timeout == next.timeout) return;
        if (state is BroadcastActiveState) _armSilenceTimer();
      });
    }
    return const BroadcastIdleState();
  }

  /// The action is fixed by the app (BR8.1); only a pausing app times silence
  /// here.
  bool get _pausesOnSilence =>
      ref.read(silenceDefaultsProvider).action == SilenceAction.pause;

  /// Starts, or restarts, the one timer of the session (BR8.4).
  void _armSilenceTimer() {
    _cancelSilenceTimer();
    if (!_pausesOnSilence) return;
    final timeout = ref.read(silencePolicyNotifierProvider).timeout;
    if (timeout == null) return;
    _silenceTimer = Timer(timeout, () {
      _silenceTimer = null;
      unawaited(_pause(BroadcastPauseReason.silence));
    });
  }

  void _cancelSilenceTimer() {
    _silenceTimer?.cancel();
    _silenceTimer = null;
  }

  /// Starts one engine per configured [AudioInputConfig].
  ///
  /// Uses [resolvedLocaleIdProvider] for the recognition locale, one for all
  /// inputs (BR7.3). Invalid to call when not in [BroadcastIdleState].
  Future<void> start() async {
    if (state is! BroadcastIdleState || _starting) return;
    _starting = true;
    try {
      await ref.read(audioInputConfigNotifierProvider.notifier).loadFuture;
      final configs = ref.read(audioInputConfigNotifierProvider);
      if (configs.isEmpty) {
        state = const BroadcastIdleState(
          lastError: 'No audio inputs configured',
        );
        return;
      }

      _localeId = ref.read(resolvedLocaleIdProvider);
      final sessionId = _uuid.v4();
      _inputs.clear();
      _interruptedWhileOpening = false;
      ref.read(sessionEngineStatusNotifierProvider.notifier).clear();

      await recheckDeviceSecurity(ref);

      final source = ref.read(broadcastEngineSourceProvider);
      var plan = await source.planInputs(_localeId);
      await _startInputs(configs, plan);

      // BR1.6: a local model that no input could start is planned around, for
      // this start only. A microphone that would not open is not the model's
      // failure.
      final modelId = plan.selection.modelId;
      if (plan.create != null &&
          plan.selection.outcome == SelectionOutcome.useLocal &&
          modelId != null &&
          _engines.isEmpty &&
          _inputs.values.any(
            (input) =>
                input is EngineErrorState && input.message == _initFailed,
          )) {
        plan = await source.planInputsAfterFailure(_localeId, modelId);
        _inputs.clear();
        await _startInputs(configs, plan);
      }

      if (_engines.isEmpty) {
        _log.warning('No input could start; staying idle');
        state = BroadcastIdleState(
          lastError: plan.create == null
              ? 'No speech engine is ready'
              : 'All engines failed',
        );
        return;
      }

      _log.info('Session started: $sessionId');
      state = BroadcastActiveState(
        sessionId: sessionId,
        perEngineStates: _snapshot(),
      );
      _publish(RecordingState.recording(sessionId: sessionId));
      _armSilenceTimer();
      await _wakeLockService!.acquire();
      await _pauseIfInterrupted();
    } finally {
      _starting = false;
    }
  }

  /// Transitions active to paused.
  Future<void> pause() => _pause(BroadcastPauseReason.manual);

  Future<void> _pause(BroadcastPauseReason reason) async {
    final current = state;
    if (current is! BroadcastActiveState) return;
    for (final entry in List.of(_engines.entries)) {
      await entry.value.pause();
      _apply(entry.key, InputEvent.sessionPaused);
    }
    // Stopped while the inputs were pausing.
    if (state is! BroadcastActiveState) return;
    await _enterPaused(current.sessionId, reason);
  }

  /// Transitions paused to active, reopening errored inputs (BR12.2).
  Future<void> resume() async {
    final current = state;
    final epoch = _epoch;
    if (current is! BroadcastPausedState || _resumingEpoch == epoch) return;
    _resumingEpoch = epoch;
    try {
      await _resume(current, epoch);
    } finally {
      if (_resumingEpoch == epoch) _resumingEpoch = null;
    }
  }

  Future<void> _resume(BroadcastPausedState current, int epoch) async {
    _interruptedWhileOpening = false;
    await recheckDeviceSecurity(ref);
    // Stopped or resumed while the device was being checked.
    if (state != current || epoch != _epoch) return;

    final configs = {
      for (final c in ref.read(audioInputConfigNotifierProvider)) c.deviceId: c,
    };
    // Inputs removed from the settings while paused are dropped.
    for (final id in List.of(_inputs.keys)) {
      if (configs.containsKey(id)) continue;
      _drop(id);
      _inputs.remove(id);
    }

    for (final id in List.of(_inputs.keys)) {
      // Stopped while an earlier input was opening.
      if (epoch != _epoch) return;
      final config = configs[id]!;
      if (_inputs[id] is EngineErrorState) {
        await _reopen(config);
        continue;
      }
      final engine = _engines[id];
      if (engine == null) continue;
      var resumed = await engine.resume();
      if (!resumed && epoch == _epoch) {
        resumed = await _listen(engine, config);
      }
      if (epoch != _epoch) return;
      if (resumed) {
        _apply(id, InputEvent.sessionResumed);
      } else {
        _drop(id);
        _inputs[id] = const EngineErrorState(_startFailed);
      }
    }

    if (epoch != _epoch) return;
    if (_engines.isEmpty) {
      await _enterPaused(current.sessionId, BroadcastPauseReason.inputLost);
      return;
    }
    await _enterActive(current.sessionId);
  }

  /// Opens the errored input [inputId] again (BR12.2).
  ///
  /// Available while captioning, or while paused because every input was
  /// lost; in the second case a success resumes the session.
  Future<void> retryInput(String inputId) async {
    final current = state;
    final sessionId = switch (current) {
      BroadcastActiveState(:final sessionId) => sessionId,
      BroadcastPausedState(
        :final sessionId,
        reason: BroadcastPauseReason.inputLost,
      ) =>
        sessionId,
      _ => null,
    };
    if (sessionId == null || _inputs[inputId] is! EngineErrorState) return;
    final configs = ref
        .read(audioInputConfigNotifierProvider)
        .where((c) => c.deviceId == inputId);
    if (configs.isEmpty) return;

    final epoch = _epoch;
    await _reopen(configs.first);
    if (epoch != _epoch) return;

    final now = state;
    if (now is BroadcastActiveState) {
      _emitInputs();
    } else if (now is BroadcastPausedState) {
      if (_engines.isEmpty) {
        _emitInputs();
      } else {
        await _enterActive(sessionId);
      }
    }
  }

  /// Transitions any active state to stopped.
  Future<void> stop() async {
    final sessionId = switch (state) {
      BroadcastActiveState(:final sessionId) => sessionId,
      BroadcastPausedState(:final sessionId) => sessionId,
      BroadcastReconnectingState(:final sessionId) => sessionId,
      _ => null,
    };
    if (sessionId == null) return;

    _epoch++;
    _cancelSilenceTimer();
    for (final entry in List.of(_engines.entries)) {
      try {
        await entry.value.stopListening();
      } on Object catch (e) {
        _log.warning('stopListening error for ${entry.key}: ${e.runtimeType}');
      }
    }
    _disposeEngines();
    _log.info('Session stopped: $sessionId');
    state = BroadcastStoppedState(sessionId: sessionId);
    _publish(RecordingState.stopped(sessionId: sessionId));
    await _wakeLockService!.release();
  }

  /// Transitions stopped to idle; clears session data.
  void clearSession() {
    if (state is! BroadcastStoppedState) return;
    state = const BroadcastIdleState();
    _log.info('Session cleared');
  }

  // ---------------------------------------------------------------------------
  // Private
  // ---------------------------------------------------------------------------

  Future<void> _startInputs(
    List<AudioInputConfig> configs,
    InputEnginePlan plan,
  ) async {
    _plan = plan;
    final status = ref.read(sessionEngineStatusNotifierProvider.notifier)
      ..picked(
        EnginePick(plan.selection, null),
        engineName: plan.displayName,
      );
    if (plan.create == null) return;

    final limit = ref.read(broadcastInputLimitProvider);
    status.preparing(value: true);
    try {
      await Future.wait([
        for (final (index, config) in configs.indexed)
          if (index < limit)
            _open(config)
          else
            Future.sync(() {
              _inputs[config.deviceId] = const EngineErrorState(_overLimit);
            }),
      ]);
    } finally {
      status.preparing(value: false);
    }
  }

  /// Takes the errored input through retry and opens it again.
  Future<void> _reopen(AudioInputConfig config) async {
    if (_engines.length >= ref.read(broadcastInputLimitProvider)) return;
    _apply(config.deviceId, InputEvent.retry);
    await _open(config);
  }

  /// Makes, initialises and starts the engine of [config].
  Future<void> _open(AudioInputConfig config) async {
    final id = config.deviceId;
    // Every way of opening a microphone comes through here (BR12.6).
    if (_microphoneTaken(config)) {
      _inputs[id] = const EngineErrorState(sharedMicrophoneError);
      return;
    }
    _inputs[id] = const EngineStartingState();
    _microphones[id] = config.captureDeviceId;
    final engine = _engines[id] = _plan!.create!(
      inputId: id,
      captureDeviceId: config.captureDeviceId,
    );
    if (engine is SttErrorSource) {
      (engine as SttErrorSource).setErrorListener((_) => _inputFailed(id));
    }
    if (engine is SttSessionEventSource) {
      (engine as SttSessionEventSource).setSessionEventListener(
        _onSessionEvent,
      );
    }

    final initialised = await engine.initialize();
    // Replaced or stopped while the model was loading: open no microphone.
    if (!identical(_engines[id], engine)) {
      engine.dispose();
      return;
    }

    final String? failure;
    if (!initialised) {
      failure = _initFailed;
    } else if (!await _listen(engine, config)) {
      failure = _startFailed;
    } else {
      failure = null;
    }

    // Replaced, stopped or failed while it was opening.
    if (!identical(_engines[id], engine)) return;
    if (failure == null) {
      _apply(id, InputEvent.opened);
    } else {
      _log.warning('An input failed to start: $failure');
      _drop(id);
      _apply(id, InputEvent.failed, message: failure);
    }
  }

  /// Whether the settings, or an engine already open, rule out the microphone
  /// of [config]. The settings may have changed since an engine was opened.
  bool _microphoneTaken(AudioInputConfig config) {
    if (sharesMicrophone(config, ref.read(audioInputConfigNotifierProvider))) {
      return true;
    }
    final device = config.captureDeviceId;
    return _engines.keys.any(
      (id) =>
          id != config.deviceId &&
          (device == null ||
              _microphones[id] == null ||
              _microphones[id] == device),
    );
  }

  Future<bool> _listen(SttEngine engine, AudioInputConfig config) =>
      engine.startListening(
        localeId: _localeId,
        onResult: (result) => _handleResult(result, config.deviceId),
      );

  void _apply(String id, InputEvent event, {String message = ''}) {
    final current = _inputs[id];
    if (current == null) return;
    _inputs[id] = nextInputState(current, event, message: message);
  }

  void _drop(String id) {
    _engines.remove(id)?.dispose();
    // No final will come from a dropped engine, so what it had heard is made
    // final here; no output is left with a line that never ends.
    final unfinished = _live.remove(id);
    if (unfinished != null && state is BroadcastActiveState) {
      _captionBus!.publish(
        SttResultEvent(unfinished.copyWith(isFinal: true)),
      );
    }
  }

  /// A lasting error of one input (BR12.2, BR12.3).
  void _inputFailed(String id) {
    if (!_engines.containsKey(id)) return;
    _log.warning('An audio input failed');
    _drop(id);
    _apply(id, InputEvent.failed, message: _lost);
    final current = state;
    if (current is BroadcastActiveState) {
      if (summariseInputs(_inputs.values) == InputsSummary.allInError) {
        unawaited(
          _enterPaused(current.sessionId, BroadcastPauseReason.inputLost),
        );
      } else {
        _emitInputs();
      }
    } else if (current is BroadcastPausedState) {
      _emitInputs();
    }
  }

  void _onSessionEvent(SttSessionEvent event) {
    final status = ref.read(sessionEngineStatusNotifierProvider.notifier);
    switch (event) {
      case SttSessionEvent.behind:
        status.behind(value: true);
      case SttSessionEvent.caughtUp:
        status.behind(value: false);
      case SttSessionEvent.interrupted:
        // The capture has already ended, so this cannot be dropped.
        if (state is! BroadcastActiveState) {
          _interruptedWhileOpening = true;
          return;
        }
        status.interrupted(value: true);
        unawaited(pause());
    }
  }

  Future<void> _pauseIfInterrupted() async {
    if (!_interruptedWhileOpening || state is! BroadcastActiveState) return;
    _interruptedWhileOpening = false;
    ref
        .read(sessionEngineStatusNotifierProvider.notifier)
        .interrupted(value: true);
    await pause();
  }

  Future<void> _enterPaused(
    String sessionId,
    BroadcastPauseReason reason,
  ) async {
    _log.info('Session paused: ${reason.name}');
    _cancelSilenceTimer();
    // Every output ends its live lines on a pause.
    _live.clear();
    state = BroadcastPausedState(
      sessionId: sessionId,
      perEngineStates: _snapshot(),
      reason: reason,
    );
    _publish(RecordingState.paused(sessionId: sessionId));
    await _wakeLockService!.onPause();
  }

  Future<void> _enterActive(String sessionId) async {
    _log.info('Session resumed');
    ref
        .read(sessionEngineStatusNotifierProvider.notifier)
        .interrupted(value: false);
    state = BroadcastActiveState(
      sessionId: sessionId,
      perEngineStates: _snapshot(),
    );
    _publish(RecordingState.recording(sessionId: sessionId));
    _armSilenceTimer();
    await _wakeLockService!.acquire();
    await _pauseIfInterrupted();
  }

  /// Shows a change of one input without a change of the session.
  void _emitInputs() {
    switch (state) {
      case BroadcastActiveState(:final sessionId):
        state = BroadcastActiveState(
          sessionId: sessionId,
          perEngineStates: _snapshot(),
        );
      case BroadcastPausedState(:final sessionId, :final reason):
        state = BroadcastPausedState(
          sessionId: sessionId,
          perEngineStates: _snapshot(),
          reason: reason,
        );
      case BroadcastIdleState():
      case BroadcastReconnectingState():
      case BroadcastStoppedState():
        break;
    }
  }

  Map<String, EngineSessionState> _snapshot() => Map.unmodifiable(_inputs);

  void _publish(RecordingState recording) =>
      _captionBus!.publish(SessionStateEvent(recording));

  void _handleResult(SttResult raw, String inputId) {
    if (state is! BroadcastActiveState) return;
    // An input in error delivers nothing (TP-14).
    if (!(_inputs[inputId]?.deliversResults ?? false)) return;
    _armSilenceTimer();
    final result = raw.copyWith(sourceId: inputId);
    if (result.isFinal) {
      _live.remove(inputId);
    } else {
      _live[inputId] = result;
    }
    _captionBus!.publish(SttResultEvent(result));
  }

  void _disposeEngines() {
    for (final engine in List.of(_engines.values)) {
      engine.dispose();
    }
    _engines.clear();
    _live.clear();
    _plan = null;
  }
}
