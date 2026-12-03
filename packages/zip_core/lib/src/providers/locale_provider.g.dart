// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locale_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages the user's display locale (BR-06).
///
/// Persistence key: `app_locale` (unprefixed — shared across apps).
///
/// Fallback chain:
/// 1. User-persisted locale
/// 2. Device locale
/// 3. English (`en`)

@ProviderFor(LocaleNotifier)
final localeNotifierProvider = LocaleNotifierProvider._();

/// Manages the user's display locale (BR-06).
///
/// Persistence key: `app_locale` (unprefixed — shared across apps).
///
/// Fallback chain:
/// 1. User-persisted locale
/// 2. Device locale
/// 3. English (`en`)
final class LocaleNotifierProvider
    extends $NotifierProvider<LocaleNotifier, Locale> {
  /// Manages the user's display locale (BR-06).
  ///
  /// Persistence key: `app_locale` (unprefixed — shared across apps).
  ///
  /// Fallback chain:
  /// 1. User-persisted locale
  /// 2. Device locale
  /// 3. English (`en`)
  LocaleNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localeNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localeNotifierHash();

  @$internal
  @override
  LocaleNotifier create() => LocaleNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale>(value),
    );
  }
}

String _$localeNotifierHash() => r'639d137f7e61f4816bf9fea3938203c3f640053d';

/// Manages the user's display locale (BR-06).
///
/// Persistence key: `app_locale` (unprefixed — shared across apps).
///
/// Fallback chain:
/// 1. User-persisted locale
/// 2. Device locale
/// 3. English (`en`)

abstract class _$LocaleNotifier extends $Notifier<Locale> {
  Locale build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Locale, Locale>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Locale, Locale>,
              Locale,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
