import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Pumps frames until [condition] holds, and fails naming [what] after
/// [timeout]. `pumpAndSettle` is not used: the app has spinners and tickers
/// that never settle.
Future<void> waitFor(
  WidgetTester tester,
  String what,
  bool Function() condition, {
  Duration timeout = const Duration(seconds: 10),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) fail('Timed out waiting for $what');
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Waits until [finder] matches at least one widget.
Future<void> waitForFinder(WidgetTester tester, Finder finder) => waitFor(
  tester,
  finder.describeMatch(Plurality.one),
  () => finder.evaluate().isNotEmpty,
);

/// Scrolls the first match of [finder] into view until it has stayed in one
/// place for several frames, so that a tap cannot land during a page transition
/// or after late content has pushed the widget off screen.
Future<void> scrollUntilStill(WidgetTester tester, Finder finder) async {
  Offset? last;
  var stillFrames = 0;
  await waitFor(tester, 'a still ${finder.describeMatch(Plurality.one)}', () {
    if (finder.evaluate().isEmpty) return false;
    unawaited(tester.ensureVisible(finder.first));
    final now = tester.getCenter(finder.first);
    stillFrames = now == last ? stillFrames + 1 : 0;
    last = now;
    return stillFrames >= 5;
  });
}

/// Waits for [finder], scrolls it into view and taps it.
Future<void> tapOn(WidgetTester tester, Finder finder) async {
  await waitForFinder(tester, finder);
  await scrollUntilStill(tester, finder);
  await tester.tap(finder.first);
  await tester.pump(const Duration(milliseconds: 300));
}

/// A loopback port that was free a moment ago.
Future<int> freePort() async {
  final socket = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
  final port = socket.port;
  await socket.close();
  return port;
}
