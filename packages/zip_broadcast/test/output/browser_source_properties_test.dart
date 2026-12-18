import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shelf/shelf.dart';
import 'package:zip_broadcast/src/output/browser_source/browser_source_server.dart';

import '../helpers/host_header_generators.dart';
import '../helpers/pbt_report.dart';

// PBT-03 (invariant) for the Host allow-list predicate (NFR-U16-BSRC-01), and
// a uniqueness property for the CSP nonce (NFR-U16-BSRC-03). The in-tree shim
// does not shrink (Unit 15 framework decision); forAll prints the seed and
// the failing input instead.
void main() {
  group('isAllowedHost', () {
    forAll(
      'accepts exactly the three forms with the own port, any case',
      allowedHostCases(),
      (c) {
        expect(isAllowedHost(c.host, c.port), isTrue);
      },
    );

    forAll('rejects near misses and every other value', rejectedHostCases(), (
      c,
    ) {
      expect(isAllowedHost(c.host, c.port), isFalse);
    });

    forAll(
      'agrees with the written specification on arbitrary strings',
      arbitraryHostCases(),
      (c) {
        expect(isAllowedHost(c.host, c.port), c.allowed);
      },
    );
  });

  group('CSP nonce', () {
    test(
      'differs across responses and is 16 random bytes in base64url',
      () async {
        final server = BrowserSourceServer(isLocalhost: (_) => true);
        final handler = server.buildHandler(port: 8080);
        final nonces = <String>{};
        for (var i = 0; i < 200; i++) {
          final response = await handler(
            Request(
              'GET',
              Uri.parse('http://localhost:8080/'),
              headers: {'host': 'localhost:8080'},
            ),
          );
          final csp = response.headers['content-security-policy']!;
          final nonce = RegExp(
            "script-src 'nonce-([^']+)'",
          ).firstMatch(csp)!.group(1)!;
          expect(base64Url.decode(nonce), hasLength(16));
          nonces.add(nonce);
        }
        expect(nonces, hasLength(200));
      },
    );
  });
}
