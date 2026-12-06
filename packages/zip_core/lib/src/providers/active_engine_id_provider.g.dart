// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_engine_id_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// User-selected STT engine ID, persisted in SharedPreferences.
///
/// `null` means no explicit selection — the app uses the default engine.

@ProviderFor(ActiveEngineIdNotifier)
final activeEngineIdNotifierProvider = ActiveEngineIdNotifierProvider._();

/// User-selected STT engine ID, persisted in SharedPreferences.
///
/// `null` means no explicit selection — the app uses the default engine.
final class ActiveEngineIdNotifierProvider
    extends $NotifierProvider<ActiveEngineIdNotifier, String?> {
  /// User-selected STT engine ID, persisted in SharedPreferences.
  ///
  /// `null` means no explicit selection — the app uses the default engine.
  ActiveEngineIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeEngineIdNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeEngineIdNotifierHash();

  @$internal
  @override
  ActiveEngineIdNotifier create() => ActiveEngineIdNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$activeEngineIdNotifierHash() =>
    r'9d60c97830869875eee1f6c625f76e6e7fe5fac4';

/// User-selected STT engine ID, persisted in SharedPreferences.
///
/// `null` means no explicit selection — the app uses the default engine.

abstract class _$ActiveEngineIdNotifier extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
