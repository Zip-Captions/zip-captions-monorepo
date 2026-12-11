// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_stt_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The bundled model catalog (BR2.1).

@ProviderFor(localModels)
final localModelsProvider = LocalModelsProvider._();

/// The bundled model catalog (BR2.1).

final class LocalModelsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ModelEntry>>,
          List<ModelEntry>,
          FutureOr<List<ModelEntry>>
        >
    with $FutureModifier<List<ModelEntry>>, $FutureProvider<List<ModelEntry>> {
  /// The bundled model catalog (BR2.1).
  LocalModelsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localModelsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localModelsHash();

  @$internal
  @override
  $FutureProviderElement<List<ModelEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ModelEntry>> create(Ref ref) {
    return localModels(ref);
  }
}

String _$localModelsHash() => r'9d15b3e65d852c893bbefe1cca66faf19b4ae012';

/// This device, as far as the hard limits ask (BR2.4).

@ProviderFor(deviceProfile)
final deviceProfileProvider = DeviceProfileProvider._();

/// This device, as far as the hard limits ask (BR2.4).

final class DeviceProfileProvider
    extends
        $FunctionalProvider<
          AsyncValue<DeviceProfile>,
          DeviceProfile,
          FutureOr<DeviceProfile>
        >
    with $FutureModifier<DeviceProfile>, $FutureProvider<DeviceProfile> {
  /// This device, as far as the hard limits ask (BR2.4).
  DeviceProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceProfileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceProfileHash();

  @$internal
  @override
  $FutureProviderElement<DeviceProfile> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DeviceProfile> create(Ref ref) {
    return deviceProfile(ref);
  }
}

String _$deviceProfileHash() => r'd06fabf221772065de1b4617b04143bf080e7402';

/// The model directory in the app's private storage (BR4.8).

@ProviderFor(modelStore)
final modelStoreProvider = ModelStoreProvider._();

/// The model directory in the app's private storage (BR4.8).

final class ModelStoreProvider
    extends
        $FunctionalProvider<
          AsyncValue<ModelStore>,
          ModelStore,
          FutureOr<ModelStore>
        >
    with $FutureModifier<ModelStore>, $FutureProvider<ModelStore> {
  /// The model directory in the app's private storage (BR4.8).
  ModelStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'modelStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$modelStoreHash();

  @$internal
  @override
  $FutureProviderElement<ModelStore> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<ModelStore> create(Ref ref) {
    return modelStore(ref);
  }
}

String _$modelStoreHash() => r'7af9bdf6d983752f07cd46ee2a4c73d787c53cb1';

/// The app's one recogniser.

@ProviderFor(recogniserClient)
final recogniserClientProvider = RecogniserClientProvider._();

/// The app's one recogniser.

final class RecogniserClientProvider
    extends
        $FunctionalProvider<
          RecogniserClient,
          RecogniserClient,
          RecogniserClient
        >
    with $Provider<RecogniserClient> {
  /// The app's one recogniser.
  RecogniserClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recogniserClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recogniserClientHash();

  @$internal
  @override
  $ProviderElement<RecogniserClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RecogniserClient create(Ref ref) {
    return recogniserClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecogniserClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecogniserClient>(value),
    );
  }
}

String _$recogniserClientHash() => r'd1e89368686e8965ae0758154cc7a83da193d2c9';

/// Microphone audio.

@ProviderFor(pcmCaptureService)
final pcmCaptureServiceProvider = PcmCaptureServiceProvider._();

/// Microphone audio.

final class PcmCaptureServiceProvider
    extends
        $FunctionalProvider<
          PcmCaptureService,
          PcmCaptureService,
          PcmCaptureService
        >
    with $Provider<PcmCaptureService> {
  /// Microphone audio.
  PcmCaptureServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pcmCaptureServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pcmCaptureServiceHash();

  @$internal
  @override
  $ProviderElement<PcmCaptureService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PcmCaptureService create(Ref ref) {
    return pcmCaptureService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PcmCaptureService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PcmCaptureService>(value),
    );
  }
}

String _$pcmCaptureServiceHash() => r'c68619c186f3d6ded8f79b383ec43329d324b93c';

/// Downloads and removes models. Leftovers of an earlier run are removed
/// when it is first built (BR4.8).

@ProviderFor(modelInstaller)
final modelInstallerProvider = ModelInstallerProvider._();

/// Downloads and removes models. Leftovers of an earlier run are removed
/// when it is first built (BR4.8).

final class ModelInstallerProvider
    extends
        $FunctionalProvider<
          AsyncValue<ModelInstaller>,
          ModelInstaller,
          FutureOr<ModelInstaller>
        >
    with $FutureModifier<ModelInstaller>, $FutureProvider<ModelInstaller> {
  /// Downloads and removes models. Leftovers of an earlier run are removed
  /// when it is first built (BR4.8).
  ModelInstallerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'modelInstallerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$modelInstallerHash();

  @$internal
  @override
  $FutureProviderElement<ModelInstaller> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ModelInstaller> create(Ref ref) {
    return modelInstaller(ref);
  }
}

String _$modelInstallerHash() => r'f5b953ac9556e0a43219b4c2e19a4ffdac798d01';
