// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stt_session_manager_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the singleton [SttSessionManager].

@ProviderFor(sttSessionManager)
final sttSessionManagerProvider = SttSessionManagerProvider._();

/// Provides the singleton [SttSessionManager].

final class SttSessionManagerProvider
    extends
        $FunctionalProvider<
          SttSessionManager,
          SttSessionManager,
          SttSessionManager
        >
    with $Provider<SttSessionManager> {
  /// Provides the singleton [SttSessionManager].
  SttSessionManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sttSessionManagerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sttSessionManagerHash();

  @$internal
  @override
  $ProviderElement<SttSessionManager> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SttSessionManager create(Ref ref) {
    return sttSessionManager(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SttSessionManager value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SttSessionManager>(value),
    );
  }
}

String _$sttSessionManagerHash() => r'45b1fa5448308ed31da3cbd72153ea9e963e30c2';
