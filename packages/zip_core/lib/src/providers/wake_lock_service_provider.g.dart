// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wake_lock_service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the singleton [WakeLockService].
///
/// Defaults to [WakelockPlusService]. Can be overridden in tests.

@ProviderFor(wakeLockService)
final wakeLockServiceProvider = WakeLockServiceProvider._();

/// Provides the singleton [WakeLockService].
///
/// Defaults to [WakelockPlusService]. Can be overridden in tests.

final class WakeLockServiceProvider
    extends
        $FunctionalProvider<WakeLockService, WakeLockService, WakeLockService>
    with $Provider<WakeLockService> {
  /// Provides the singleton [WakeLockService].
  ///
  /// Defaults to [WakelockPlusService]. Can be overridden in tests.
  WakeLockServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wakeLockServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wakeLockServiceHash();

  @$internal
  @override
  $ProviderElement<WakeLockService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WakeLockService create(Ref ref) {
    return wakeLockService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WakeLockService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WakeLockService>(value),
    );
  }
}

String _$wakeLockServiceHash() => r'1d050fd54ba645a1d9634de5d2f1a1cc92df0da6';
