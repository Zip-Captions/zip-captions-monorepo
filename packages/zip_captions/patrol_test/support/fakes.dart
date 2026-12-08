import 'package:zip_core/zip_core.dart';

/// An engine the test drives. Unlike the debug fake it needs the microphone,
/// so the app asks the system for it.
class ScriptedSttEngine with SttErrorSource implements SttEngine {
  // Set when listening starts; null until then.
  // ignore: use_late_for_private_fields_and_variables
  void Function(SttResult)? _onResult;
  void Function(SttEngineError)? _onError;

  /// Whether the app has started listening and not since stopped or paused.
  bool listening = false;

  /// How many times the app has started listening.
  int starts = 0;

  @override
  String get engineId => 'platform';
  @override
  String get displayName => 'Scripted';
  @override
  bool get requiresNetwork => false;
  @override
  bool get requiresDownload => false;
  @override
  bool get requiresMicrophone => true;

  @override
  Future<bool> initialize() async => true;
  @override
  Future<bool> isAvailable() async => true;
  @override
  Future<List<SpeechLocale>> supportedLocales() async => const [
    SpeechLocale(localeId: 'en-US', displayName: 'English (US)'),
  ];

  @override
  Future<bool> startListening({
    required String localeId,
    required void Function(SttResult result) onResult,
  }) async {
    _onResult = onResult;
    listening = true;
    starts++;
    return true;
  }

  @override
  Future<void> stopListening() async => listening = false;

  @override
  Future<bool> pause() async {
    listening = false;
    return true;
  }

  @override
  Future<bool> resume() async {
    listening = true;
    return true;
  }

  @override
  void dispose() => listening = false;

  @override
  void setErrorListener(void Function(SttEngineError error)? listener) =>
      _onError = listener;

  /// Emits one final result from [sourceId].
  void say(String text, {String sourceId = 'default'}) => _onResult!(
    SttResult(
      text: text,
      isFinal: true,
      confidence: 1,
      timestamp: DateTime.now().toUtc(),
      sourceId: sourceId,
    ),
  );

  /// Reports a lasting error, as a real engine does mid-session.
  void fail(SttEngineErrorKind kind) => _onError!(SttEngineError(kind));
}

/// Leaves the screen's real wake lock alone.
class FakeWakeLockService implements WakeLockService {
  @override
  WakeLockSettings get settings => const WakeLockSettings();
  @override
  void updateSettings(WakeLockSettings settings) {}
  @override
  Future<void> acquire() async {}
  @override
  Future<void> release() async {}
  @override
  Future<void> onPause() async {}
}
