// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speech_locale_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages the user's speech recognition locale (BR-07, BR-08).
///
/// Phase 0: stub returning a placeholder. Phase 1: queries SttEngine.

@ProviderFor(SpeechLocaleNotifier)
final speechLocaleNotifierProvider = SpeechLocaleNotifierProvider._();

/// Manages the user's speech recognition locale (BR-07, BR-08).
///
/// Phase 0: stub returning a placeholder. Phase 1: queries SttEngine.
final class SpeechLocaleNotifierProvider
    extends $NotifierProvider<SpeechLocaleNotifier, SpeechLocale> {
  /// Manages the user's speech recognition locale (BR-07, BR-08).
  ///
  /// Phase 0: stub returning a placeholder. Phase 1: queries SttEngine.
  SpeechLocaleNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'speechLocaleNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$speechLocaleNotifierHash();

  @$internal
  @override
  SpeechLocaleNotifier create() => SpeechLocaleNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SpeechLocale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SpeechLocale>(value),
    );
  }
}

String _$speechLocaleNotifierHash() =>
    r'c288f7b9bf6772d8debf23931f5d36b4fee59560';

/// Manages the user's speech recognition locale (BR-07, BR-08).
///
/// Phase 0: stub returning a placeholder. Phase 1: queries SttEngine.

abstract class _$SpeechLocaleNotifier extends $Notifier<SpeechLocale> {
  SpeechLocale build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SpeechLocale, SpeechLocale>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SpeechLocale, SpeechLocale>,
              SpeechLocale,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
