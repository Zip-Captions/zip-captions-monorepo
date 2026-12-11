import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:zip_core/src/local_stt/catalog/catalog_repository.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/device/device_profile.dart';
import 'package:zip_core/src/local_stt/install/install_progress.dart';
import 'package:zip_core/src/local_stt/install/model_installer.dart';
import 'package:zip_core/src/local_stt/session/local_stt_providers.dart';
import 'package:zip_core/src/providers/wake_lock_service_provider.dart';
import 'package:zip_core/src/widgets/model_download_dialog.dart';

import '../helpers/local_stt_generators.dart';
import '../helpers/mock_wake_lock_service.dart';

final ModelEntry _model = genModelEntry(Random(1), modelId: 'local').copyWith(
  displayName: 'Speech model',
  downloadSizeBytes: 600 * 1024 * 1024,
);

class _Installer extends Mock implements ModelInstaller {}

final _copy = ModelDownloadCopy(
  offerTitle: 'OFFER',
  offerBody: (size) => 'BODY $size',
  requirements: (storage, memory) => 'NEEDS $storage $memory',
  wifiAdvice: 'WIFI',
  connectionWarning: 'WARNING',
  licenceLine: (name) => 'LICENCE $name',
  download: 'DOWNLOAD',
  notNow: 'NOTNOW',
  cancel: 'CANCEL',
  downloading: 'DOWNLOADING',
  verifying: 'VERIFYING',
  extracting: 'EXTRACTING',
  percent: (value) => '$value%',
  done: 'DONE',
  failedNetwork: 'NETWORK',
  failedIntegrity: 'INTEGRITY',
  failedStorage: (size) => 'STORAGE $size',
  failedGeneric: 'GENERIC',
  tryAgain: 'AGAIN',
);

void main() {
  late _Installer installer;
  late MockWakeLockService wakeLock;
  late List<Completer<InstallProgress>> runs;
  late InstallListener? listener;
  late List<Uri> opened;
  late List<bool> results;

  setUpAll(() => registerFallbackValue(_model));

  setUp(() {
    installer = _Installer();
    wakeLock = MockWakeLockService();
    runs = [];
    opened = [];
    results = [];
    when(wakeLock.acquire).thenAnswer((_) async {});
    when(wakeLock.release).thenAnswer((_) async {});
    when(
      () => installer.install(any(), onProgress: any(named: 'onProgress')),
    ).thenAnswer((i) {
      listener = i.namedArguments[#onProgress] as InstallListener?;
      runs.add(Completer());
      return runs.last.future;
    });
  });

  const device = DeviceProfile(
    platform: DevicePlatform.ios,
    architecture: CpuArchitecture.arm64,
  );

  Future<void> open(WidgetTester tester, {ModelEntry? model}) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          modelInstallerProvider.overrideWith((ref) async => installer),
          deviceProfileProvider.overrideWith((ref) async => device),
          wakeLockServiceProvider.overrideWithValue(wakeLock),
        ],
        child: MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async => results.add(
                await showModelDownload(
                  context,
                  model: model ?? _model,
                  copy: _copy,
                  openLink: (uri) async {
                    opened.add(uri);
                    return true;
                  },
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  InstallProgress at(
    InstallPhase phase, {
    int received = 0,
    InstallFailure? failure,
  }) => InstallProgress(
    modelId: 'local',
    phase: phase,
    receivedBytes: received,
    totalBytes: 100,
    failure: failure,
  );

  testWidgets('BR4.1: the offer shows size, needs, licence and advice', (
    tester,
  ) async {
    await open(tester);

    expect(find.text('BODY 629 MB'), findsOneWidget);
    expect(find.textContaining('NEEDS '), findsOneWidget);
    expect(find.text('WIFI'), findsOneWidget);
    await tester.tap(find.text('LICENCE ${_model.licenceName}'));
    expect(opened.single.toString(), _model.licenceUrl);

    await tester.tap(find.text('NOTNOW'));
    await tester.pumpAndSettle();
    expect(results, [false]);
    expect(runs, isEmpty);
  });

  testWidgets('NFR-U15-REL-04: the needs are the measured ones, not the '
      'limits', (tester) async {
    final model = (await tester.runAsync(loadBundledCatalog))!.models.single;

    await open(tester, model: model);

    // The iPhone's measured peak, not the 3.5 GB a phone must have.
    expect(find.text('BODY 475 MB'), findsOneWidget);
    expect(find.text('NEEDS 1.5 GB 945 MB'), findsOneWidget);
  });

  testWidgets('BR4.2: a large download is confirmed with the warning first', (
    tester,
  ) async {
    await open(tester);

    await tester.tap(find.text('DOWNLOAD'));
    await tester.pumpAndSettle();
    expect(find.text('WARNING'), findsOneWidget);
    expect(runs, isEmpty);

    await tester.tap(find.text('DOWNLOAD'));
    await tester.pump();
    expect(runs, hasLength(1));
  });

  testWidgets('a small download needs no confirmation', (tester) async {
    await open(tester, model: _model.copyWith(downloadSizeBytes: 1024 * 1024));

    await tester.tap(find.text('DOWNLOAD'));
    await tester.pump();

    expect(runs, hasLength(1));
  });

  Future<void> startDownload(WidgetTester tester) async {
    await open(tester, model: _model.copyWith(downloadSizeBytes: 1024 * 1024));
    await tester.tap(find.text('DOWNLOAD'));
    await tester.pump();
    await tester.pump();
  }

  testWidgets('BR4.3: shows phase and percentage and keeps the screen awake', (
    tester,
  ) async {
    await startDownload(tester);

    listener!(at(InstallPhase.downloading, received: 40));
    await tester.pump();

    expect(find.text('DOWNLOADING'), findsOneWidget);
    expect(find.text('40%'), findsOneWidget);
    verify(wakeLock.acquire).called(1);

    listener!(at(InstallPhase.extracting, received: 100));
    await tester.pump();
    expect(find.text('EXTRACTING'), findsOneWidget);

    runs.single.complete(at(InstallPhase.done));
    await tester.pumpAndSettle();
    expect(results, [true]);
    verify(wakeLock.release).called(1);
  });

  testWidgets('a failure offers to try again', (tester) async {
    await startDownload(tester);

    runs.single.complete(
      at(InstallPhase.failed, failure: InstallFailure.network),
    );
    await tester.pumpAndSettle();
    expect(find.text('NETWORK'), findsOneWidget);

    await tester.tap(find.text('AGAIN'));
    await tester.pump();
    await tester.pump();
    expect(runs, hasLength(2));
  });

  testWidgets('Cancel stops the download and closes', (tester) async {
    when(() => installer.cancel(any())).thenAnswer(
      (_) => runs.single.complete(
        at(InstallPhase.failed, failure: InstallFailure.cancelled),
      ),
    );
    await startDownload(tester);

    await tester.tap(find.text('CANCEL'));
    await tester.pumpAndSettle();

    expect(find.text('DOWNLOADING'), findsNothing);
    expect(results, [false]);
  });
}
