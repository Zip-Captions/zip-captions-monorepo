// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_resolver_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the app's [BroadcastResolver].
///
/// No app-startup override needed — the real implementation needs only
/// [supabaseClientProvider] and [signalingServiceProvider].

@ProviderFor(broadcastResolver)
final broadcastResolverProvider = BroadcastResolverProvider._();

/// Provides the app's [BroadcastResolver].
///
/// No app-startup override needed — the real implementation needs only
/// [supabaseClientProvider] and [signalingServiceProvider].

final class BroadcastResolverProvider
    extends
        $FunctionalProvider<
          BroadcastResolver,
          BroadcastResolver,
          BroadcastResolver
        >
    with $Provider<BroadcastResolver> {
  /// Provides the app's [BroadcastResolver].
  ///
  /// No app-startup override needed — the real implementation needs only
  /// [supabaseClientProvider] and [signalingServiceProvider].
  BroadcastResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'broadcastResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$broadcastResolverHash();

  @$internal
  @override
  $ProviderElement<BroadcastResolver> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BroadcastResolver create(Ref ref) {
    return broadcastResolver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BroadcastResolver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BroadcastResolver>(value),
    );
  }
}

String _$broadcastResolverHash() => r'277889330c6695977d9883dd0ffb094a70c86e42';
