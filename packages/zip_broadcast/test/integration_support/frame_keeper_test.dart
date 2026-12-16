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

  test(
    'the wrapped begin-frame handler passes a late real frame on raised',
    () {
      // The real frame reaches the binding through this wrapper, which
      // `keepFramesComing` installs on the dispatcher. That the wrapper is
      // installed at all is covered by the macOS app tests: without it the
      // binding's own handler is lost and every test stops at its first frame.
      final seen = <Duration>[];
      final wrapped = monotonicBeginFrame(MonotonicStamps(), seen.add);

      wrapped(ms(1000)); // a frame the keeper drew, or a real one
      wrapped(ms(994)); // a late real frame, its vsync 6 ms earlier
      wrapped(ms(1008));

      expect(seen, [ms(1000), ms(1000), ms(1008)]);
    },
  );

  test('a begin-frame handler that is not set yet is not called', () {
    final wrapped = monotonicBeginFrame(MonotonicStamps(), null);
    expect(() => wrapped(ms(5)), returnsNormally);
  });
}
