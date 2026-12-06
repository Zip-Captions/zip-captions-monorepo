// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stop_finalise_timeout_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The bound on Stop in force (BR-U10-58).
///
/// Returns [defaultStopFinaliseTimeout]. It follows
/// `speechInactivityTimeoutProvider`: the recording notifier reads it and
/// nothing else, and a test overrides it.

@ProviderFor(stopFinaliseTimeout)
final stopFinaliseTimeoutProvider = StopFinaliseTimeoutProvider._();

/// The bound on Stop in force (BR-U10-58).
///
/// Returns [defaultStopFinaliseTimeout]. It follows
/// `speechInactivityTimeoutProvider`: the recording notifier reads it and
/// nothing else, and a test overrides it.

final class StopFinaliseTimeoutProvider
    extends $FunctionalProvider<Duration, Duration, Duration>
    with $Provider<Duration> {
  /// The bound on Stop in force (BR-U10-58).
  ///
  /// Returns [defaultStopFinaliseTimeout]. It follows
  /// `speechInactivityTimeoutProvider`: the recording notifier reads it and
  /// nothing else, and a test overrides it.
  StopFinaliseTimeoutProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stopFinaliseTimeoutProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stopFinaliseTimeoutHash();

  @$internal
  @override
  $ProviderElement<Duration> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Duration create(Ref ref) {
    return stopFinaliseTimeout(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Duration value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Duration>(value),
    );
  }
}

String _$stopFinaliseTimeoutHash() =>
    r'8de34940e7b03eec914eaccbc515245645e26272';
