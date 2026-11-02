// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wake_lock_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// SharedPreferences-backed provider for [WakeLockSettings].

@ProviderFor(WakeLockSettingsNotifier)
final wakeLockSettingsNotifierProvider = WakeLockSettingsNotifierProvider._();

/// SharedPreferences-backed provider for [WakeLockSettings].
final class WakeLockSettingsNotifierProvider
    extends $NotifierProvider<WakeLockSettingsNotifier, WakeLockSettings> {
  /// SharedPreferences-backed provider for [WakeLockSettings].
  WakeLockSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wakeLockSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wakeLockSettingsNotifierHash();

  @$internal
  @override
  WakeLockSettingsNotifier create() => WakeLockSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WakeLockSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WakeLockSettings>(value),
    );
  }
}

String _$wakeLockSettingsNotifierHash() =>
    r'32644a29722a3f91101313d1e1b9a0cbf92f6e38';

/// SharedPreferences-backed provider for [WakeLockSettings].

abstract class _$WakeLockSettingsNotifier extends $Notifier<WakeLockSettings> {
  WakeLockSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WakeLockSettings, WakeLockSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WakeLockSettings, WakeLockSettings>,
              WakeLockSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
