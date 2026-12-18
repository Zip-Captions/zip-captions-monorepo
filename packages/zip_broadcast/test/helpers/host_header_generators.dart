// Generators for `Host` header values (PBT-07).
//
// Every generated value carries the port the server is assumed to own, so a
// test can state its oracle without reading the code under test.

import 'dart:math';

import 'pbt.dart';

/// A generated header and the port the server owns.
class HostCase {
  const HostCase(this.host, this.port, {required this.allowed});

  final String? host;
  final int port;

  /// Whether the header names this server on loopback (the oracle).
  final bool allowed;

  @override
  String toString() => 'HostCase(host: $host, port: $port, allowed: $allowed)';
}

const _hosts = ['localhost', '127.0.0.1', '[::1]'];

/// Switches the case of each ASCII letter at random.
String _randomCase(String s, Random r) => String.fromCharCodes([
  for (final c in s.codeUnits)
    if (c >= 0x61 && c <= 0x7a && r.nextBool()) c - 32 else c,
]);

int _port(Random r) => 1024 + r.nextInt(65535 - 1024);

/// Header values that name this server: any case, the server's own port.
Generator<HostCase> allowedHostCases() => (r) {
  final port = _port(r);
  final host = _randomCase(_hosts[r.nextInt(_hosts.length)], r);
  return HostCase('$host:$port', port, allowed: true);
};

/// Near misses and arbitrary strings, none of which name this server.
Generator<HostCase> rejectedHostCases() => (r) {
  final port = _port(r);
  final base = _hosts[r.nextInt(_hosts.length)];
  final other = port == 65535 ? port - 1 : port + 1;
  final variants = <String?>[
    null,
    '',
    base,
    '$base:$other',
    '$base:0$port',
    '$base:$port ',
    ' $base:$port',
    '$base.:$port',
    '$base:$port.',
    'a@$base:$port',
    '$base@evil.example:$port',
    '$base.evil.example:$port',
    'evil.example:$port',
    'evil.example',
    '$base:$port:$port',
    '$base:${String.fromCharCodes(port.toString().codeUnits.map((c) => c + 0xfee0))}',
    // Dotless long s and a full-width l: letters that only look right.
    'localho\u017ft:$port',
    '\uff4cocalhost:$port',
    'localhost\u200b:$port',
    'localhost\u0000:$port',
    '$base:$port, evil.example',
    '[::1]:$port]',
    '::1:$port',
  ];
  final host = variants[r.nextInt(variants.length)];
  return HostCase(host, port, allowed: false);
};

/// Random printable strings with ":" and "." and "[" mixed in.
Generator<HostCase> arbitraryHostCases() => (r) {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789:.[]@- ';
  final port = _port(r);
  final host = String.fromCharCodes(
    List.generate(
      r.nextInt(24),
      (_) => chars.codeUnitAt(r.nextInt(chars.length)),
    ),
  );
  return HostCase(host, port, allowed: _oracle(host, port));
};

/// The specification, written out: exactly three forms, ASCII case folding
/// on the host part, the port as an exact decimal string.
bool _oracle(String host, int port) {
  final lower = String.fromCharCodes([
    for (final c in host.codeUnits)
      if (c >= 0x41 && c <= 0x5a) c + 32 else c,
  ]);
  return _hosts.any((h) => lower == '$h:$port');
}
