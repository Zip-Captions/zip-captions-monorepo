import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zip_core/src/providers/broadcast_identity_repository_provider.dart';
import 'package:zip_core/src/providers/supabase_client_provider.dart';
import 'package:zip_core/src/services/broadcast/supabase_broadcast_identity_repository.dart';

class _MockSupabaseClient extends Mock implements SupabaseClient {}

void main() {
  test(
    'broadcastIdentityRepositoryProvider wires the overridden '
    'supabaseClientProvider into a SupabaseBroadcastIdentityRepository',
    () {
      final client = _MockSupabaseClient();
      final container = ProviderContainer(
        overrides: [supabaseClientProvider.overrideWithValue(client)],
      );
      addTearDown(container.dispose);

      final repository = container.read(broadcastIdentityRepositoryProvider);

      expect(repository, isA<SupabaseBroadcastIdentityRepository>());
    },
  );

  test('throws when supabaseClientProvider is not overridden', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // Riverpod 3 rethrows a provider failure as a [ProviderException]; a
    // provider that fails while building another is wrapped once per hop
    // (3.0 migration guide), so unwrap to the original error.
    expect(
      () => container.read(broadcastIdentityRepositoryProvider),
      throwsA(
        isA<Object>().having(
          _unwrapProviderException,
          'exception',
          isUnimplementedError,
        ),
      ),
    );
  });
}

/// Unwraps nested [ProviderException]s to the original error.
Object _unwrapProviderException(Object error) {
  var current = error;
  while (current is ProviderException) {
    current = current.exception;
  }
  return current;
}
