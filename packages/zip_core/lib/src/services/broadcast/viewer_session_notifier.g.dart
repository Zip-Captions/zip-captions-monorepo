// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'viewer_session_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The viewer's own session orchestration (fixed shape, Application Design;
/// behaviour designed in `business-logic-model.md` F-7.2-F-7.9).
///
/// One app-lifetime notifier: at most one viewing session, surviving
/// navigation. Every repeated network attempt originates with a user action
/// or the status watch — never with a notifier-owned retry loop
/// (`business-rules.md` Rule 14).

@ProviderFor(ViewerSessionNotifier)
final viewerSessionNotifierProvider = ViewerSessionNotifierProvider._();

/// The viewer's own session orchestration (fixed shape, Application Design;
/// behaviour designed in `business-logic-model.md` F-7.2-F-7.9).
///
/// One app-lifetime notifier: at most one viewing session, surviving
/// navigation. Every repeated network attempt originates with a user action
/// or the status watch — never with a notifier-owned retry loop
/// (`business-rules.md` Rule 14).
final class ViewerSessionNotifierProvider
    extends $NotifierProvider<ViewerSessionNotifier, ViewerSessionState> {
  /// The viewer's own session orchestration (fixed shape, Application Design;
  /// behaviour designed in `business-logic-model.md` F-7.2-F-7.9).
  ///
  /// One app-lifetime notifier: at most one viewing session, surviving
  /// navigation. Every repeated network attempt originates with a user action
  /// or the status watch — never with a notifier-owned retry loop
  /// (`business-rules.md` Rule 14).
  ViewerSessionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'viewerSessionNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$viewerSessionNotifierHash();

  @$internal
  @override
  ViewerSessionNotifier create() => ViewerSessionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ViewerSessionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ViewerSessionState>(value),
    );
  }
}

String _$viewerSessionNotifierHash() =>
    r'1ecc70b80eb37d7a41f28d407d05388d24715b1c';

/// The viewer's own session orchestration (fixed shape, Application Design;
/// behaviour designed in `business-logic-model.md` F-7.2-F-7.9).
///
/// One app-lifetime notifier: at most one viewing session, surviving
/// navigation. Every repeated network attempt originates with a user action
/// or the status watch — never with a notifier-owned retry loop
/// (`business-rules.md` Rule 14).

abstract class _$ViewerSessionNotifier extends $Notifier<ViewerSessionState> {
  ViewerSessionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ViewerSessionState, ViewerSessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ViewerSessionState, ViewerSessionState>,
              ViewerSessionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
