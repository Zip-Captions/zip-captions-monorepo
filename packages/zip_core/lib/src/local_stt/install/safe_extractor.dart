import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:crypto/crypto.dart';
import 'package:zip_core/src/local_stt/install/install_manifest.dart';

export 'package:zip_core/src/local_stt/install/install_manifest.dart'
    show ExtractedFile;

/// Why an archive could not be unpacked.
enum ExtractionFailure {
  /// The archive is damaged or holds something that is not allowed.
  unsafeArchive,

  /// The disk filled up.
  notEnoughStorage,
}

/// Unpacking failed; nothing about the entry is carried (BR5.5).
class ExtractionException implements Exception {
  /// Creates an [ExtractionException].
  const ExtractionException(this.failure);

  /// What went wrong.
  final ExtractionFailure failure;

  @override
  String toString() => 'ExtractionException(${failure.name})';
}

const int _blockSize = 1024 * 1024;
const int _headerSize = 512;
const int _maxEntries = 256;

const ExtractionException _unsafe = ExtractionException(
  ExtractionFailure.unsafeArchive,
);

/// Whether [path] is a plain relative path that stays below its base.
bool isSafeRelativePath(String path) {
  if (path.contains(r'\') || path.contains(':') || path.contains('\u0000')) {
    return false;
  }
  return path
      .split('/')
      .every((part) => part.isNotEmpty && part != '.' && part != '..');
}

/// Whether [error] means the disk is full (POSIX 28, Windows 112 and 39).
bool isDiskFull(FileSystemException error) {
  final code = error.osError?.errorCode;
  return Platform.isWindows ? code == 112 || code == 39 : code == 28;
}

/// Unpacks a `.tar.bz2` into [outputPath] (BR4.6, SEC-04).
///
/// The bzip2 layer is streamed to [tarPath], which is removed afterwards;
/// entries are then copied in 1 MiB blocks and hashed as they are written.
/// Only regular files and directories are accepted, and no more than
/// [maxBytes] of file content. Blocking: run it off the UI isolate.
List<ExtractedFile> extractModelArchive({
  required String archivePath,
  required String tarPath,
  required String outputPath,
  required int maxBytes,
}) {
  try {
    _decompress(
      archivePath,
      tarPath,
      // Headers and padding on top of the content.
      maxBytes + (_maxEntries + 2) * _headerSize * 2,
    );
    // The tar replaces the archive, so the three are never all on disk.
    File(archivePath).deleteSync();
    return _unpack(tarPath, outputPath, maxBytes);
  } on FileSystemException catch (error) {
    if (isDiskFull(error)) {
      throw const ExtractionException(ExtractionFailure.notEnoughStorage);
    }
    rethrow;
  } finally {
    final tar = File(tarPath);
    if (tar.existsSync()) tar.deleteSync();
  }
}

void _decompress(String archivePath, String tarPath, int maxTarBytes) {
  final input = InputFileStream(archivePath);
  final output = _CappedOutput(tarPath, maxTarBytes);
  try {
    BZip2Decoder().decodeStream(input, output, verify: true);
  } on FileSystemException {
    rethrow;
  } on Object {
    // The decoder throws errors as well as exceptions on damaged input.
    throw _unsafe;
  } finally {
    output.closeSync();
    input.closeSync();
  }
}

class _CappedOutput extends OutputFileStream {
  _CappedOutput(String path, this._maxBytes)
    : super.withFileHandle(
        FileHandle(path, openMode: AbstractFileOpenMode.write),
      );

  final int _maxBytes;

  @override
  void writeByte(int value) {
    if (length >= _maxBytes) throw _unsafe;
    super.writeByte(value);
  }
}

List<ExtractedFile> _unpack(String tarPath, String outputPath, int maxBytes) {
  final output = Directory(outputPath)..createSync(recursive: true);
  final root = output.resolveSymbolicLinksSync();
  final separator = Platform.pathSeparator;
  final files = <ExtractedFile>[];
  final seen = <String>{};
  final tar = File(tarPath).openSync();
  var total = 0;
  var entries = 0;

  // The directory for [relativePath], checked after resolution.
  Directory directory(String relativePath) {
    final dir = Directory('$root/$relativePath')..createSync(recursive: true);
    final resolved = dir.resolveSymbolicLinksSync();
    if (!resolved.startsWith('$root$separator')) throw _unsafe;
    return dir;
  }

  try {
    final header = Uint8List(_headerSize);
    while (true) {
      final read = tar.readIntoSync(header);
      if (read == 0 || header.every((byte) => byte == 0)) break;
      if (read != _headerSize || !_checksumMatches(header)) throw _unsafe;
      if (++entries > _maxEntries) throw _unsafe;

      final type = header[156];
      final isDirectory = type == 0x35; // '5'
      final isFile = type == 0x30 || type == 0; // '0' or NUL
      if (!isDirectory && !isFile) throw _unsafe;

      var name = _text(header, 0, 100);
      if (_text(header, 257, 6) == 'ustar') {
        final prefix = _text(header, 345, 155);
        if (prefix.isNotEmpty) name = '$prefix/$name';
      }
      if (isDirectory && name.endsWith('/')) {
        name = name.substring(0, name.length - 1);
      }
      if (!isSafeRelativePath(name)) throw _unsafe;

      final size = _octal(header, 124, 12);
      if (isDirectory) {
        if (size != 0) throw _unsafe;
        directory(name);
        continue;
      }
      total += size;
      if (total > maxBytes || !seen.add(name.toLowerCase())) throw _unsafe;
      final slash = name.lastIndexOf('/');
      if (slash > 0) directory(name.substring(0, slash));
      files.add(_copy(tar, '$root/$name', name, size));
      final padding = (_headerSize - size % _headerSize) % _headerSize;
      tar.setPositionSync(tar.positionSync() + padding);
    }
  } finally {
    tar.closeSync();
  }
  return files;
}

ExtractedFile _copy(
  RandomAccessFile tar,
  String path,
  String relativePath,
  int size,
) {
  final out = File(path).openSync(mode: FileMode.write);
  final digestSink = _DigestSink();
  final hash = sha256.startChunkedConversion(digestSink);
  final buffer = Uint8List(_blockSize);
  var remaining = size;
  try {
    while (remaining > 0) {
      final wanted = remaining < _blockSize ? remaining : _blockSize;
      final read = tar.readIntoSync(buffer, 0, wanted);
      if (read == 0) throw _unsafe;
      out.writeFromSync(buffer, 0, read);
      hash.add(Uint8List.sublistView(buffer, 0, read));
      remaining -= read;
    }
  } finally {
    out.closeSync();
  }
  hash.close();
  return ExtractedFile(
    relativePath: relativePath,
    sizeBytes: size,
    sha256: '${digestSink.value}',
  );
}

class _DigestSink implements Sink<Digest> {
  late final Digest value;

  @override
  void add(Digest data) => value = data;

  @override
  void close() {}
}

String _text(Uint8List header, int offset, int length) {
  var end = offset;
  while (end < offset + length && header[end] != 0) {
    end++;
  }
  try {
    return utf8.decode(header.sublist(offset, end));
  } on FormatException {
    throw _unsafe;
  }
}

int _octal(Uint8List header, int offset, int length) {
  final value = int.tryParse(_text(header, offset, length).trim(), radix: 8);
  if (value == null || value < 0) throw _unsafe;
  return value;
}

bool _checksumMatches(Uint8List header) {
  var sum = 0;
  for (var i = 0; i < _headerSize; i++) {
    sum += (i >= 148 && i < 156) ? 0x20 : header[i];
  }
  return sum == _octal(header, 148, 8);
}
