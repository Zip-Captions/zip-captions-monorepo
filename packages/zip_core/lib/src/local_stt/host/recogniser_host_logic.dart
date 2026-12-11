import 'dart:collection';
import 'dart:typed_data';

import 'package:zip_core/src/local_stt/host/host_messages.dart';
import 'package:zip_core/src/local_stt/host/segment_break.dart';
import 'package:zip_core/src/local_stt/local_stt_constants.dart';
import 'package:zip_core/src/stt/adapters/online_recognizer_adapter.dart';

class _Stream {
  _Stream(this.native);

  final Object native;
  final Queue<Float32List> queue = Queue();
  int queued = 0;
  bool behind = false;
  String sent = '';

  /// The start of the utterance already delivered as final segments (BR11.9).
  String committed = '';

  /// What of the utterance [text] is still to be delivered. The recogniser only
  /// appends, so the committed part stays at the front.
  String pending(String text) => text.length <= committed.length
      ? ''
      : text.substring(committed.length).trimLeft();
}

/// One recogniser and its streams, with no isolate or timer of its own.
///
/// [feed] queues audio and [processNext] decodes one block, so decoding is
/// driven only by audio and streams take turns.
class RecogniserHostLogic {
  /// Creates a [RecogniserHostLogic] sending replies to `emit`.
  RecogniserHostLogic(this._recognizer, this._emit);

  final OnlineRecognizerAdapter _recognizer;
  final void Function(HostReply) _emit;

  /// In turn order: the stream served last is at the end.
  final LinkedHashMap<int, _Stream> _streams = LinkedHashMap();

  static int _samples(double seconds) => (seconds * localSampleRate).round();

  static final int _maxQueued = _samples(maxBehindSeconds);

  /// Opens a stream in [languageTag] and primes it with silence (BR10.1).
  void openStream(int streamId, String languageTag) {
    if (_streams.length >= maxBroadcastInputs) {
      _emit(HostStreamError(streamId, StreamErrorKind.tooManyStreams));
      return;
    }
    _guard(streamId, () {
      final native = _recognizer.createStream();
      final stream = _streams[streamId] = _Stream(native);
      _recognizer.setLanguage(native, languageTag);
      _accept(streamId, stream, Float32List(_samples(leadInSeconds)));
    });
  }

  /// Queues [samples]. More than the limit drops the oldest (BR11.5).
  void feed(int streamId, Float32List samples) {
    final stream = _streams[streamId];
    if (stream == null || samples.isEmpty) return;
    stream.queue.add(samples);
    stream.queued += samples.length;
    var dropped = 0;
    while (stream.queued > _maxQueued && stream.queue.length > 1) {
      final oldest = stream.queue.removeFirst();
      stream.queued -= oldest.length;
      dropped += oldest.length;
    }
    if (dropped > 0 && !stream.behind) {
      stream.behind = true;
      _emit(HostBehind(streamId, dropped / localSampleRate));
    }
  }

  /// Decodes the next queued block. Returns whether more is waiting.
  bool processNext() {
    for (final entry in _streams.entries) {
      if (entry.value.queue.isEmpty) continue;
      final streamId = entry.key;
      final stream = entry.value;
      // To the back of the line.
      _streams
        ..remove(streamId)
        ..[streamId] = stream;
      _guard(streamId, () => _step(streamId, stream));
      break;
    }
    return _streams.values.any((stream) => stream.queue.isNotEmpty);
  }

  /// Decodes the rest and a silent tail, sends the pending text as final and
  /// releases the stream (BR11.3).
  void finishStream(int streamId) {
    final stream = _streams[streamId];
    if (stream == null) {
      _emit(HostStreamFinished(streamId));
      return;
    }
    _guard(streamId, () {
      while (stream.queue.isNotEmpty) {
        _step(streamId, stream);
      }
      _recognizer
        ..acceptWaveform(
          stream.native,
          sampleRate: localSampleRate,
          samples: Float32List(_samples(tailSeconds)),
        )
        ..inputFinished(stream.native);
      _decode(stream);
      final text = stream.pending(
        _recognizer.getResult(stream.native).trim(),
      );
      if (text.isNotEmpty) {
        _emit(HostResult(streamId, text, isFinal: true));
      }
      closeStream(streamId);
    });
    _emit(HostStreamFinished(streamId));
  }

  /// Releases a stream, discarding anything not yet decoded.
  void closeStream(int streamId) {
    final stream = _streams.remove(streamId);
    if (stream != null) _recognizer.disposeStream(stream.native);
  }

  /// Releases every stream and the recogniser.
  void dispose() {
    _streams.keys.toList().forEach(closeStream);
    _recognizer.dispose();
  }

  void _step(int streamId, _Stream stream) {
    final samples = stream.queue.removeFirst();
    stream.queued -= samples.length;
    _accept(streamId, stream, samples);
    if (stream.behind && stream.queue.isEmpty) {
      stream.behind = false;
      _emit(HostCaughtUp(streamId));
    }
  }

  void _accept(int streamId, _Stream stream, Float32List samples) {
    _recognizer.acceptWaveform(
      stream.native,
      sampleRate: localSampleRate,
      samples: samples,
    );
    _decode(stream);
    final full = _recognizer.getResult(stream.native).trim();
    var text = stream.pending(full);
    for (var end = segmentBreak(text); end != null; end = segmentBreak(text)) {
      _emit(
        HostResult(streamId, text.substring(0, end).trimRight(), isFinal: true),
      );
      final rest = text.substring(end).trimLeft();
      stream
        ..committed = full.substring(0, full.length - rest.length)
        ..sent = '';
      text = rest;
    }
    if (_recognizer.isEndpoint(stream.native)) {
      if (text.isNotEmpty) {
        _emit(HostResult(streamId, text, isFinal: true));
      }
      _recognizer.reset(stream.native);
      stream
        ..committed = ''
        ..sent = '';
    } else if (text.isNotEmpty && text != stream.sent) {
      stream.sent = text;
      _emit(HostResult(streamId, text, isFinal: false));
    }
  }

  void _decode(_Stream stream) {
    while (_recognizer.isReady(stream.native)) {
      _recognizer.decode(stream.native);
    }
  }

  /// Ends the stream if the engine throws.
  void _guard(int streamId, void Function() action) {
    try {
      action();
    } on Object {
      // The error may quote recognised text, so none of it is kept.
      closeStream(streamId);
      _emit(HostStreamError(streamId, StreamErrorKind.decodeFailed));
    }
  }
}
