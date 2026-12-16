import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import '../../integration_test/support/frame_keeper.dart';

// The desktop app tests draw frames of their own while macOS delivers none. A
// real frame then arrived carrying the time of its vsync, earlier than a stamp
// already issued, and an animation started on the synthetic frame saw time run
// backwards (`elapsedInSeconds >= 0.0`, seen in LIVE-8 and SET-1 under load).
void main() {
  Duration ms(int n) => Duration(milliseconds: n);

  test('a stamp later than the last one passes unchanged', () {
    final stamps = MonotonicStamps();
    expect(stamps.next(ms(100)), ms(100));
    expect(stamps.next(ms(116)), ms(116));
  });

  test('a real frame older than a synthetic one is raised to it', () {
    final stamps = MonotonicStamps();
    expect(stamps.next(ms(1000)), ms(1000)); // synthetic
    expect(stamps.next(ms(994)), ms(1000)); // late real frame, 6 ms behind
    expect(stamps.next(ms(1008)), ms(1008)); // the next real frame goes on
  });

  test('an equal stamp is allowed', () {
    final stamps = MonotonicStamps()..next(ms(50));
    expect(stamps.next(ms(50)), ms(50));
  });

  test('whatever the order of stamps, the output never goes back', () {
    final random = Random(16);
    for (var run = 0; run < 200; run++) {
      final stamps = MonotonicStamps();
      var last = Duration.zero;
      for (var i = 0; i < 100; i++) {
        final out = stamps.next(ms(random.nextInt(2000)));
        expect(out, greaterThanOrEqualTo(last), reason: 'run $run step $i');
        last = out;
      }
    }
  });
}
