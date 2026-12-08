// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_settings_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads and persists [BroadcastSettings] (Phase 1 settings pattern — load
/// on build, persist on update). Read by `BroadcastSetupScreen`
/// (two-way bound form) and `BroadcastSessionNotifier` (`goLive()` reads
/// the current settings; it never writes them).

@ProviderFor(BroadcastSettingsNotifier)
final broadcastSettingsNotifierProvider = BroadcastSettingsNotifierProvider._();

/// Loads and persists [BroadcastSettings] (Phase 1 settings pattern — load
/// on build, persist on update). Read by `BroadcastSetupScreen`
/// (two-way bound form) and `BroadcastSessionNotifier` (`goLive()` reads
/// the current settings; it never writes them).
final class BroadcastSettingsNotifierProvider
    extends $NotifierProvider<BroadcastSettingsNotifier, BroadcastSettings> {
  /// Loads and persists [BroadcastSettings] (Phase 1 settings pattern — load
  /// on build, persist on update). Read by `BroadcastSetupScreen`
  /// (two-way bound form) and `BroadcastSessionNotifier` (`goLive()` reads
  /// the current settings; it never writes them).
  BroadcastSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'broadcastSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$broadcastSettingsNotifierHash();

  @$internal
  @override
  BroadcastSettingsNotifier create() => BroadcastSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BroadcastSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BroadcastSettings>(value),
    );
  }
}

String _$broadcastSettingsNotifierHash() =>
    r'30776eb2656d1885dd4bd368df41abeae72ede11';

/// Loads and persists [BroadcastSettings] (Phase 1 settings pattern — load
/// on build, persist on update). Read by `BroadcastSetupScreen`
/// (two-way bound form) and `BroadcastSessionNotifier` (`goLive()` reads
/// the current settings; it never writes them).

abstract class _$BroadcastSettingsNotifier
    extends $Notifier<BroadcastSettings> {
  BroadcastSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BroadcastSettings, BroadcastSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BroadcastSettings, BroadcastSettings>,
              BroadcastSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
