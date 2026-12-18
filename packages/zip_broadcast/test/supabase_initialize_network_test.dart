// Unit 16, NET-02: `Supabase.initialize`, as `main()` calls it, sends nothing
// when there is no stored session. Evidence for the decision recorded in
// `construction/macos-distribution/code/release-build-audit.md`: if this test
// ever fails, the alpha build must stop initialising the backend client.
//
// The local storage is empty (the real one reads the keychain, which is local
// and not a network path), and the HTTP client, `dart:io` HTTP and sockets
// all record any attempt.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zip_core/zip_core.dart';

class _RecordingClient extends http.BaseClient {
  int requests = 0;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    requests++;
    throw const SocketException('recorded');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('initialize with no stored session makes no connection', () async {
    SharedPreferences.setMockInitialValues({});
    final client = _RecordingClient();
    var attempts = 0;

    await HttpOverrides.runZoned(
      () => IOOverrides.runZoned(
        () async {
          await Supabase.initialize(
            url: supabaseUrl,
            publishableKey: supabaseAnonKey,
            httpClient: client,
            authOptions: const FlutterAuthClientOptions(
              localStorage: EmptyLocalStorage(),
            ),
          );
          // Let the lazy session recovery and the auto-refresh tick run.
          await Future<void>.delayed(const Duration(seconds: 1));
          // Touching the client and its auth state must not connect either.
          expect(Supabase.instance.client.auth.currentSession, isNull);
          await Future<void>.delayed(const Duration(milliseconds: 200));
        },
        socketConnect: (host, port, {sourceAddress, sourcePort = 0, timeout}) {
          attempts++;
          throw const SocketException('recorded');
        },
      ),
      createHttpClient: (context) {
        attempts++;
        throw const SocketException('recorded');
      },
    );

    expect(client.requests, 0);
    expect(attempts, 0);
    await Supabase.instance.dispose();
  });
}
