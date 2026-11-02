// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_stop_reason_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The reason the session that most recently stopped was stopped by the app.
///
/// `null` means the stop was not an app-initiated one (the user's Stop, an
/// engine error, a refused resume), or the reason has been consumed. The
/// recording notifier writes it just before the stopped state is published;
/// `RecordingScreen` calls [take] when the state becomes stopped. Like the
/// transcript save outcome, it lets the screen show a one-time notice without
/// any `RecordingState` or `RecordingStateNotifier` API change.
///
/// Kept alive for the app lifetime. Carries an enum only, never any
/// recognised text.

@ProviderFor(SessionStopReasonNotifier)
final sessionStopReasonNotifierProvider = SessionStopReasonNotifierProvider._();

/// The reason the session that most recently stopped was stopped by the app.
///
/// `null` means the stop was not an app-initiated one (the user's Stop, an
/// engine error, a refused resume), or the reason has been consumed. The
/// recording notifier writes it just before the stopped state is published;
/// `RecordingScreen` calls [take] when the state becomes stopped. Like the
/// transcript save outcome, it lets the screen show a one-time notice without
/// any `RecordingState` or `RecordingStateNotifier` API change.
///
/// Kept alive for the app lifetime. Carries an enum only, never any
/// recognised text.
final class SessionStopReasonNotifierProvider
    extends $NotifierProvider<SessionStopReasonNotifier, SessionStopReason?> {
  /// The reason the session that most recently stopped was stopped by the app.
  ///
  /// `null` means the stop was not an app-initiated one (the user's Stop, an
  /// engine error, a refused resume), or the reason has been consumed. The
  /// recording notifier writes it just before the stopped state is published;
  /// `RecordingScreen` calls [take] when the state becomes stopped. Like the
  /// transcript save outcome, it lets the screen show a one-time notice without
  /// any `RecordingState` or `RecordingStateNotifier` API change.
  ///
  /// Kept alive for the app lifetime. Carries an enum only, never any
  /// recognised text.
  SessionStopReasonNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionStopReasonNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionStopReasonNotifierHash();

  @$internal
  @override
  SessionStopReasonNotifier create() => SessionStopReasonNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionStopReason? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionStopReason?>(value),
    );
  }
}

String _$sessionStopReasonNotifierHash() =>
    r'032174a8b59f7b03a1771f9c4b7a5f9285cc9e55';

/// The reason the session that most recently stopped was stopped by the app.
///
/// `null` means the stop was not an app-initiated one (the user's Stop, an
/// engine error, a refused resume), or the reason has been consumed. The
/// recording notifier writes it just before the stopped state is published;
/// `RecordingScreen` calls [take] when the state becomes stopped. Like the
/// transcript save outcome, it lets the screen show a one-time notice without
/// any `RecordingState` or `RecordingStateNotifier` API change.
///
/// Kept alive for the app lifetime. Carries an enum only, never any
/// recognised text.

abstract class _$SessionStopReasonNotifier
    extends $Notifier<SessionStopReason?> {
  SessionStopReason? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SessionStopReason?, SessionStopReason?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SessionStopReason?, SessionStopReason?>,
              SessionStopReason?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
