import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/host/host_messages.dart';
import 'package:zip_core/src/local_stt/host/recogniser_host_logic.dart';

import '../helpers/pbt.dart';
import '../helpers/scripted_recognizer.dart';

const Float32List Function(int, {bool endpoint, int length}) _chunk =
    ScriptedRecognizer.chunk;

/// One chunk: the text it scripts and whether it ends the utterance.
typedef _Step = (int code, bool endpoint);

List<_Step> _steps(Random r) => List.generate(
  r.nextInt(30),
  (_) => (r.nextInt(5) - 1, r.nextInt(6) == 0),
);

/// The results the rules call for, computed apart from the host.
List<(String, bool)> _oracle(List<_Step> steps) {
  final results = <(String, bool)>[];
  var text = '';
  var sent = '';
  for (final (code, endpoint) in steps) {
    if (code > 0) text = 'w$code';
    if (code < 0) text = '';
    if (endpoint) {
      if (text.isNotEmpty) results.add((text, true));
      text = '';
      sent = '';
    } else if (text.isNotEmpty && text != sent) {
      results.add((text, false));
      sent = text;
    }
  }
  if (text.isNotEmpty) results.add((text, true));
  return results;
}

void main() {
  late ScriptedRecognizer recognizer;
  late List<HostReply> replies;
  late RecogniserHostLogic host;

  void reset() {
    recognizer = ScriptedRecognizer();
    replies = [];
    host = RecogniserHostLogic(recognizer, replies.add);
  }

  setUp(reset);

  void drain() {
    while (host.processNext()) {}
  }

  List<(String, bool)> results([int streamId = 1]) => [
    for (final reply in replies.whereType<HostResult>())
      if (reply.streamId == streamId) (reply.text, reply.isFinal),
  ];

  /// Makes [text] the recogniser's whole utterance and decodes one chunk.
  void hear(String text, {bool endpoint = false}) {
    recognizer.streams.single.text = text;
    host.feed(1, _chunk(0, endpoint: endpoint));
    drain();
  }

  test('BR11.9: a finished sentence is final before the utterance ends', () {
    host.openStream(1, 'en-US');
    hear('One is done.');
    hear('One is done. Two');
    hear('One is done. Two is done. Three');
    hear('One is done. Two is done. Three too.', endpoint: true);

    expect(results(), [
      ('One is done.', false),
      ('One is done.', true),
      ('Two', false),
      ('Two is done.', true),
      ('Three', false),
      ('Three too.', true),
    ]);

    // The next utterance starts from nothing.
    hear('Four');
    expect(results().last, ('Four', false));
  });

  test('BR11.9: several sentences in one step, then an endpoint with nothing '
      'left', () {
    host.openStream(1, 'en-US');
    hear('One. Two. Three');
    expect(results(), [('One.', true), ('Two.', true), ('Three', false)]);

    hear('One. Two. Three.', endpoint: true);
    hear('Four');
    expect(results().skip(3), [('Three.', true), ('Four', false)]);
  });

  test('BR11.9: stopping delivers only what is not yet final', () {
    host.openStream(1, 'en-US');
    hear('One. Two');
    host.finishStream(1);

    expect(results(), [('One.', true), ('Two', false), ('Two', true)]);
  });

  const Glados<List<_Step>>(_steps).test(
    'TP-8: only changed text is sent and endpoints end utterances',
    (steps) {
      reset();
      host.openStream(1, 'en-US');
      for (final (code, endpoint) in steps) {
        host.feed(1, _chunk(code, endpoint: endpoint));
        drain();
      }
      host.finishStream(1);

      expect(results(), _oracle(steps), reason: '$steps');
      expect(replies.last, isA<HostStreamFinished>());
    },
  );

  test('BR7.2 and BR10.1: the language is set, then silence is fed', () {
    host.openStream(1, 'fr-FR');

    final stream = recognizer.streams.single;
    expect(stream.language, 'fr-FR');
    expect(stream.accepted, [8000]);
    expect(results(), isEmpty);
  });

  test('BR11.3: finishing decodes what is queued, then a silent tail', () {
    host
      ..openStream(1, 'en-US')
      ..feed(1, _chunk(1))
      ..finishStream(1);

    final stream = recognizer.streams.single;
    expect(stream.accepted, [8000, 1600, 17920]);
    expect(stream.inputFinished, isTrue);
    expect(stream.disposed, isTrue);
    expect(results().last, ('w1', true));
  });

  test('BR12.1: a fifth stream is refused', () {
    for (var id = 1; id <= 5; id++) {
      host.openStream(id, 'en-US');
    }

    final errors = replies.whereType<HostStreamError>().toList();
    expect(errors.single.streamId, 5);
    expect(errors.single.kind, StreamErrorKind.tooManyStreams);
    expect(recognizer.streams, hasLength(4));
  });

  test('a closed stream frees its place', () {
    for (var id = 1; id <= 4; id++) {
      host.openStream(id, 'en-US');
    }
    host
      ..closeStream(2)
      ..openStream(5, 'en-US');

    expect(replies.whereType<HostStreamError>(), isEmpty);
    expect(recognizer.streams[1].disposed, isTrue);
  });

  test('streams are served in turn, one block each', () {
    host
      ..openStream(1, 'en-US')
      ..openStream(2, 'en-US');
    for (var i = 1; i <= 3; i++) {
      host
        ..feed(1, _chunk(i))
        ..feed(2, _chunk(i));
    }

    drain();

    expect(
      [for (final r in replies.whereType<HostResult>()) r.streamId],
      [1, 2, 1, 2, 1, 2],
    );
  });

  test('BR11.5: over 5 s queued drops the oldest and says so once', () {
    host.openStream(1, 'en-US');
    // 70 chunks of 0.1 s, never decoded in between.
    for (var i = 1; i <= 70; i++) {
      host.feed(1, _chunk(i));
    }

    expect(replies.whereType<HostBehind>().single.streamId, 1);
    expect(replies.whereType<HostBehind>().single.seconds, closeTo(0.1, 1e-9));

    drain();

    // 50 chunks of 0.1 s are kept, the newest ones.
    expect(recognizer.streams.single.accepted.length, 1 + 50);
    expect(results().first, ('w21', false));
    expect(replies.whereType<HostCaughtUp>().single.streamId, 1);
  });

  test('a decode failure ends that stream only', () {
    host
      ..openStream(1, 'en-US')
      ..openStream(2, 'en-US');
    recognizer.failDecode = true;
    host
      ..feed(1, _chunk(1))
      ..processNext();
    recognizer.failDecode = false;
    host.feed(2, _chunk(2));
    drain();

    final error = replies.whereType<HostStreamError>().single;
    expect(error.streamId, 1);
    expect(error.kind, StreamErrorKind.decodeFailed);
    expect(results(2), [('w2', false)]);
  });

  test('audio for an unknown stream is ignored', () {
    host.feed(9, Float32List(10));

    expect(host.processNext(), isFalse);
    expect(replies, isEmpty);
  });

  test('dispose frees every stream and the recogniser', () {
    host
      ..openStream(1, 'en-US')
      ..dispose();

    expect(recognizer.streams.single.disposed, isTrue);
    expect(recognizer.disposed, isTrue);
  });
}
