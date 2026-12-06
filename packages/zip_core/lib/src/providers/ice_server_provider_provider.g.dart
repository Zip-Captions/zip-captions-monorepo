// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ice_server_provider_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the app's [IceServerProvider].
///
/// No app-startup override needed — the real implementation needs only
/// [turnCredentialServiceProvider] and [iceServerUrls] (the
/// `--dart-define`-overridable STUN/TURN URL list, matching
/// `supabaseUrl`'s pattern).

@ProviderFor(iceServerProvider)
final iceServerProviderProvider = IceServerProviderProvider._();

/// Provides the app's [IceServerProvider].
///
/// No app-startup override needed — the real implementation needs only
/// [turnCredentialServiceProvider] and [iceServerUrls] (the
/// `--dart-define`-overridable STUN/TURN URL list, matching
/// `supabaseUrl`'s pattern).

final class IceServerProviderProvider
    extends
        $FunctionalProvider<
          IceServerProvider,
          IceServerProvider,
          IceServerProvider
        >
    with $Provider<IceServerProvider> {
  /// Provides the app's [IceServerProvider].
  ///
  /// No app-startup override needed — the real implementation needs only
  /// [turnCredentialServiceProvider] and [iceServerUrls] (the
  /// `--dart-define`-overridable STUN/TURN URL list, matching
  /// `supabaseUrl`'s pattern).
  IceServerProviderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'iceServerProviderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$iceServerProviderHash();

  @$internal
  @override
  $ProviderElement<IceServerProvider> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IceServerProvider create(Ref ref) {
    return iceServerProvider(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IceServerProvider value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IceServerProvider>(value),
    );
  }
}

String _$iceServerProviderHash() => r'7eeccdc21551f13e0127e890c24927d86c133fb3';
