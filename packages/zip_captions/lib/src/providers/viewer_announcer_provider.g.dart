// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'viewer_announcer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Default announcer: a polite semantic announcement in left-to-right order.

@ProviderFor(viewerAnnouncer)
final viewerAnnouncerProvider = ViewerAnnouncerProvider._();

/// Default announcer: a polite semantic announcement in left-to-right order.

final class ViewerAnnouncerProvider
    extends
        $FunctionalProvider<ViewerAnnouncer, ViewerAnnouncer, ViewerAnnouncer>
    with $Provider<ViewerAnnouncer> {
  /// Default announcer: a polite semantic announcement in left-to-right order.
  ViewerAnnouncerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'viewerAnnouncerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$viewerAnnouncerHash();

  @$internal
  @override
  $ProviderElement<ViewerAnnouncer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ViewerAnnouncer create(Ref ref) {
    return viewerAnnouncer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ViewerAnnouncer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ViewerAnnouncer>(value),
    );
  }
}

String _$viewerAnnouncerHash() => r'b7c14e9e839915d167b96da1e5429aa5a2cea21c';
