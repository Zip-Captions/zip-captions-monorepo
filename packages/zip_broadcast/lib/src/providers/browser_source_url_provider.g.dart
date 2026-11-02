// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'browser_source_url_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Derives the browser source URL from the output target settings browser
/// source port.
///
/// Returns an empty string when browser source is disabled.

@ProviderFor(browserSourceUrl)
final browserSourceUrlProvider = BrowserSourceUrlProvider._();

/// Derives the browser source URL from the output target settings browser
/// source port.
///
/// Returns an empty string when browser source is disabled.

final class BrowserSourceUrlProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// Derives the browser source URL from the output target settings browser
  /// source port.
  ///
  /// Returns an empty string when browser source is disabled.
  BrowserSourceUrlProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'browserSourceUrlProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$browserSourceUrlHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return browserSourceUrl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$browserSourceUrlHash() => r'd24ba091819628d127b80613a51dfcc9ae1d5a14';
