// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_locale_id_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// User-selected locale ID for speech recognition, persisted in
/// SharedPreferences.
///
/// `null` means no explicit selection — the app uses the fallback locale.

@ProviderFor(ActiveLocaleIdNotifier)
final activeLocaleIdNotifierProvider = ActiveLocaleIdNotifierProvider._();

/// User-selected locale ID for speech recognition, persisted in
/// SharedPreferences.
///
/// `null` means no explicit selection — the app uses the fallback locale.
final class ActiveLocaleIdNotifierProvider
    extends $NotifierProvider<ActiveLocaleIdNotifier, String?> {
  /// User-selected locale ID for speech recognition, persisted in
  /// SharedPreferences.
  ///
  /// `null` means no explicit selection — the app uses the fallback locale.
  ActiveLocaleIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeLocaleIdNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeLocaleIdNotifierHash();

  @$internal
  @override
  ActiveLocaleIdNotifier create() => ActiveLocaleIdNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$activeLocaleIdNotifierHash() =>
    r'383e1ec3f8c74b9af7dcc1896c74e8fdd0c6f9c5';

/// User-selected locale ID for speech recognition, persisted in
/// SharedPreferences.
///
/// `null` means no explicit selection — the app uses the fallback locale.

abstract class _$ActiveLocaleIdNotifier extends $Notifier<String?> {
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
