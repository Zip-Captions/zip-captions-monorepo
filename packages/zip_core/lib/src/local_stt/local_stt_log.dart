import 'package:logging/logging.dart';

/// The events the local speech engine code may log (NFR-U15-OBS-01).
enum LocalSttEvent {
  /// The model directory could not be left out of backups.
  backupExclusionFailed,

  /// The bundled catalog failed validation as a whole.
  catalogInvalid,

  /// One catalog entry failed validation.
  catalogEntryDropped,

  /// A model load began.
  modelLoadStarted,

  /// A model finished loading.
  modelLoaded,

  /// A model failed to load.
  modelLoadFailed,

  /// A recognition stream was opened.
  streamOpened,

  /// How many results a stream delivered.
  resultCount,

  /// Decoding fell behind live audio.
  behind,

  /// Decoding caught up again.
  caughtUp,

  /// The decode isolate or a stream failed.
  hostError,

  /// An install step finished.
  installStep,

  /// An install failed.
  installFailed,

  /// A download address was refused.
  downloadRejected,

  /// Audio capture failed.
  captureFailed,
}

/// The field names a [localSttLog] record may carry.
enum LocalSttField {
  /// A duration in milliseconds.
  milliseconds,

  /// A duration in seconds.
  seconds,

  /// A count.
  count,

  /// A yes or no.
  ok,

  /// The name of an enum value.
  kind,
}

/// A value that may be logged: a number, a boolean or an enum name.
///
/// There is deliberately no way to build one from a [String], so recognised
/// text, paths and addresses cannot be passed to the log (SECURITY-03,
/// BR11.7, BR5.5).
class LogValue {
  /// A number.
  const LogValue.number(num value) : _value = value;

  /// A boolean.
  const LogValue.flag({required bool value}) : _value = value;

  /// The name of an enum value.
  const LogValue.kind(Enum value) : _value = value;

  final Object _value;

  @override
  String toString() {
    final value = _value;
    return value is Enum ? value.name : '$value';
  }
}

final Logger _log = Logger('zip_core.localStt');

/// The only logging path of the local speech engine code.
void localSttLog(
  LocalSttEvent event, {
  Map<LocalSttField, LogValue> fields = const {},
}) {
  final buffer = StringBuffer(event.name);
  for (final entry in fields.entries) {
    buffer.write(' ${entry.key.name}=${entry.value}');
  }
  _log.fine(buffer.toString());
}
