// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_identity_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the app's [BroadcastIdentityRepository].
///
/// Unlike `authServiceProvider`/`audioDeviceServiceProvider`, this doesn't
/// need an app-startup override — the real implementation needs only
/// [supabaseClientProvider], already resolvable here.

@ProviderFor(broadcastIdentityRepository)
final broadcastIdentityRepositoryProvider =
    BroadcastIdentityRepositoryProvider._();

/// Provides the app's [BroadcastIdentityRepository].
///
/// Unlike `authServiceProvider`/`audioDeviceServiceProvider`, this doesn't
/// need an app-startup override — the real implementation needs only
/// [supabaseClientProvider], already resolvable here.

final class BroadcastIdentityRepositoryProvider
    extends
        $FunctionalProvider<
          BroadcastIdentityRepository,
          BroadcastIdentityRepository,
          BroadcastIdentityRepository
        >
    with $Provider<BroadcastIdentityRepository> {
  /// Provides the app's [BroadcastIdentityRepository].
  ///
  /// Unlike `authServiceProvider`/`audioDeviceServiceProvider`, this doesn't
  /// need an app-startup override — the real implementation needs only
  /// [supabaseClientProvider], already resolvable here.
  BroadcastIdentityRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'broadcastIdentityRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$broadcastIdentityRepositoryHash();

  @$internal
  @override
  $ProviderElement<BroadcastIdentityRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BroadcastIdentityRepository create(Ref ref) {
    return broadcastIdentityRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BroadcastIdentityRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BroadcastIdentityRepository>(value),
    );
  }
}

String _$broadcastIdentityRepositoryHash() =>
    r'98534a5f52638cf06c9aa2754f6c8a22364e6699';
