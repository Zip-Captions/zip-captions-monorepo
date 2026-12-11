import 'dart:typed_data';

/// Converts little-endian 16-bit PCM chunks to float samples (BR6.2).
///
/// A chunk may be a view into a larger buffer and may end half way through a
/// sample; the odd byte is kept for the next chunk.
class Pcm16Converter {
  int? _carried;

  /// The samples completed by [chunk], each the 16-bit value over 32768.
  Float32List convert(Uint8List chunk) {
    final carried = _carried;
    final Uint8List bytes;
    if (carried == null) {
      bytes = chunk;
    } else {
      bytes = Uint8List(chunk.length + 1)
        ..[0] = carried
        ..setRange(1, chunk.length + 1, chunk);
    }
    _carried = bytes.length.isOdd ? bytes.last : null;
    final data = ByteData.sublistView(bytes);
    final samples = Float32List(bytes.length ~/ 2);
    for (var i = 0; i < samples.length; i++) {
      samples[i] = data.getInt16(i * 2, Endian.little) / 32768;
    }
    return samples;
  }

  /// Forgets a carried byte, for a new capture.
  void reset() => _carried = null;
}
