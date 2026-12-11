import 'dart:ffi';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/local_stt/audio/pcm_capture_service.dart';
import 'package:zip_core/src/local_stt/audio/record_pcm_capture_service.dart';
import 'package:zip_core/src/local_stt/catalog/catalog_repository.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/device/device_profile.dart';
import 'package:zip_core/src/local_stt/device/physical_memory_probe.dart';
import 'package:zip_core/src/local_stt/engine/local_stt_engine.dart';
import 'package:zip_core/src/local_stt/host/isolate_recogniser_client.dart';
import 'package:zip_core/src/local_stt/host/recogniser_client.dart';
import 'package:zip_core/src/local_stt/install/backup_exclusion.dart';
import 'package:zip_core/src/local_stt/install/download_transport.dart';
import 'package:zip_core/src/local_stt/install/model_downloader.dart';
import 'package:zip_core/src/local_stt/install/model_installer.dart';
import 'package:zip_core/src/local_stt/install/model_store.dart';
import 'package:zip_core/src/local_stt/install/readiness_checker.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice_provider.dart';
import 'package:zip_core/src/local_stt/session/session_engine_picker.dart';
import 'package:zip_core/src/providers/stt_engine_provider.dart';
import 'package:zip_core/src/providers/stt_engine_registry_provider.dart';

part 'local_stt_providers.g.dart';

/// The OS version in [description], where the platform gives one as a number.
/// Android reports a build id, and its app cannot be installed below the
/// catalog's minimum, so it is left unknown (NFR-U15-REL-05).
String? parseOsVersion(DevicePlatform platform, String description) {
  switch (platform) {
    case DevicePlatform.android:
    case DevicePlatform.linux:
      return null;
    case DevicePlatform.ios:
    case DevicePlatform.macos:
    case DevicePlatform.windows:
      // Windows names itself in quotes before the version.
      final unquoted = description.replaceAll(RegExp('"[^"]*"'), '');
      return RegExp(r'\d+(\.\d+)+').firstMatch(unquoted)?.group(0);
  }
}

/// The catalog's name for the processor of [abi].
CpuArchitecture architectureOf(Abi abi) {
  final name = '$abi';
  if (name.endsWith('_arm64')) return CpuArchitecture.arm64;
  if (name.endsWith('_x64')) return CpuArchitecture.x64;
  return CpuArchitecture.other;
}

DevicePlatform _platform() {
  if (Platform.isAndroid) return DevicePlatform.android;
  if (Platform.isIOS) return DevicePlatform.ios;
  if (Platform.isMacOS) return DevicePlatform.macos;
  if (Platform.isWindows) return DevicePlatform.windows;
  return DevicePlatform.linux;
}

/// The bundled model catalog (BR2.1).
@Riverpod(keepAlive: true)
Future<List<ModelEntry>> localModels(Ref ref) async =>
    (await loadBundledCatalog()).models;

/// This device, as far as the hard limits ask (BR2.4).
@Riverpod(keepAlive: true)
Future<DeviceProfile> deviceProfile(Ref ref) async {
  final platform = _platform();
  return DeviceProfile(
    platform: platform,
    architecture: architectureOf(Abi.current()),
    osVersion: parseOsVersion(platform, Platform.operatingSystemVersion),
    physicalMemoryBytes: await PhysicalMemoryProbe().read(platform),
  );
}

/// The model directory in the app's private storage (BR4.8).
@Riverpod(keepAlive: true)
Future<ModelStore> modelStore(Ref ref) async {
  final support = await getApplicationSupportDirectory();
  return ModelStore(Directory('${support.path}/speech_models'));
}

/// The app's one recogniser.
@Riverpod(keepAlive: true)
RecogniserClient recogniserClient(Ref ref) => IsolateRecogniserClient();

/// Microphone audio.
@Riverpod(keepAlive: true)
PcmCaptureService pcmCaptureService(Ref ref) => RecordPcmCaptureService();

/// Downloads and removes models. Leftovers of an earlier run are removed
/// when it is first built (BR4.8).
@Riverpod(keepAlive: true)
Future<ModelInstaller> modelInstaller(Ref ref) async {
  final store = await ref.watch(modelStoreProvider.future);
  final client = ref.watch(recogniserClientProvider);
  return ModelInstaller(
    store: store,
    downloader: ModelDownloader(DioDownloadTransport().get, store),
    isInUse: (modelId) => client.modelInUse == modelId,
    excludeFromBackup: excludeFromBackup,
  )..cleanUpAtLaunch(await ref.watch(localModelsProvider.future));
}

/// The picker the apps install over `sessionEnginePickerProvider`.
SessionEnginePicker localSessionEnginePicker(Ref ref) => localEnginePicker(ref);

/// The picker over the catalog, for one engine or one per input.
LocalSessionEnginePicker localEnginePicker(Ref ref) {
  return LocalSessionEnginePicker(
    models: () => ref.read(localModelsProvider.future),
    device: () => ref.read(deviceProfileProvider.future),
    installStates: (models) async {
      final installer = await ref.read(modelInstallerProvider.future);
      return {
        for (final model in models) model.modelId: installer.stateOf(model),
      };
    },
    choice: () => ref.read(engineChoiceNotifierProvider),
    // Registered before any local engine, so it stays the default.
    deviceEngine: () => ref.read(sttEngineProvider),
    createLocal: (model) async {
      final store = await ref.read(modelStoreProvider.future);
      final root = store.modelDirectory(model.modelId).path;
      final files = RecogniserModel(
        modelId: model.modelId,
        encoder: '$root/${model.files.encoder}',
        decoder: '$root/${model.files.decoder}',
        joiner: '$root/${model.files.joiner}',
        tokens: '$root/${model.files.tokens}',
      );
      LocalSttEngine make(String? captureDeviceId) => LocalSttEngine(
        model: model,
        files: files,
        client: ref.read(recogniserClientProvider),
        capture: ref.read(pcmCaptureServiceProvider),
        captureDeviceId: captureDeviceId,
      );
      return make;
    },
    verifyAfterFailure: (model) async {
      final store = await ref.read(modelStoreProvider.future);
      final result = await ReadinessChecker(store).verifyHashes(model).result;
      if (result?.status == ReadinessStatus.corrupt) {
        store.markCorrupt(model.modelId);
      }
    },
    registry: ref.read(sttEngineRegistryProvider),
  );
}
