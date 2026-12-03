// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages [ObsSettings] persistence.
///
/// Host and port are stored in `SharedPreferences` (`obs.host`, `obs.port`).
/// Password is stored in `FlutterSecureStorage` key `obs.password` — never
/// logged (SEC-U3.2).

@ProviderFor(ObsSettingsNotifier)
final obsSettingsNotifierProvider = ObsSettingsNotifierProvider._();

/// Manages [ObsSettings] persistence.
///
/// Host and port are stored in `SharedPreferences` (`obs.host`, `obs.port`).
/// Password is stored in `FlutterSecureStorage` key `obs.password` — never
/// logged (SEC-U3.2).
final class ObsSettingsNotifierProvider
    extends $NotifierProvider<ObsSettingsNotifier, ObsSettings> {
  /// Manages [ObsSettings] persistence.
  ///
  /// Host and port are stored in `SharedPreferences` (`obs.host`, `obs.port`).
  /// Password is stored in `FlutterSecureStorage` key `obs.password` — never
  /// logged (SEC-U3.2).
  ObsSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'obsSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$obsSettingsNotifierHash();

  @$internal
  @override
  ObsSettingsNotifier create() => ObsSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ObsSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ObsSettings>(value),
    );
  }
}

String _$obsSettingsNotifierHash() =>
    r'5641e5a6d39b1a23bc955f3af573ae2dcf5772db';

/// Manages [ObsSettings] persistence.
///
/// Host and port are stored in `SharedPreferences` (`obs.host`, `obs.port`).
/// Password is stored in `FlutterSecureStorage` key `obs.password` — never
/// logged (SEC-U3.2).

abstract class _$ObsSettingsNotifier extends $Notifier<ObsSettings> {
  ObsSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ObsSettings, ObsSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ObsSettings, ObsSettings>,
              ObsSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Manages [OutputTargetSettings] persistence via `SharedPreferences`.

@ProviderFor(OutputTargetSettingsNotifier)
final outputTargetSettingsNotifierProvider =
    OutputTargetSettingsNotifierProvider._();

/// Manages [OutputTargetSettings] persistence via `SharedPreferences`.
final class OutputTargetSettingsNotifierProvider
    extends
        $NotifierProvider<OutputTargetSettingsNotifier, OutputTargetSettings> {
  /// Manages [OutputTargetSettings] persistence via `SharedPreferences`.
  OutputTargetSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outputTargetSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outputTargetSettingsNotifierHash();

  @$internal
  @override
  OutputTargetSettingsNotifier create() => OutputTargetSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutputTargetSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutputTargetSettings>(value),
    );
  }
}

String _$outputTargetSettingsNotifierHash() =>
    r'c60213711023fe8188da4dcebb591753be6634df';

/// Manages [OutputTargetSettings] persistence via `SharedPreferences`.

abstract class _$OutputTargetSettingsNotifier
    extends $Notifier<OutputTargetSettings> {
  OutputTargetSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<OutputTargetSettings, OutputTargetSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OutputTargetSettings, OutputTargetSettings>,
              OutputTargetSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
