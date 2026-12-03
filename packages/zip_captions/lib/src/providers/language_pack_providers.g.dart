// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language_pack_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The language-pack service (Amendment 04).
///
/// Wired to `MethodChannelLanguagePackService` in `runZipCaptions`; a test
/// overrides it with a fake. Reading it unwired is a programming error, which
/// the panel treats as an `unknown` status rather than a crash.

@ProviderFor(languagePackService)
final languagePackServiceProvider = LanguagePackServiceProvider._();

/// The language-pack service (Amendment 04).
///
/// Wired to `MethodChannelLanguagePackService` in `runZipCaptions`; a test
/// overrides it with a fake. Reading it unwired is a programming error, which
/// the panel treats as an `unknown` status rather than a crash.

final class LanguagePackServiceProvider
    extends
        $FunctionalProvider<
          LanguagePackService,
          LanguagePackService,
          LanguagePackService
        >
    with $Provider<LanguagePackService> {
  /// The language-pack service (Amendment 04).
  ///
  /// Wired to `MethodChannelLanguagePackService` in `runZipCaptions`; a test
  /// overrides it with a fake. Reading it unwired is a programming error, which
  /// the panel treats as an `unknown` status rather than a crash.
  LanguagePackServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'languagePackServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$languagePackServiceHash();

  @$internal
  @override
  $ProviderElement<LanguagePackService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LanguagePackService create(Ref ref) {
    return languagePackService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LanguagePackService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LanguagePackService>(value),
    );
  }
}

String _$languagePackServiceHash() =>
    r'7c93b7c0dd04cc3dae11a6a161f0cc6876854608';

/// The OS version the panel decides on (TP-28): the iOS major version, or
/// null when unreadable. Android's SDK level is never needed: the panel's
/// Android answer does not depend on it, so it reads null there.
///
/// An injectable value, so a test can pin any version without a platform.

@ProviderFor(languagePackOsVersion)
final languagePackOsVersionProvider = LanguagePackOsVersionProvider._();

/// The OS version the panel decides on (TP-28): the iOS major version, or
/// null when unreadable. Android's SDK level is never needed: the panel's
/// Android answer does not depend on it, so it reads null there.
///
/// An injectable value, so a test can pin any version without a platform.

final class LanguagePackOsVersionProvider
    extends $FunctionalProvider<int?, int?, int?>
    with $Provider<int?> {
  /// The OS version the panel decides on (TP-28): the iOS major version, or
  /// null when unreadable. Android's SDK level is never needed: the panel's
  /// Android answer does not depend on it, so it reads null there.
  ///
  /// An injectable value, so a test can pin any version without a platform.
  LanguagePackOsVersionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'languagePackOsVersionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$languagePackOsVersionHash();

  @$internal
  @override
  $ProviderElement<int?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int? create(Ref ref) {
    return languagePackOsVersion(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int?>(value),
    );
  }
}

String _$languagePackOsVersionHash() =>
    r'c3451c2df4c55a0337df31794392d92c53c849bb';
