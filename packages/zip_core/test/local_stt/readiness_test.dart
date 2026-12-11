import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/install_manifest.dart';
import 'package:zip_core/src/local_stt/install/model_store.dart';
import 'package:zip_core/src/local_stt/install/readiness_checker.dart';

import '../helpers/local_stt_generators.dart';
import '../helpers/pbt.dart';

/// One thing that can happen to an installed model.
enum _Damage {
  none,
  noManifest,
  badManifest,
  otherVersion,
  missingFile,
  shorterFile,
  longerFile,
  sameSizeChange,
}

class _Case {
  _Case(this.damage, this.fileIndex, this.contents);

  final _Damage damage;
  final int fileIndex;
  final List<List<int>> contents;

  @override
  String toString() => '$damage on file $fileIndex';
}

_Case _case(Random r) => _Case(
  _Damage.values[r.nextInt(_Damage.values.length)],
  r.nextInt(4),
  List.generate(
    4,
    (_) => List.generate(1 + r.nextInt(200), (_) => r.nextInt(256)),
  ),
);

final ModelEntry _entry = genModelEntry(Random(1), modelId: 'model').copyWith(
  modelVersion: '2',
  files: const ModelFiles(
    encoder: 'm/encoder',
    decoder: 'm/decoder',
    joiner: 'm/joiner',
    tokens: 'm/tokens',
  ),
);

const _names = ['m/encoder', 'm/decoder', 'm/joiner', 'm/tokens'];

void main() {
  late Directory root;
  late ModelStore store;
  late ReadinessChecker checker;

  setUp(() {
    root = Directory.systemTemp.createTempSync('ready');
    store = ModelStore(root);
    checker = ReadinessChecker(store);
  });
  tearDown(() => root.deleteSync(recursive: true));

  void install(List<List<int>> contents, {String version = '2'}) {
    final dir = store.modelDirectory('model');
    if (dir.existsSync()) dir.deleteSync(recursive: true);
    Directory('${dir.path}/m').createSync(recursive: true);
    final files = <ExtractedFile>[];
    for (var i = 0; i < _names.length; i++) {
      File('${dir.path}/${_names[i]}').writeAsBytesSync(contents[i]);
      files.add(
        ExtractedFile(
          relativePath: _names[i],
          sizeBytes: contents[i].length,
          sha256: '${sha256.convert(contents[i])}',
        ),
      );
    }
    store.writeManifest(
      dir,
      InstallManifest(modelId: 'model', modelVersion: version, files: files),
    );
  }

  void damage(_Case input) {
    final dir = store.modelDirectory('model');
    final file = File('${dir.path}/${_names[input.fileIndex]}');
    final manifest = File('${dir.path}/$manifestFileName');
    final bytes = input.contents[input.fileIndex];
    switch (input.damage) {
      case _Damage.none:
        break;
      case _Damage.noManifest:
        manifest.deleteSync();
      case _Damage.badManifest:
        manifest.writeAsStringSync('{');
      case _Damage.otherVersion:
        install(input.contents, version: '1');
      case _Damage.missingFile:
        file.deleteSync();
      case _Damage.shorterFile:
        file.writeAsBytesSync(bytes.sublist(1));
      case _Damage.longerFile:
        file.writeAsBytesSync([...bytes, 0]);
      case _Damage.sameSizeChange:
        file.writeAsBytesSync([bytes.first ^ 0xff, ...bytes.skip(1)]);
    }
  }

  const Glados<_Case>(_case).test(
    'TP-13: sizes decide at start, hashes find any change',
    (input) async {
      install(input.contents);
      damage(input);

      final atStart = checker.checkAtStart(_entry);
      final hashed = await checker.verifyHashes(_entry).result;

      final (start, full) = switch (input.damage) {
        _Damage.none => (ReadinessStatus.ready, ReadinessStatus.ready),
        _Damage.noManifest || _Damage.otherVersion => (
          ReadinessStatus.missing,
          ReadinessStatus.missing,
        ),
        _Damage.badManifest ||
        _Damage.missingFile ||
        _Damage.shorterFile ||
        _Damage.longerFile => (
          ReadinessStatus.corrupt,
          ReadinessStatus.corrupt,
        ),
        _Damage.sameSizeChange => (
          ReadinessStatus.ready,
          ReadinessStatus.corrupt,
        ),
      };
      expect(atStart.status, start, reason: '$input');
      expect(atStart.checkedHashes, isFalse);
      expect(hashed?.status, full, reason: '$input');
    },
  );

  test('BR5.1: a manifest that omits a model file is corrupt', () {
    install(List.filled(4, [1]));
    final dir = store.modelDirectory('model');
    final manifest = store.readManifest(dir)!;
    store.writeManifest(
      dir,
      InstallManifest(
        modelId: 'model',
        modelVersion: '2',
        files: manifest.files.sublist(1),
      ),
    );

    expect(checker.checkAtStart(_entry).status, ReadinessStatus.corrupt);
  });

  test('a manifest path that leaves the model directory is corrupt', () {
    install(List.filled(4, [1]));
    final dir = store.modelDirectory('model');
    final manifest = store.readManifest(dir)!;
    store.writeManifest(
      dir,
      InstallManifest(
        modelId: 'model',
        modelVersion: '2',
        files: [
          ...manifest.files,
          const ExtractedFile(
            relativePath: '../other',
            sizeBytes: 0,
            sha256: '',
          ),
        ],
      ),
    );

    expect(checker.checkAtStart(_entry).status, ReadinessStatus.corrupt);
  });

  test('BR5.3: a model marked corrupt stays corrupt', () {
    install(List.filled(4, [1]));

    store.markCorrupt('model');

    expect(checker.checkAtStart(_entry).status, ReadinessStatus.corrupt);
  });

  test('BR5.4: a check reports progress up to one', () async {
    install(List.filled(4, List.filled(100, 7)));
    final check = checker.verifyHashes(_entry);
    final progress = check.progress.toList();

    expect((await check.result)?.status, ReadinessStatus.ready);
    final seen = await progress;
    expect(seen.last, 1.0);
    expect(seen, orderedEquals([...seen]..sort()));
  });

  test('BR5.4: a cancelled check has no result', () async {
    install(List.filled(4, List.filled(100, 7)));
    final check = checker.verifyHashes(_entry)..cancel();

    expect(await check.result, isNull);
  });
}
