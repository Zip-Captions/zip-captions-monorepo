// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sherpa_model_manager_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the singleton [SherpaModelManager].
///
/// Configures [Dio] with PERF-U2.3 timeouts and resolves the platform
/// storage directory.

@ProviderFor(sherpaModelManager)
final sherpaModelManagerProvider = SherpaModelManagerProvider._();

/// Provides the singleton [SherpaModelManager].
///
/// Configures [Dio] with PERF-U2.3 timeouts and resolves the platform
/// storage directory.

final class SherpaModelManagerProvider
    extends
        $FunctionalProvider<
          AsyncValue<SherpaModelManager>,
          SherpaModelManager,
          FutureOr<SherpaModelManager>
        >
    with
        $FutureModifier<SherpaModelManager>,
        $FutureProvider<SherpaModelManager> {
  /// Provides the singleton [SherpaModelManager].
  ///
  /// Configures [Dio] with PERF-U2.3 timeouts and resolves the platform
  /// storage directory.
  SherpaModelManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sherpaModelManagerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sherpaModelManagerHash();

  @$internal
  @override
  $FutureProviderElement<SherpaModelManager> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SherpaModelManager> create(Ref ref) {
    return sherpaModelManager(ref);
  }
}

String _$sherpaModelManagerHash() =>
    r'75acdf4b317cd8e4900bc6b8078d813f6b967385';
