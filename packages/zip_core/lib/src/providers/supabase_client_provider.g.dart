// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supabase_client_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the app's [SupabaseClient].
///
/// The concrete client is registered at app startup via provider overrides,
/// after `Supabase.initialize` (see each app's `main.dart`). This provider
/// throws by default if no override is supplied.

@ProviderFor(supabaseClient)
final supabaseClientProvider = SupabaseClientProvider._();

/// Provides the app's [SupabaseClient].
///
/// The concrete client is registered at app startup via provider overrides,
/// after `Supabase.initialize` (see each app's `main.dart`). This provider
/// throws by default if no override is supplied.

final class SupabaseClientProvider
    extends $FunctionalProvider<SupabaseClient, SupabaseClient, SupabaseClient>
    with $Provider<SupabaseClient> {
  /// Provides the app's [SupabaseClient].
  ///
  /// The concrete client is registered at app startup via provider overrides,
  /// after `Supabase.initialize` (see each app's `main.dart`). This provider
  /// throws by default if no override is supplied.
  SupabaseClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'supabaseClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$supabaseClientHash();

  @$internal
  @override
  $ProviderElement<SupabaseClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SupabaseClient create(Ref ref) {
    return supabaseClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SupabaseClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SupabaseClient>(value),
    );
  }
}

String _$supabaseClientHash() => r'720a46689b9a68c6191f39e938e1627967d74275';
