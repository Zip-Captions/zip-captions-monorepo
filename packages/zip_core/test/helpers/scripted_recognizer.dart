import 'dart:typed_data';

import 'package:zip_core/src/stt/adapters/online_recognizer_adapter.dart';

/// A recognition stream of [ScriptedRecognizer].
class ScriptedStream {
  String text = '';
  bool endpoint = false;
  bool ready = false;
  bool inputFinished = false;
  bool disposed = false;
  String? language;

  /// Sample counts, in the order accepted.
  final List<int> accepted = [];
}

/// A recogniser driven by the audio itself. A first sample `n > 0` sets the
/// text to `wn`, `n < 0` empties it, and 0 leaves it; a second sample of 1
/// ends the utterance.
class ScriptedRecognizer implements OnlineRecognizerAdapter {
  ScriptedRecognizer({this.scale = 1});

  /// Turns a sample back into its code; 32768 when the audio came as PCM16.
  final double scale;

  final List<ScriptedStream> streams = [];
  bool disposed = false;

  /// Makes the next decode throw.
  bool failDecode = false;

  /// A chunk of [length] samples that scripts [code] and [endpoint].
  static Float32List chunk(
    int code, {
    bool endpoint = false,
    int length = 1600,
  }) => Float32List(length)
    ..[0] = code.toDouble()
    ..[1] = endpoint ? 1 : 0;

  @override
  Object createStream() {
    final stream = ScriptedStream();
    streams.add(stream);
    return stream;
  }

  @override
  void setLanguage(Object stream, String languageTag) =>
      (stream as ScriptedStream).language = languageTag;

  @override
  void acceptWaveform(
    Object stream, {
    required int sampleRate,
    required Float32List samples,
  }) {
    final s = stream as ScriptedStream;
    assert(!s.inputFinished && !s.disposed, 'audio after the end');
    s.accepted.add(samples.length);
    s.ready = true;
    if (samples.isEmpty) return;
    final code = (samples[0] * scale).round();
    if (code > 0) s.text = 'w$code';
    if (code < 0) s.text = '';
    if (samples.length > 1 && (samples[1] * scale).round() == 1) {
      s.endpoint = true;
    }
  }

  @override
  bool isReady(Object stream) => (stream as ScriptedStream).ready;

  @override
  void decode(Object stream) {
    if (failDecode) throw StateError('decode');
    (stream as ScriptedStream).ready = false;
  }

  @override
  String getResult(Object stream) => (stream as ScriptedStream).text;

  @override
  bool isEndpoint(Object stream) => (stream as ScriptedStream).endpoint;

  @override
  void reset(Object stream) {
    (stream as ScriptedStream)
      ..text = ''
      ..endpoint = false;
  }

  @override
  void inputFinished(Object stream) =>
      (stream as ScriptedStream).inputFinished = true;

  @override
  void disposeStream(Object stream) =>
      (stream as ScriptedStream).disposed = true;

  @override
  void dispose() => disposed = true;
}
