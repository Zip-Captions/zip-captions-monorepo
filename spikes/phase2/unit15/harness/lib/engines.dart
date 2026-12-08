// Unit 15 spike harness (throwaway, never merged): the two engines, run in
// a background isolate at real-time pace. Returns metrics plus the
// hypothesis text of a public test podcast (no user speech is involved).
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:sherpa_onnx/sherpa_onnx.dart' as sherpa;

const chunkMs = 500;
const sampleRate = 16000;

class RunSpec {
  RunSpec({
    required this.engine,
    required this.clipId,
    required this.wavPath,
    required this.language,
    required this.modelDir,
    required this.whistlePath,
    required this.threads,
  });
  final String engine; // 'nemotron' or 'whistle'
  final String clipId;
  final String wavPath;
  final String language; // Nemotron tag (en-US, fr-CA); Whistle uses the prefix
  final String modelDir;
  final String whistlePath;
  final int threads;
}

Float32List readWav(String path) {
  final b = File(path).readAsBytesSync();
  final bd = ByteData.sublistView(b);
  var p = 12;
  while (p + 8 <= b.length) {
    final id = String.fromCharCodes(b.sublist(p, p + 4));
    final len = bd.getUint32(p + 4, Endian.little);
    if (id == 'fmt ') {
      final ch = bd.getUint16(p + 10, Endian.little);
      final rate = bd.getUint32(p + 12, Endian.little);
      final bits = bd.getUint16(p + 22, Endian.little);
      if (ch != 1 || rate != sampleRate || bits != 16) {
        throw StateError('need 16 kHz mono PCM16');
      }
    } else if (id == 'data') {
      final n = len ~/ 2;
      final out = Float32List(n);
      for (var i = 0; i < n; i++) {
        out[i] = bd.getInt16(p + 8 + 2 * i, Endian.little) / 32768.0;
      }
      return out;
    }
    p += 8 + len + (len & 1);
  }
  throw StateError('no data chunk');
}

/// Paces chunk feeding to the wall clock and collects common metrics.
class Pacer {
  final sw = Stopwatch()..start();
  final decodeMs = <double>[];
  final lagsMs = <double>[];
  final rssMb = <int>[];
  double maxLateMs = 0;
  int _lastRssAt = -1000;

  /// Waits until chunk [i] would have arrived live.
  void waitFor(int i) {
    final due = i * chunkMs;
    final now = sw.elapsedMilliseconds;
    if (now < due) {
      sleep(Duration(milliseconds: due - now));
    } else if (now - due > maxLateMs) {
      maxLateMs = (now - due).toDouble();
    }
  }

  /// Wall-clock seconds since the session started.
  double get nowS => sw.elapsedMicroseconds / 1e6;

  void sampleRss() {
    final now = sw.elapsedMilliseconds;
    if (now - _lastRssAt >= 1000) {
      rssMb.add(ProcessInfo.currentRss ~/ (1 << 20));
      _lastRssAt = now;
    }
  }

  Map<String, Object?> summary(int samples) {
    final d = [...decodeMs]..sort();
    final l = [...lagsMs]..sort();
    double pct(List<double> v, double q) => v.isEmpty ? -1 : v[(v.length * q).floor().clamp(0, v.length - 1)];
    return {
      'audio_s': samples / sampleRate,
      'wall_s': nowS,
      'decode_ms_mean': d.isEmpty ? -1 : d.reduce((a, b) => a + b) / d.length,
      'decode_ms_p90': pct(d, 0.9),
      'decode_ms_max': d.isEmpty ? -1 : d.last,
      'rtf': d.isEmpty ? -1 : d.reduce((a, b) => a + b) / 1000 / (samples / sampleRate),
      'lag_ms_median': pct(l, 0.5),
      'lag_ms_p90': pct(l, 0.9),
      'lag_ms_max': l.isEmpty ? -1 : l.last,
      'lag_count': l.length,
      'max_late_ms': maxLateMs,
      'rss_mb_peak': rssMb.isEmpty ? -1 : rssMb.reduce((a, b) => a > b ? a : b),
      'rss_mb_series': rssMb,
      'max_rss_mb': ProcessInfo.maxRss ~/ (1 << 20),
    };
  }
}

/// Lag here is wall-clock: (when the text appeared) - (when the word's
/// audio ended, had it been spoken live). It includes decode time and any
/// backlog, which is what a viewer experiences.
Map<String, Object?> runNemotron(RunSpec s) {
  sherpa.initBindings();
  final pcm = readWav(s.wavPath);
  final load = Stopwatch()..start();
  final rec = sherpa.OnlineRecognizer(sherpa.OnlineRecognizerConfig(
    model: sherpa.OnlineModelConfig(
      transducer: sherpa.OnlineTransducerModelConfig(
        encoder: '${s.modelDir}/encoder.int8.onnx',
        decoder: '${s.modelDir}/decoder.int8.onnx',
        joiner: '${s.modelDir}/joiner.int8.onnx',
      ),
      tokens: '${s.modelDir}/tokens.txt',
      numThreads: s.threads,
      debug: false,
    ),
  ));
  final loadMs = load.elapsedMilliseconds;
  final stream = rec.createStream();
  stream.setOption(key: 'language', value: s.language);

  final pacer = Pacer();
  final finals = <String>[];
  var seen = 0;
  var segmentOffset = 0.0;
  final chunk = sampleRate * chunkMs ~/ 1000;
  final total = pcm.length + sampleRate * 1120 ~/ 1000; // tail padding
  for (var i = 0, off = 0; off < total; i++, off += chunk) {
    pacer.waitFor(i);
    final part = off < pcm.length
        ? Float32List.sublistView(pcm, off, (off + chunk).clamp(0, pcm.length))
        : Float32List(chunk);
    stream.acceptWaveform(samples: part, sampleRate: sampleRate);
    final t = Stopwatch()..start();
    while (rec.isReady(stream)) {
      rec.decode(stream);
    }
    pacer.decodeMs.add(t.elapsedMicroseconds / 1000);
    final r = rec.getResult(stream);
    for (final ts in r.timestamps.skip(seen)) {
      pacer.lagsMs.add((pacer.nowS - (segmentOffset + ts)) * 1000);
    }
    seen = r.timestamps.length;
    if (rec.isEndpoint(stream)) {
      if (r.text.trim().isNotEmpty) finals.add(r.text.trim());
      segmentOffset = (off + chunk) / sampleRate;
      rec.reset(stream);
      seen = 0;
    }
    pacer.sampleRss();
  }
  final last = rec.getResult(stream).text.trim();
  if (last.isNotEmpty) finals.add(last);
  stream.free();
  rec.free();
  return {
    ...pacer.summary(pcm.length),
    'load_ms': loadMs,
    'threads': s.threads,
    'language': s.language,
    'finals': finals.length,
    'hypothesis': finals.join(' '),
  };
}

// --- Whistle through the Cactus C API (cactus.h, 4.0.0) ---------------------

typedef _LoadC = Int32 Function(Pointer<Uint8>, Uint64);
typedef _LoadD = int Function(Pointer<Uint8>, int);
typedef _ResetC = Void Function();
typedef _ResetD = void Function();
typedef _ProcessC = Int32 Function(Pointer<Float>, Int32, Pointer<Utf8>, Pointer<Utf8>, Pointer<Utf8>, Int32);
typedef _ProcessD = int Function(Pointer<Float>, int, Pointer<Utf8>, Pointer<Utf8>, Pointer<Utf8>, int);
typedef _StopC = Int32 Function(Pointer<Utf8>, Int32);
typedef _StopD = int Function(Pointer<Utf8>, int);
typedef _ErrC = Pointer<Utf8> Function();

DynamicLibrary _cactus() => Platform.isAndroid ? DynamicLibrary.open('libcactus.so') : DynamicLibrary.process();

Map<String, Object?> runWhistle(RunSpec s) {
  final lib = _cactus();
  final load = lib.lookupFunction<_LoadC, _LoadD>('cactus_load');
  final reset = lib.lookupFunction<_ResetC, _ResetD>('cactus_reset');
  final process = lib.lookupFunction<_ProcessC, _ProcessD>('cactus_stream_transcribe_process');
  final stop = lib.lookupFunction<_StopC, _StopD>('cactus_stream_transcribe_stop');
  final lastError = lib.lookupFunction<_ErrC, _ErrC>('cactus_last_error');

  final pcm = readWav(s.wavPath);
  final model = File(s.whistlePath).readAsBytesSync();
  final modelPtr = malloc<Uint8>(model.length); // kept for the process lifetime
  modelPtr.asTypedList(model.length).setAll(0, model);
  final loadSw = Stopwatch()..start();
  final rc = load(modelPtr, model.length);
  if (rc < 0) throw StateError('cactus_load: ${lastError().toDartString()}');
  final loadMs = loadSw.elapsedMilliseconds;
  reset();

  final lang = s.language.split('-').first.toNativeUtf8();
  final keywords = ''.toNativeUtf8();
  const outCap = 1 << 16;
  final out = malloc<Uint8>(outCap).cast<Utf8>();
  final chunk = sampleRate * chunkMs ~/ 1000;
  final buf = malloc<Float>(chunk);
  final pacer = Pacer();
  final committed = <String>[];
  for (var i = 0, off = 0; off < pcm.length; i++, off += chunk) {
    pacer.waitFor(i);
    final n = (off + chunk).clamp(0, pcm.length) - off;
    buf.asTypedList(n).setAll(0, Float32List.sublistView(pcm, off, off + n));
    final t = Stopwatch()..start();
    final r = process(buf, n, lang, keywords, out, outCap);
    pacer.decodeMs.add(t.elapsedMicroseconds / 1000);
    if (r < 0) throw StateError('stream: ${lastError().toDartString()}');
    final j = jsonDecode(out.toDartString()) as Map<String, dynamic>;
    final text = (j['text'] as String? ?? '').trim();
    if (text.isNotEmpty) committed.add(text);
    for (final w in (j['words'] as List? ?? const [])) {
      pacer.lagsMs.add((pacer.nowS - (w['end'] as num).toDouble()) * 1000);
    }
    pacer.sampleRss();
  }
  stop(out, outCap);
  final tail = (jsonDecode(out.toDartString())['text'] as String? ?? '').trim();
  if (tail.isNotEmpty) committed.add(tail);
  malloc
    ..free(lang)
    ..free(keywords)
    ..free(out)
    ..free(buf);
  return {
    ...pacer.summary(pcm.length),
    'load_ms': loadMs,
    'language': s.language.split('-').first,
    'hypothesis': committed.join(' '),
  };
}

Map<String, Object?> runEngine(RunSpec s) => s.engine == 'nemotron' ? runNemotron(s) : runWhistle(s);
