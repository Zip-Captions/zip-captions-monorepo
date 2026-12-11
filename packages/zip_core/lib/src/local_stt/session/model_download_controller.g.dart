// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_download_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Offers and runs model downloads. The state is the progress of each model
/// being downloaded or just failed, by model id, so that it outlives the view
/// that started it (BR4.3).

@ProviderFor(ModelDownloadController)
final modelDownloadControllerProvider = ModelDownloadControllerProvider._();

/// Offers and runs model downloads. The state is the progress of each model
/// being downloaded or just failed, by model id, so that it outlives the view
/// that started it (BR4.3).
final class ModelDownloadControllerProvider
    extends
        $NotifierProvider<
          ModelDownloadController,
          Map<String, InstallProgress>
        > {
  /// Offers and runs model downloads. The state is the progress of each model
  /// being downloaded or just failed, by model id, so that it outlives the view
  /// that started it (BR4.3).
  ModelDownloadControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'modelDownloadControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$modelDownloadControllerHash();

  @$internal
  @override
  ModelDownloadController create() => ModelDownloadController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, InstallProgress> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, InstallProgress>>(value),
    );
  }
}

String _$modelDownloadControllerHash() =>
    r'6d1f57ff87a2f6b13abc16b2b7c7b8ac30cb7d9e';

/// Offers and runs model downloads. The state is the progress of each model
/// being downloaded or just failed, by model id, so that it outlives the view
/// that started it (BR4.3).

abstract class _$ModelDownloadController
    extends $Notifier<Map<String, InstallProgress>> {
  Map<String, InstallProgress> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<Map<String, InstallProgress>, Map<String, InstallProgress>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Map<String, InstallProgress>,
                Map<String, InstallProgress>
              >,
              Map<String, InstallProgress>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
