// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'captioning_starter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The [CaptioningStarter] seam (Functional Design Q1). Default value
/// wraps `zip_captions`' single-engine `RecordingStateNotifier`;
/// `zip_broadcast`'s `main.dart` overrides this with a
/// `BroadcastRecordingNotifier`-backed implementation (same override
/// pattern as `authServiceProvider`/`supabaseClientProvider`, Unit 2).

@ProviderFor(captioningStarter)
final captioningStarterProvider = CaptioningStarterProvider._();

/// The [CaptioningStarter] seam (Functional Design Q1). Default value
/// wraps `zip_captions`' single-engine `RecordingStateNotifier`;
/// `zip_broadcast`'s `main.dart` overrides this with a
/// `BroadcastRecordingNotifier`-backed implementation (same override
/// pattern as `authServiceProvider`/`supabaseClientProvider`, Unit 2).

final class CaptioningStarterProvider
    extends
        $FunctionalProvider<
          CaptioningStarter,
          CaptioningStarter,
          CaptioningStarter
        >
    with $Provider<CaptioningStarter> {
  /// The [CaptioningStarter] seam (Functional Design Q1). Default value
  /// wraps `zip_captions`' single-engine `RecordingStateNotifier`;
  /// `zip_broadcast`'s `main.dart` overrides this with a
  /// `BroadcastRecordingNotifier`-backed implementation (same override
  /// pattern as `authServiceProvider`/`supabaseClientProvider`, Unit 2).
  CaptioningStarterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'captioningStarterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$captioningStarterHash();

  @$internal
  @override
  $ProviderElement<CaptioningStarter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CaptioningStarter create(Ref ref) {
    return captioningStarter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CaptioningStarter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CaptioningStarter>(value),
    );
  }
}

String _$captioningStarterHash() => r'e30a35a9a6bd7b2d5f35a3cb9c44840daad34282';
