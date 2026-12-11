import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/install/safe_extractor.dart';

import '../helpers/pbt.dart';
import '../helpers/tar_builder.dart';

const _safeNames = ['m/a.onnx', 'm/b.txt', 'm/sub/c.bin', 'd.txt'];
const _unsafeNames = [
  '../escape',
  'm/../../escape',
  '/tmp/escape',
  r'm\escape',
  'C:/escape',
  'm//double',
  './m/dot',
  '',
];
const _unsafeTypes = ['1', '2', '3', '4', '6', '7', 'x', 'L'];

class _Case {
  _Case(this.entries, {required this.safe});

  final List<TarEntry> entries;
  final bool safe;

  @override
  String toString() => 'safe=$safe $entries';
}

_Case _case(Random r) {
  final names = [..._safeNames]..shuffle(r);
  final entries = [
    for (final name in names.take(1 + r.nextInt(names.length)))
      TarEntry.text(name, 'x' * r.nextInt(2000)),
  ];
  final broken = r.nextBool();
  if (broken) {
    final bad = r.nextBool()
        ? TarEntry.text(_unsafeNames[r.nextInt(_unsafeNames.length)], 'bad')
        : TarEntry(
            'm/link',
            type: _unsafeTypes[r.nextInt(_unsafeTypes.length)],
          );
    entries.insert(r.nextInt(entries.length + 1), bad);
  }
  return _Case(entries, safe: !broken);
}

void main() {
  late Directory root;

  setUp(() => root = Directory.systemTemp.createTempSync('extract'));
  tearDown(() => root.deleteSync(recursive: true));

  List<ExtractedFile> extract(
    List<TarEntry> entries, {
    int maxBytes = 1 << 20,
    String work = 'work',
  }) {
    final dir = Directory('${root.path}/$work')..createSync();
    writeTarBz2('${dir.path}/model.tar.bz2', entries);
    return extractModelArchive(
      archivePath: '${dir.path}/model.tar.bz2',
      tarPath: '${dir.path}/model.tar',
      outputPath: '${dir.path}/out',
      maxBytes: maxBytes,
    );
  }

  Matcher fails(ExtractionFailure failure) => throwsA(
    isA<ExtractionException>().having((e) => e.failure, 'failure', failure),
  );

  var trial = 0;
  const Glados<_Case>(_case).test(
    'TP-12: an archive extracts inside the output or is rejected whole',
    (input) {
      final work = 'w${trial++}';
      if (!input.safe) {
        expect(
          () => extract(input.entries, work: work),
          fails(ExtractionFailure.unsafeArchive),
          reason: '$input',
        );
      } else {
        final files = extract(input.entries, work: work);
        expect(files.length, input.entries.length);
        for (final file in files) {
          final onDisk = File('${root.path}/$work/out/${file.relativePath}');
          expect(onDisk.lengthSync(), file.sizeBytes);
          expect('${sha256.convert(onDisk.readAsBytesSync())}', file.sha256);
        }
      }
      // Nothing was written outside the work directory.
      expect(
        root.listSync().map(
          (e) => e.uri.pathSegments.where((s) => s != '').last,
        ),
        everyElement(startsWith('w')),
      );
    },
  );

  test('BR4.6: directories and a ustar prefix are honoured', () {
    final files = extract([
      TarEntry.directory('model/'),
      TarEntry('a.txt', content: [1, 2, 3], prefix: 'model/nested'),
    ]);

    expect(files.single.relativePath, 'model/nested/a.txt');
    expect(
      File('${root.path}/work/out/model/nested/a.txt').readAsBytesSync(),
      [1, 2, 3],
    );
  });

  test('BR4.6: a file larger than the copy block is copied whole', () {
    final content = List.generate(3 * 1024 * 1024 + 7, (i) => i % 251);

    final files = extract(
      [TarEntry('big.bin', content: content)],
      maxBytes: 8 << 20,
    );

    expect(files.single.sizeBytes, content.length);
    expect(files.single.sha256, '${sha256.convert(content)}');
  });

  test('BR4.6: more than the size cap is rejected', () {
    expect(
      () => extract(
        [
          TarEntry('a', content: List.filled(600, 1)),
          TarEntry('b', content: List.filled(600, 1)),
        ],
        maxBytes: 1000,
      ),
      fails(ExtractionFailure.unsafeArchive),
    );
  });

  test('BR4.6: a duplicated file name is rejected', () {
    expect(
      () => extract([TarEntry.text('a', '1'), TarEntry.text('a', '2')]),
      fails(ExtractionFailure.unsafeArchive),
    );
  });

  test('bytes that are not an archive are rejected', () {
    final dir = Directory('${root.path}/work')..createSync();
    File('${dir.path}/model.tar.bz2').writeAsStringSync('not an archive');

    expect(
      () => extractModelArchive(
        archivePath: '${dir.path}/model.tar.bz2',
        tarPath: '${dir.path}/model.tar',
        outputPath: '${dir.path}/out',
        maxBytes: 100,
      ),
      fails(ExtractionFailure.unsafeArchive),
    );
  });

  test('the temporary tar is removed on success and on failure', () {
    extract([TarEntry.text('a', '1')]);
    expect(File('${root.path}/work/model.tar').existsSync(), isFalse);

    expect(
      () => extract([TarEntry.text('../a', '1')], work: 'work2'),
      fails(ExtractionFailure.unsafeArchive),
    );
    expect(File('${root.path}/work2/model.tar').existsSync(), isFalse);
  });
}
