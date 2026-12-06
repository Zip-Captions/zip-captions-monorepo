// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stt_engine_registry_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Singleton [SttEngineRegistry] instance for the app lifetime.
///
/// Concrete STT engines are registered in Unit 2.

@ProviderFor(sttEngineRegistry)
final sttEngineRegistryProvider = SttEngineRegistryProvider._();

/// Singleton [SttEngineRegistry] instance for the app lifetime.
///
/// Concrete STT engines are registered in Unit 2.

final class SttEngineRegistryProvider
    extends
        $FunctionalProvider<
          SttEngineRegistry,
          SttEngineRegistry,
          SttEngineRegistry
        >
    with $Provider<SttEngineRegistry> {
  /// Singleton [SttEngineRegistry] instance for the app lifetime.
  ///
  /// Concrete STT engines are registered in Unit 2.
  SttEngineRegistryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sttEngineRegistryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sttEngineRegistryHash();

  @$internal
  @override
  $ProviderElement<SttEngineRegistry> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SttEngineRegistry create(Ref ref) {
    return sttEngineRegistry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SttEngineRegistry value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SttEngineRegistry>(value),
    );
  }
}

String _$sttEngineRegistryHash() => r'77ec533587a7b18c43d9f89f8afe55f942a64b63';
