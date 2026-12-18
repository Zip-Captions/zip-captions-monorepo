# Browser Source Hardening (BSRC-01 to 04), Unit 16: evidence

**Date**: 2026-12-14. Files: `packages/zip_broadcast/lib/src/output/browser_source/browser_source_server.dart`; tests `test/output/browser_source_server_test.dart`, `test/output/browser_source_properties_test.dart`; helpers `test/helpers/host_header_generators.dart` and `test/helpers/pbt_report.dart`.

## Red (step 10 to 12)

With the seams added as stubs (`buildHandler`, `isLocalhostRequest`, `isAllowedHost` returning false, `requestLogger` doing nothing) and the tests written, `flutter test` on the two test files gave **20 passed, 26 failed**. The failures were the Host allow-list, fail-closed, header, nonce and logging tests. A property failure prints its seed and input, for example `Property failed at seed 0 with input HostCase(host: [::1]:28735, port: 28735, allowed: true)` (PBT-08: reproducibility in place of shrinking, as the plan records).

## Green (step 13)

`flutter test test/output test/integration`: 86 passed. `dart analyze --fatal-infos lib test`: no issues. `browser_source_server.dart` line coverage 90.5% (114 of 126), against the 80% floor for changed files.

## Found while turning Red to Green

- One test failed after the first implementation: with no token generated, `supplied != _token` was `null != null`, so a request without a token was authorised. It is not reachable while the server is listening (the token exists whenever the socket does), but it is a fail-open of the same kind as BSRC-02. Fixed: `_token == null || supplied != _token` rejects. The regression test is "a request without connection info needs the token" and the 401 case of the nosniff test.

## What the design became

- Pipeline: `requestLogger`, then `nosniff` on every response, then the Host guard, then the routes. A stopped server (no port) rejects every request.
- `isAllowedHost(host, port)`: ASCII case folding of the whole value, then exactly `localhost:<port>`, `127.0.0.1:<port>` or `[::1]:<port>`. Unicode lookalikes (full-width `l`, dotless long s), a trailing dot, user information, extra ports and whitespace are rejected (the near-miss generators cover each).
- Page: a nonce per response (16 bytes from `Random.secure()`, base64url) in `script-src`, `style-src` and on the page's one `<script>` and one `<style>`; `default-src 'none'`, `connect-src 'self'`, `frame-ancestors 'none'`, `base-uri 'none'`, `form-action 'none'`; `X-Frame-Options: DENY`, `Referrer-Policy: strict-origin-when-cross-origin`, `Cache-Control: no-store`.
- Logging: `logRequests()` is gone. The new middleware logs the method, a path truncated to 120 characters and the status, never the query, and for a failure only the error type; a hijack is rethrown untouched. The host rejection log names the method and path only.

## Sources checked (P-01)

- **HSTS, N/A here.** RFC 6797 (https://www.rfc-editor.org/rfc/rfc6797.txt), section 7.2: "An HSTS Host MUST NOT include the STS header field in HTTP responses conveyed over non-secure transport"; section 8.1: "If an HTTP response is received over insecure transport, the UA MUST ignore any present STS header field(s)". The server is plain HTTP on loopback, so the header would be wrong to send and ignored. SECURITY-04 records HSTS as N/A.
- **Nonce grammar.** W3C Content Security Policy Level 3 (https://w3c.github.io/webappsec-csp/): `nonce-source = "'nonce-" base64-value "'"` and `base64-value = 1*( ALPHA / DIGIT / "+" / "/" / "-" / "_" )*2( "=" )`. The note beneath it says nonces are strict string matches and the grammar allows base64 and base64url. A 16-byte base64url value with `=` padding is valid, and the tests compare the header value with the page attributes exactly, padding included.
- `connect-src 'self'` covers the page's `EventSource` to its own origin (same document, same host and port).

## Still to confirm on a device (Build and Test, GATE-05)

OBS's embedded browser must still show the captions with this policy. If it rejects the nonce policy, the fallback (`'unsafe-inline'` for style only) goes to the owner for a decision; nothing is loosened silently.
