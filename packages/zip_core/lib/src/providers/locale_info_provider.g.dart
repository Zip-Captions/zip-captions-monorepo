// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locale_info_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Exposes the list of locales available for speech recognition.
///
/// Queries the active `SttEngine`'s `supportedLocales()`. Returns an empty
/// list when no engine is available.

@ProviderFor(localeInfo)
final localeInfoProvider = LocaleInfoProvider._();

/// Exposes the list of locales available for speech recognition.
///
/// Queries the active `SttEngine`'s `supportedLocales()`. Returns an empty
/// list when no engine is available.

final class LocaleInfoProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SpeechLocale>>,
          List<SpeechLocale>,
          FutureOr<List<SpeechLocale>>
        >
    with
        $FutureModifier<List<SpeechLocale>>,
        $FutureProvider<List<SpeechLocale>> {
  /// Exposes the list of locales available for speech recognition.
  ///
  /// Queries the active `SttEngine`'s `supportedLocales()`. Returns an empty
  /// list when no engine is available.
  LocaleInfoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localeInfoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localeInfoHash();

  @$internal
  @override
  $FutureProviderElement<List<SpeechLocale>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SpeechLocale>> create(Ref ref) {
    return localeInfo(ref);
  }
}

String _$localeInfoHash() => r'9a54500405095b7b87b551978daf772cfefd3581';
