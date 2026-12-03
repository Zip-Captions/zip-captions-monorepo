// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_settings_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for a pre-initialized [SharedPreferences] instance.
///
/// Must be overridden in the app's `ProviderScope` with a pre-initialized
/// instance. In tests, use `SharedPreferences.setMockInitialValues()` before
/// creating the `ProviderContainer`.

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// Provider for a pre-initialized [SharedPreferences] instance.
///
/// Must be overridden in the app's `ProviderScope` with a pre-initialized
/// instance. In tests, use `SharedPreferences.setMockInitialValues()` before
/// creating the `ProviderContainer`.

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// Provider for a pre-initialized [SharedPreferences] instance.
  ///
  /// Must be overridden in the app's `ProviderScope` with a pre-initialized
  /// instance. In tests, use `SharedPreferences.setMockInitialValues()` before
  /// creating the `ProviderContainer`.
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'99dc291a066f4625c5b0713dfe47d7c14d7f0720';
