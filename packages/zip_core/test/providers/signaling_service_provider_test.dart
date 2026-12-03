import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zip_core/src/providers/signaling_service_provider.dart';
import 'package:zip_core/src/providers/supabase_client_provider.dart';
import 'package:zip_core/src/services/signaling/supabase_signaling_service.dart';

class _MockSupabaseClient extends Mock implements SupabaseClient {}

void main() {
  test(
    'signalingServiceProvider wires the overridden supabaseClientProvider '
    'into a SupabaseSignalingService',
    () {
      final client = _MockSupabaseClient();
      final container = ProviderContainer(
        overrides: [supabaseClientProvider.overrideWithValue(client)],
      );
      addTearDown(container.dispose);

      final service = container.read(signalingServiceProvider);

      expect(service, isA<SupabaseSignalingService>());
    },
  );

  test('throws when supabaseClientProvider is not overridden', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // Riverpod 3 rethrows a provider failure as a [ProviderException]; a
    // provider that fails while building another is wrapped once per hop
    // (3.0 migration guide), so unwrap to the original error.
    expect(
      () => container.read(signalingServiceProvider),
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
