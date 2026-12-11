import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/model_downloader.dart';
import 'package:zip_core/src/local_stt/install/model_store.dart';

import '../helpers/fake_download_transport.dart';
import '../helpers/local_stt_generators.dart';

const _url = 'https://host.example/model.tar.bz2';
final _bytes = List<int>.generate(100, (i) => i);

ModelEntry _model({String version = '1', List<String> urls = const [_url]}) =>
    genModelEntry(Random(1), modelId: 'model').copyWith(
      modelVersion: version,
      downloadUrls: urls,
      downloadRedirectHosts: ['cdn.example'],
      downloadSizeBytes: _bytes.length,
    );

void main() {
  late Directory root;
  late ModelStore store;

  setUp(() {
    root = Directory.systemTemp.createTempSync('download');
    store = ModelStore(root);
  });
  tearDown(() => root.deleteSync(recursive: true));

  ModelDownloader downloader(FakeDownloadTransport transport) =>
      ModelDownloader(transport.get, store);

  Matcher fails(DownloadFailure failure) => throwsA(
    isA<DownloadException>().having((e) => e.failure, 'failure', failure),
  );

  File partial() => store.downloadFile('model');

  test('BR4.3: a whole download is stored and reports progress', () async {
    final progress = <int>[];

    final file = await downloader(
      FakeDownloadTransport.serving(_bytes),
    ).download(_model(), onProgress: progress.add);

    expect(file.readAsBytesSync(), _bytes);
    expect(progress.last, 100);
    expect(progress, orderedEquals([...progress]..sort()));
  });

  test('BR4.3: a broken download resumes from where it stopped', () async {
    final transport = FakeDownloadTransport([
      FakeDownloadTransport.breaksAfter(_bytes.sublist(0, 40)),
      FakeDownloadTransport.serving(_bytes).replies.single,
    ]);

    await expectLater(
      downloader(transport).download(_model()),
      fails(DownloadFailure.network),
    );
    expect(partial().lengthSync(), 40);

    final file = await downloader(transport).download(_model());

    expect(transport.requests.last.$2, 40);
    expect(file.readAsBytesSync(), _bytes);
  });

  test('BR4.3: a server that ignores the range restarts from zero', () async {
    partial().writeAsBytesSync([9, 9, 9]);
    store.writeDownloadVersion('model', '1');
    final transport = FakeDownloadTransport([
      (url, start) => FakeDownloadTransport.serve(_bytes)(url, 0),
    ]);

    final file = await downloader(transport).download(_model());

    expect(file.readAsBytesSync(), _bytes);
  });

  test('BR4.10: a partial file of another version is discarded', () async {
    partial().writeAsBytesSync([9, 9, 9]);
    store.writeDownloadVersion('model', '1');
    final transport = FakeDownloadTransport.serving(_bytes);

    final file = await downloader(transport).download(_model(version: '2'));

    expect(transport.requests.single.$2, 0);
    expect(file.readAsBytesSync(), _bytes);
  });

  test('a finished file is not requested again', () async {
    partial().writeAsBytesSync(_bytes);
    store.writeDownloadVersion('model', '1');
    final transport = FakeDownloadTransport.serving(_bytes);

    await downloader(transport).download(_model());

    expect(transport.requests, isEmpty);
  });

  test('BR4.4: allowed redirects are followed', () async {
    final transport = FakeDownloadTransport([
      FakeDownloadTransport.redirect('https://cdn.example/a?sig=1'),
      FakeDownloadTransport.serving(_bytes).replies.single,
    ]);

    await downloader(transport).download(_model());

    expect(transport.requests.last.$1.host, 'cdn.example');
  });

  for (final (name, location) in [
    ('plain http', 'http://cdn.example/a'),
    ('another host', 'https://evil.example/a'),
    ('a look-alike host', 'https://cdn.example.evil.example/a'),
  ]) {
    test('BR4.4: a redirect to $name is refused', () async {
      final transport = FakeDownloadTransport([
        FakeDownloadTransport.redirect(location),
        FakeDownloadTransport.serving(_bytes).replies.single,
      ]);

      await expectLater(
        downloader(transport).download(_model()),
        fails(DownloadFailure.network),
      );
      expect(transport.requests, hasLength(1));
    });
  }

  test('BR4.4: a redirect loop ends', () async {
    final transport = FakeDownloadTransport(
      [FakeDownloadTransport.redirect(_url)],
    );

    await expectLater(
      downloader(transport).download(_model()),
      fails(DownloadFailure.network),
    );
    expect(transport.requests.length, lessThanOrEqualTo(6));
  });

  test('the next address is tried when one fails', () async {
    final transport = FakeDownloadTransport([
      FakeDownloadTransport.status(404),
      FakeDownloadTransport.serving(_bytes).replies.single,
    ]);

    final file = await downloader(transport).download(
      _model(urls: [_url, 'https://mirror.example/model.tar.bz2']),
    );

    expect(file.readAsBytesSync(), _bytes);
    expect(transport.requests.last.$1.host, 'mirror.example');
  });

  test('more bytes than the catalog size are refused and removed', () async {
    final transport = FakeDownloadTransport.serving([..._bytes, 1]);

    await expectLater(
      downloader(transport).download(_model()),
      fails(DownloadFailure.integrity),
    );
    expect(partial().existsSync(), isFalse);
  });

  test('BR4.3: cancel keeps the partial file', () async {
    var received = 0;

    await expectLater(
      downloader(FakeDownloadTransport.serving(_bytes)).download(
        _model(),
        onProgress: (bytes) {
          received = bytes;
        },
        isCancelled: () => received >= 21,
      ),
      fails(DownloadFailure.cancelled),
    );
    expect(partial().lengthSync(), greaterThanOrEqualTo(21));
    expect(partial().lengthSync(), lessThan(100));
  });

  test('BR4.3: remove deletes the partial file', () async {
    partial().writeAsBytesSync([1]);
    store
      ..writeDownloadVersion('model', '1')
      ..removeDownload('model');

    expect(root.listSync(), isEmpty);
  });
}
