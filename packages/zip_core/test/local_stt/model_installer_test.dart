import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/download_transport.dart';
import 'package:zip_core/src/local_stt/install/install_progress.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/install/model_downloader.dart';
import 'package:zip_core/src/local_stt/install/model_installer.dart';
import 'package:zip_core/src/local_stt/install/model_store.dart';

import '../helpers/fake_download_transport.dart';
import '../helpers/local_stt_generators.dart';
import '../helpers/pbt.dart';
import '../helpers/tar_builder.dart';

const _files = ['m/encoder', 'm/decoder', 'm/joiner', 'm/tokens'];

List<int> _archive(Directory root, List<TarEntry> entries) {
  final file = writeTarBz2('${root.path}/source.tar.bz2', entries);
  final bytes = file.readAsBytesSync();
  file.deleteSync();
  return bytes;
}

List<TarEntry> _goodEntries() => [
  for (final name in _files) TarEntry.text(name, name * 20),
];

ModelEntry _model(List<int> archive, {String version = '1'}) =>
    genModelEntry(Random(1), modelId: 'model').copyWith(
      modelVersion: version,
      downloadUrls: ['https://host.example/m.tar.bz2'],
      downloadSizeBytes: archive.length,
      unpackedSizeBytes: 4000,
      archiveSha256: '${sha256.convert(archive)}',
      files: const ModelFiles(
        encoder: 'm/encoder',
        decoder: 'm/decoder',
        joiner: 'm/joiner',
        tokens: 'm/tokens',
      ),
    );

enum _Event {
  install,
  connectionDrops,
  wrongBytes,
  unsafeArchive,
  damageFile,
  remove,
  removeWhileInUse,
  relaunch,
}

List<_Event> _events(Random r) => List.generate(
  1 + r.nextInt(6),
  (_) => _Event.values[r.nextInt(_Event.values.length)],
);

void main() {
  late Directory root;
  var inUse = false;

  setUp(() {
    root = Directory.systemTemp.createTempSync('install');
    inUse = false;
  });
  tearDown(() => root.deleteSync(recursive: true));

  Directory storeRoot(String name) => Directory('${root.path}/$name');

  ModelInstaller installer(
    FakeDownloadTransport transport, {
    String name = 'models',
  }) {
    final store = ModelStore(storeRoot(name));
    return ModelInstaller(
      store: store,
      downloader: ModelDownloader(transport.get, store),
      isInUse: (_) => inUse,
    );
  }

  List<String> contents([String name = 'models']) {
    final dir = storeRoot(name);
    if (!dir.existsSync()) return const [];
    return [
      for (final entry in dir.listSync())
        entry.uri.pathSegments.lastWhere((s) => s.isNotEmpty),
    ]..sort();
  }

  test('BR4.7: a good archive is installed with its manifest', () async {
    final archive = _archive(root, _goodEntries());
    final model = _model(archive);
    final subject = installer(FakeDownloadTransport.serving(archive));
    final phases = <InstallPhase>{};

    final result = await subject.install(
      model,
      onProgress: (p) => phases.add(p.phase),
    );

    expect(result.phase, InstallPhase.done);
    expect(subject.stateOf(model), InstallState.installed);
    expect(contents(), ['model']);
    expect(
      phases,
      containsAllInOrder([
        InstallPhase.downloading,
        InstallPhase.verifying,
        InstallPhase.extracting,
        InstallPhase.done,
      ]),
    );
  });

  test('BR4.5: a digest mismatch leaves nothing behind', () async {
    final archive = _archive(root, _goodEntries());
    final model = _model(archive).copyWith(archiveSha256: '0' * 64);
    final subject = installer(FakeDownloadTransport.serving(archive));

    final result = await subject.install(model);

    expect(result.failure, InstallFailure.integrity);
    expect(subject.stateOf(model), InstallState.absent);
    expect(contents(), isEmpty);
  });

  test('BR4.9: a full disk fails the install and keeps nothing', () async {
    final archive = _archive(root, _goodEntries());
    final subject = installer(
      FakeDownloadTransport([
        (url, startByte) => DownloadResponse(
          status: 200,
          body: Stream<Uint8List>.error(
            const FileSystemException('write', 'x', OSError('full', 28)),
          ),
        ),
      ]),
    );

    final result = await subject.install(_model(archive));

    expect(result.failure, InstallFailure.notEnoughStorage);
    expect(contents(), isEmpty);
  });

  test('an archive without the model files is rejected', () async {
    final archive = _archive(root, [TarEntry.text('m/readme', 'x')]);
    final subject = installer(FakeDownloadTransport.serving(archive));

    final result = await subject.install(_model(archive));

    expect(result.failure, InstallFailure.unsafeArchive);
    expect(contents(), isEmpty);
  });

  test('BR4.10: removing is refused while a session uses the model', () async {
    final archive = _archive(root, _goodEntries());
    final model = _model(archive);
    final subject = installer(FakeDownloadTransport.serving(archive));
    await subject.install(model);

    inUse = true;
    expect(subject.remove(model.modelId), isFalse);
    expect(subject.stateOf(model), InstallState.installed);

    inUse = false;
    expect(subject.remove(model.modelId), isTrue);
    expect(subject.stateOf(model), InstallState.absent);
  });

  test('BR4.8: launch removes leftovers and keeps a current partial', () {
    final model = _model([1, 2, 3]);
    final store = ModelStore(storeRoot('models'));
    Directory('${store.root.path}/model.tmp').createSync(recursive: true);
    File('${store.root.path}/model.tar').writeAsStringSync('x');
    File('${store.root.path}/gone.download').writeAsStringSync('x');
    store
      ..downloadFile('model').writeAsStringSync('x')
      ..writeDownloadVersion('model', '1');

    installer(FakeDownloadTransport([])).cleanUpAtLaunch([model]);

    expect(contents(), ['model.download', 'model.download.version']);
  });

  var trial = 0;
  const Glados<List<_Event>>(_events).test(
    'TP-11: any event order leaves a valid install state',
    (events) async {
      final name = 'trial${trial++}';
      final good = _archive(root, _goodEntries());
      final unsafe = _archive(root, [TarEntry.text('../x', 'x')]);
      final model = _model(good);
      var expected = InstallState.absent;
      inUse = false;

      for (final event in events) {
        final reason = '$events at $event';
        final before = expected;
        switch (event) {
          case _Event.install:
            final result = await installer(
              FakeDownloadTransport.serving(good, chunkSize: 64),
              name: name,
            ).install(model);
            expect(result.phase, InstallPhase.done, reason: reason);
            expected = InstallState.installed;
          case _Event.connectionDrops:
            if (before == InstallState.installed) break;
            // A leftover partial is the start of the good archive.
            ModelStore(storeRoot(name)).removeDownload('model');
            await installer(
              FakeDownloadTransport(
                [FakeDownloadTransport.breaksAfter(good.sublist(0, 10))],
              ),
              name: name,
            ).install(model);
            // Downloading again removes a corrupt install first.
            expected = InstallState.paused;
          case _Event.wrongBytes:
          case _Event.unsafeArchive:
            if (before == InstallState.installed) break;
            ModelStore(storeRoot(name)).removeDownload('model');
            final damaged = List.of(good)..last = good.last ^ 1;
            final served = event == _Event.wrongBytes ? damaged : unsafe;
            final entry = event == _Event.wrongBytes ? model : _model(unsafe);
            await installer(
              FakeDownloadTransport.serving(served, chunkSize: 64),
              name: name,
            ).install(entry);
            expected = InstallState.absent;
          case _Event.damageFile:
            if (before != InstallState.installed) break;
            File(
              '${storeRoot(name).path}/model/m/tokens',
            ).writeAsStringSync('');
            expected = InstallState.corrupt;
          case _Event.remove:
            installer(FakeDownloadTransport([]), name: name).remove('model');
            expected = InstallState.absent;
          case _Event.removeWhileInUse:
            inUse = true;
            installer(FakeDownloadTransport([]), name: name).remove('model');
            inUse = false;
          case _Event.relaunch:
            installer(
              FakeDownloadTransport([]),
              name: name,
            ).cleanUpAtLaunch([model]);
        }

        expect(
          installer(FakeDownloadTransport([]), name: name).stateOf(model),
          expected,
          reason: reason,
        );
        expect(
          contents(name).where(
            (entry) => entry.endsWith('.tmp') || entry.endsWith('.tar'),
          ),
          isEmpty,
          reason: reason,
        );
      }
    },
  );
}
