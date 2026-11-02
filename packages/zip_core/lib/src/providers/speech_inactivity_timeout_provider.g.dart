// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speech_inactivity_timeout_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The inactivity timeout in force (BR-U10-52).
///
/// Returns [defaultSpeechInactivityTimeout]. A future user setting overrides
/// this provider; the recording notifier and the notice read it and nothing
/// else.

@ProviderFor(speechInactivityTimeout)
final speechInactivityTimeoutProvider = SpeechInactivityTimeoutProvider._();

/// The inactivity timeout in force (BR-U10-52).
///
/// Returns [defaultSpeechInactivityTimeout]. A future user setting overrides
/// this provider; the recording notifier and the notice read it and nothing
/// else.

final class SpeechInactivityTimeoutProvider
    extends $FunctionalProvider<Duration, Duration, Duration>
    with $Provider<Duration> {
  /// The inactivity timeout in force (BR-U10-52).
  ///
  /// Returns [defaultSpeechInactivityTimeout]. A future user setting overrides
  /// this provider; the recording notifier and the notice read it and nothing
  /// else.
  SpeechInactivityTimeoutProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'speechInactivityTimeoutProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$speechInactivityTimeoutHash();

  @$internal
  @override
  $ProviderElement<Duration> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Duration create(Ref ref) {
    return speechInactivityTimeout(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Duration value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Duration>(value),
    );
  }
}

String _$speechInactivityTimeoutHash() =>
    r'bc8f77d30eea6eb56bd76a6c91d59e57c9d8eb23';
