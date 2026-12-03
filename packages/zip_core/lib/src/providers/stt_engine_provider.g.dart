// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stt_engine_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Resolves the active [SttEngine] from the registry.
///
/// Uses [activeEngineIdNotifierProvider] to pick the user-selected engine.
/// Falls back to `SttEngineRegistry.defaultEngine` when no explicit selection
/// exists. Returns `null` if no engines are registered.

@ProviderFor(sttEngine)
final sttEngineProvider = SttEngineProvider._();

/// Resolves the active [SttEngine] from the registry.
///
/// Uses [activeEngineIdNotifierProvider] to pick the user-selected engine.
/// Falls back to `SttEngineRegistry.defaultEngine` when no explicit selection
/// exists. Returns `null` if no engines are registered.

final class SttEngineProvider
    extends $FunctionalProvider<SttEngine?, SttEngine?, SttEngine?>
    with $Provider<SttEngine?> {
  /// Resolves the active [SttEngine] from the registry.
  ///
  /// Uses [activeEngineIdNotifierProvider] to pick the user-selected engine.
  /// Falls back to `SttEngineRegistry.defaultEngine` when no explicit selection
  /// exists. Returns `null` if no engines are registered.
  SttEngineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sttEngineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sttEngineHash();

  @$internal
  @override
  $ProviderElement<SttEngine?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SttEngine? create(Ref ref) {
    return sttEngine(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SttEngine? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SttEngine?>(value),
    );
  }
}

String _$sttEngineHash() => r'8e7c4f379b4eb6c9c421259836bcd52d800064c7';
