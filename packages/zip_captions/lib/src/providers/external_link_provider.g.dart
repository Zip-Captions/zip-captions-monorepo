// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'external_link_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Hands a URI to the platform's external application.
///
/// Kept behind a provider so the Settings screen's link is testable without a
/// platform channel. A refusal (no browser, a blocked scheme) reports `false`
/// rather than throwing; nothing about the URI is logged, so no user text can
/// reach a log through this path.

@ProviderFor(externalLinkOpener)
final externalLinkOpenerProvider = ExternalLinkOpenerProvider._();

/// Hands a URI to the platform's external application.
///
/// Kept behind a provider so the Settings screen's link is testable without a
/// platform channel. A refusal (no browser, a blocked scheme) reports `false`
/// rather than throwing; nothing about the URI is logged, so no user text can
/// reach a log through this path.

final class ExternalLinkOpenerProvider
    extends
        $FunctionalProvider<
          ExternalLinkOpener,
          ExternalLinkOpener,
          ExternalLinkOpener
        >
    with $Provider<ExternalLinkOpener> {
  /// Hands a URI to the platform's external application.
  ///
  /// Kept behind a provider so the Settings screen's link is testable without a
  /// platform channel. A refusal (no browser, a blocked scheme) reports `false`
  /// rather than throwing; nothing about the URI is logged, so no user text can
  /// reach a log through this path.
  ExternalLinkOpenerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'externalLinkOpenerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$externalLinkOpenerHash();

  @$internal
  @override
  $ProviderElement<ExternalLinkOpener> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExternalLinkOpener create(Ref ref) {
    return externalLinkOpener(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExternalLinkOpener value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExternalLinkOpener>(value),
    );
  }
}

String _$externalLinkOpenerHash() =>
    r'52f117d4d79fee7369d44ef0220ac291cac5499b';
