import 'dart:typed_data';

import 'package:meta/meta.dart';

/// Why a capture could not start or stopped working.
enum CaptureFailureKind {
  /// Microphone access is refused or was revoked.
  permissionDenied,

  /// The chosen input device is not there.
  deviceUnavailable,

  /// Anything else.
  failed,
}

/// Capture could not start.
class CaptureException implements Exception {
  /// Creates a [CaptureException].
  const CaptureException(this.kind);

  /// Why.
  final CaptureFailureKind kind;

  @override
  String toString() => 'CaptureException(${kind.name})';
}

/// What an open capture reports.
@immutable
sealed class CaptureEvent {
  const CaptureEvent();
}

/// A chunk of PCM16 mono 16 kHz audio, as the platform produced it.
class CaptureData extends CaptureEvent {
  /// Creates a [CaptureData].
  const CaptureData(this.pcm16);

  /// The bytes.
  final Uint8List pcm16;
}

/// The system took the microphone (BR6.4). The capture is over.
class CaptureInterrupted extends CaptureEvent {
  /// Creates a [CaptureInterrupted].
  const CaptureInterrupted();
}

/// The capture broke. It is over.
class CaptureFailed extends CaptureEvent {
  /// Creates a [CaptureFailed].
  const CaptureFailed(this.kind);

  /// Why.
  final CaptureFailureKind kind;
}

/// An input device that can be chosen.
@immutable
class CaptureDevice {
  /// Creates a [CaptureDevice].
  const CaptureDevice({required this.id, required this.name});

  /// The platform's identifier.
  final String id;

  /// The name shown to the user.
  final String name;
}

/// One open microphone.
abstract interface class PcmCapture {
  /// Audio, then at most one interruption or failure.
  Stream<CaptureEvent> get events;

  /// Releases the microphone (BR6.3). Safe to call twice.
  Future<void> close();
}

/// Microphone audio. Nothing is written to disk (BR6.1).
abstract interface class PcmCaptureService {
  /// Whether a second input device can be open at the same time.
  bool get canOpenSeveralInputs;

  /// The input devices that can be chosen.
  Future<List<CaptureDevice>> devices();

  /// Opens [deviceId], or the system default input.
  ///
  /// Throws [CaptureException].
  Future<PcmCapture> open({String? deviceId});
}
