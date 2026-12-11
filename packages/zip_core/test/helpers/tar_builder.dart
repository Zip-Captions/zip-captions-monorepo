import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';

/// One raw entry of a test archive, with full control over the header.
class TarEntry {
  TarEntry(this.name, {this.type = '0', List<int>? content, this.prefix = ''})
    : content = content ?? const [];

  TarEntry.text(String name, String text)
    : this(name, content: utf8.encode(text));

  TarEntry.directory(String name) : this(name, type: '5');

  final String name;
  final String type;
  final String prefix;
  final List<int> content;

  @override
  String toString() => 'TarEntry($type, $prefix|$name, ${content.length})';
}

/// The bytes of a ustar archive holding [entries].
Uint8List buildTar(List<TarEntry> entries) {
  final out = BytesBuilder();
  for (final entry in entries) {
    final header = Uint8List(512);
    void put(int offset, int length, String value) {
      final bytes = utf8.encode(value);
      header.setRange(
        offset,
        offset + (bytes.length < length ? bytes.length : length),
        bytes,
      );
    }

    String octal(int value, int width) =>
        value.toRadixString(8).padLeft(width, '0');

    put(0, 100, entry.name);
    put(100, 8, '0000644');
    put(124, 12, octal(entry.content.length, 11));
    put(136, 12, octal(0, 11));
    put(148, 8, '        ');
    put(156, 1, entry.type);
    put(257, 6, 'ustar');
    put(263, 2, '00');
    put(345, 155, entry.prefix);
    final sum = header.fold<int>(0, (a, b) => a + b);
    put(148, 8, '${octal(sum, 6)}\u0000 ');
    out
      ..add(header)
      ..add(entry.content)
      ..add(Uint8List((512 - entry.content.length % 512) % 512));
  }
  out.add(Uint8List(1024));
  return out.toBytes();
}

/// Writes [entries] as a `.tar.bz2` file at [path].
File writeTarBz2(String path, List<TarEntry> entries) =>
    File(path)..writeAsBytesSync(BZip2Encoder().encode(buildTar(entries)));
