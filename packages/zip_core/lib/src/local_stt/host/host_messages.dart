import 'package:meta/meta.dart';

/// Why a stream failed.
enum StreamErrorKind {
  /// The stream limit is reached (BR12.1).
  tooManyStreams,

  /// The engine failed while decoding.
  decodeFailed,

  /// The recogniser isolate stopped.
  hostFailed,
}

/// What the recogniser host tells its client.
@immutable
sealed class HostReply {
  const HostReply(this.streamId);

  /// The stream concerned.
  final int streamId;
}

/// Recognised text. It is never logged (SECURITY-03).
class HostResult extends HostReply {
  /// Creates a [HostResult].
  const HostResult(super.streamId, this.text, {required this.isFinal});

  /// The text of the current utterance.
  final String text;

  /// Whether the utterance has ended.
  final bool isFinal;
}

/// Audio was dropped because decoding fell behind (BR11.5).
class HostBehind extends HostReply {
  /// Creates a [HostBehind].
  const HostBehind(super.streamId, this.seconds);

  /// How much audio was dropped.
  final double seconds;
}

/// Decoding has caught up.
class HostCaughtUp extends HostReply {
  /// Creates a [HostCaughtUp].
  const HostCaughtUp(super.streamId);
}

/// A stream failed.
class HostStreamError extends HostReply {
  /// Creates a [HostStreamError].
  const HostStreamError(super.streamId, this.kind);

  /// Why.
  final StreamErrorKind kind;
}

/// Everything for a finished stream has been sent and it is released.
class HostStreamFinished extends HostReply {
  /// Creates a [HostStreamFinished].
  const HostStreamFinished(super.streamId);
}
