import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/host/host_messages.dart';
import 'package:zip_core/src/local_stt/host/isolate_recogniser_client.dart';
import 'package:zip_core/src/local_stt/host/recogniser_client.dart';
import 'package:zip_core/src/stt/adapters/online_recognizer_adapter.dart';

import '../helpers/scripted_recognizer.dart';

OnlineRecognizerAdapter _scripted(RecogniserModel model) =>
    ScriptedRecognizer(scale: 32768);

OnlineRecognizerAdapter _failsToLoad(RecogniserModel model) =>
    throw StateError('load');

class _CrashingRecognizer extends ScriptedRecognizer {
  _CrashingRecognizer() : super(scale: 32768);

  @override
  void disposeStream(Object stream) => throw StateError('crash');
}

OnlineRecognizerAdapter _crashes(RecogniserModel model) =>
    _CrashingRecognizer();

const _model = RecogniserModel(
  modelId: 'm',
  encoder: 'e',
  decoder: 'd',
  joiner: 'j',
  tokens: 't',
);

/// 0.1 s of PCM16 whose first sample is [code].
Uint8List _pcm(int code) {
  final bytes = ByteData(3200)..setInt16(0, code, Endian.little);
  return bytes.buffer.asUint8List();
}

void main() {
  test('results come back from the isolate, then finish completes', () async {
    final client = IsolateRecogniserClient(factory: _scripted);
    final handle = await client.acquire(_model);
    final stream = handle.openStream('en-US');
    final replies = <HostReply>[];
    stream.replies.listen(replies.add);

    stream
      ..feed(_pcm(1))
      ..feed(_pcm(2));
    await stream.finish();

    expect(
      [for (final r in replies.whereType<HostResult>()) (r.text, r.isFinal)],
      [('w1', false), ('w2', false), ('w2', true)],
    );
    await handle.release();
  });

  test('an odd byte is carried to the next block', () async {
    final client = IsolateRecogniserClient(factory: _scripted);
    final handle = await client.acquire(_model);
    final stream = handle.openStream('en-US');
    final results = stream.replies
        .where((r) => r is HostResult)
        .cast<HostResult>()
        .map((r) => r.text)
        .toList();
    final first = _pcm(3);

    stream
      ..feed(Uint8List.sublistView(first, 0, 1))
      ..feed(Uint8List.sublistView(first, 1));
    await stream.finish();

    expect((await results).first, 'w3');
    await handle.release();
  });

  test(
    'BR11.5: the recogniser is shared and freed with its last user',
    () async {
      final client = IsolateRecogniserClient(factory: _scripted);

      final first = await client.acquire(_model);
      final second = await client.acquire(_model);
      await first.release();
      await first.release();
      expect(client.isRunning, isTrue);

      await second.release();
      expect(client.isRunning, isFalse);
    },
  );

  test('a load failure is reported and nothing keeps running', () async {
    final client = IsolateRecogniserClient(factory: _failsToLoad);

    await expectLater(
      client.acquire(_model),
      throwsA(isA<RecogniserLoadException>()),
    );
    expect(client.isRunning, isFalse);
  });

  test('another model is refused while one is in use', () async {
    final client = IsolateRecogniserClient(factory: _scripted);
    final handle = await client.acquire(_model);

    await expectLater(
      client.acquire(
        const RecogniserModel(
          modelId: 'other',
          encoder: 'e',
          decoder: 'd',
          joiner: 'j',
          tokens: 't',
        ),
      ),
      throwsA(isA<RecogniserLoadException>()),
    );
    await handle.release();
  });

  test('a dead isolate is a lasting error on every stream', () async {
    final client = IsolateRecogniserClient(factory: _crashes);
    final handle = await client.acquire(_model);
    final closed = handle.openStream('en-US');
    final errors = Future.wait([
      for (final s in [
        handle.openStream('en-US'),
        handle.openStream('en-US'),
      ])
        s.replies.firstWhere((r) => r is HostStreamError),
    ]);

    // The scripted recogniser throws when a stream is released.
    closed.close();
    expect(await closed.replies.toList(), isEmpty);

    for (final error in await errors) {
      expect((error as HostStreamError).kind, StreamErrorKind.hostFailed);
    }
    expect(client.isRunning, isFalse);
    await handle.release();
  });
}
