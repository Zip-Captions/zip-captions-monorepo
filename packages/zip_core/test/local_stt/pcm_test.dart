import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/audio/pcm16_converter.dart';

import '../helpers/pbt.dart';

class _Chunks {
  _Chunks(this.whole, this.chunks);

  final Uint8List whole;
  final List<Uint8List> chunks;
}

/// Random bytes cut anywhere, half the chunks as views into a larger buffer.
_Chunks _chunks(Random r) {
  final whole = Uint8List.fromList(
    List.generate(r.nextInt(200), (_) => r.nextInt(256)),
  );
  final chunks = <Uint8List>[];
  var start = 0;
  while (start < whole.length) {
    final end = min(whole.length, start + r.nextInt(17));
    final part = whole.sublist(start, end);
    if (r.nextBool()) {
      final offset = 1 + r.nextInt(5);
      final larger = Uint8List(offset + part.length + 3)
        ..setRange(offset, offset + part.length, part);
      chunks.add(Uint8List.sublistView(larger, offset, offset + part.length));
    } else {
      chunks.add(part);
    }
    start = end;
  }
  return _Chunks(whole, chunks);
}

void main() {
  const Glados<_Chunks>(_chunks).test(
    'TP-7: converting in chunks equals converting the whole',
    (input) {
      final converter = Pcm16Converter();
      final inChunks = [
        for (final chunk in input.chunks) ...converter.convert(chunk),
      ];

      final data = ByteData.sublistView(input.whole);
      expect(inChunks, [
        for (var i = 0; i + 1 < input.whole.length; i += 2)
          data.getInt16(i, Endian.little) / 32768,
      ]);
    },
  );

  test('BR6.2: samples are the signed value over 32768', () {
    final samples = Pcm16Converter().convert(
      Uint8List.fromList([0x00, 0x80, 0xff, 0x7f, 0x00, 0x00]),
    );

    expect(samples, [-1.0, closeTo(32767 / 32768, 1e-9), 0.0]);
  });

  test('reset forgets a carried byte', () {
    final converter = Pcm16Converter()
      ..convert(Uint8List.fromList([1]))
      ..reset();

    expect(converter.convert(Uint8List.fromList([0, 0])), [0.0]);
  });
}
