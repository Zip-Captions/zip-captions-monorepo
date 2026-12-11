// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stt_engine_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The registry's default [SttEngine], the device recogniser where there is
/// one. Returns `null` if no engines are registered.
///
/// A downloaded model is chosen per start by the session engine picker.

@ProviderFor(sttEngine)
final sttEngineProvider = SttEngineProvider._();

/// The registry's default [SttEngine], the device recogniser where there is
/// one. Returns `null` if no engines are registered.
///
/// A downloaded model is chosen per start by the session engine picker.

final class SttEngineProvider
    extends $FunctionalProvider<SttEngine?, SttEngine?, SttEngine?>
    with $Provider<SttEngine?> {
  /// The registry's default [SttEngine], the device recogniser where there is
  /// one. Returns `null` if no engines are registered.
  ///
  /// A downloaded model is chosen per start by the session engine picker.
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

String _$sttEngineHash() => r'58762860f39cebe602233fceb5d95dbaf49f3521';
