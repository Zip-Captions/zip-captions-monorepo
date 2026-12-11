// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'silence_policy_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's default policy. Zip Broadcast overrides it with off and pause.

@ProviderFor(silenceDefaults)
final silenceDefaultsProvider = SilenceDefaultsProvider._();

/// The app's default policy. Zip Broadcast overrides it with off and pause.

final class SilenceDefaultsProvider
    extends $FunctionalProvider<SilencePolicy, SilencePolicy, SilencePolicy>
    with $Provider<SilencePolicy> {
  /// The app's default policy. Zip Broadcast overrides it with off and pause.
  SilenceDefaultsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'silenceDefaultsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$silenceDefaultsHash();

  @$internal
  @override
  $ProviderElement<SilencePolicy> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SilencePolicy create(Ref ref) {
    return silenceDefaults(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SilencePolicy value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SilencePolicy>(value),
    );
  }
}

String _$silenceDefaultsHash() => r'66008f061da7b640d966adad3623000ce29ccd0f';

/// The persisted silence setting (BR8.1, BR8.5).

@ProviderFor(SilencePolicyNotifier)
final silencePolicyNotifierProvider = SilencePolicyNotifierProvider._();

/// The persisted silence setting (BR8.1, BR8.5).
final class SilencePolicyNotifierProvider
    extends $NotifierProvider<SilencePolicyNotifier, SilencePolicy> {
  /// The persisted silence setting (BR8.1, BR8.5).
  SilencePolicyNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'silencePolicyNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$silencePolicyNotifierHash();

  @$internal
  @override
  SilencePolicyNotifier create() => SilencePolicyNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SilencePolicy value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SilencePolicy>(value),
    );
  }
}

String _$silencePolicyNotifierHash() =>
    r'4ca91608e672b86dfc04300a3a7b0345b574b282';

/// The persisted silence setting (BR8.1, BR8.5).

abstract class _$SilencePolicyNotifier extends $Notifier<SilencePolicy> {
  SilencePolicy build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SilencePolicy, SilencePolicy>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SilencePolicy, SilencePolicy>,
              SilencePolicy,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
