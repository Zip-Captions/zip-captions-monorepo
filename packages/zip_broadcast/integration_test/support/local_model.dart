import 'dart:io';

import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_broadcast/src/providers/broadcast_engine_source_provider.dart';
import 'package:zip_core/src/local_stt/install/model_downloader.dart';
import 'package:zip_core/src/local_stt/install/model_installer.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle, Failed, ModelInstaller;

import '../../../zip_core/test/helpers/fake_download_transport.dart';
import '../../../zip_core/test/helpers/fake_recogniser.dart';
import '../../../zip_core/test/helpers/tar_builder.dart';

/// The local speech engine with only the network, the microphone and the
/// recogniser faked: the catalog entry is a small test model, downloaded,
/// checked and unpacked by the app's own installer.
class LocalModelWorld {
  LocalModelWorld() {
    final archive = File('${_root.path}/model.tar.bz2');
    writeTarBz2(archive.path, [
      TarEntry.directory('m'),
      for (final name in _files) TarEntry.text('m/$name', name),
    ]);
    final bytes = archive.readAsBytesSync();
    transport = FakeDownloadTransport.serving(bytes, chunkSize: 64);
    model = ModelEntry(
      modelId: 'test-model',
      displayName: 'Test model',
      runtime: ModelRuntime.sherpaOnnx,
      modelVersion: '1',
      licenceName: 'Test licence',
      licenceUrl: 'https://example.com/licence',
      delivery: ModelDelivery.downloaded,
      downloadUrls: const ['https://example.com/model.tar.bz2'],
      downloadRedirectHosts: const [],
      downloadSizeBytes: bytes.length,
      unpackedSizeBytes: bytes.length,
      files: const ModelFiles(
        encoder: 'm/encoder.onnx',
        decoder: 'm/decoder.onnx',
        joiner: 'm/joiner.onnx',
        tokens: 'm/tokens.txt',
      ),
      hardLimits: HardLimits(
        platforms: DevicePlatform.values.toSet(),
        architectures: CpuArchitecture.values.toSet(),
        minOsByPlatform: const {},
        minPhysicalMemoryBytes: 1,
        storageNeededBytes: 1,
      ),
      languages: const [
        LanguageCoverage(
          languageCode: 'en',
          defaultModelTag: 'en-US',
          locales: [LocaleMapping(appLocaleId: 'en-US', modelTag: 'en-US')],
        ),
      ],
      measurements: const [],
    );
    addTearDown(() => _root.deleteSync(recursive: true));
  }

  static const _files = [
    'encoder.onnx',
    'decoder.onnx',
    'joiner.onnx',
    'tokens.txt',
  ];

  final Directory _root = Directory.systemTemp.createTempSync('zb_models');
  final recogniser = FakeRecogniserClient();
  final capture = FakePcmCaptureService();
  late final FakeDownloadTransport transport;
  late final ModelEntry model;

  /// What `main.dart` installs, plus the fakes.
  List<Override> get overrides {
    final store = ModelStore(Directory('${_root.path}/speech_models'));
    return [
      broadcastEngineSourceProvider.overrideWith(localEnginePicker),
      localSpeechEngineProvider.overrideWithValue(true),
      resolvedLocaleIdProvider.overrideWithValue('en-US'),
      localModelsProvider.overrideWith((ref) async => [model]),
      deviceProfileProvider.overrideWith(
        (ref) async => const DeviceProfile(
          platform: DevicePlatform.macos,
          architecture: CpuArchitecture.arm64,
        ),
      ),
      modelStoreProvider.overrideWith((ref) async => store),
      modelInstallerProvider.overrideWith(
        (ref) async => ModelInstaller(
          store: store,
          downloader: ModelDownloader(transport.get, store),
          isInUse: (modelId) => recogniser.modelInUse == modelId,
        ),
      ),
      recogniserClientProvider.overrideWithValue(recogniser),
      pcmCaptureServiceProvider.overrideWithValue(capture),
    ];
  }
}
