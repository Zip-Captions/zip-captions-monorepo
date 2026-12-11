import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/selection/model_labels.dart';

import '../helpers/pbt.dart';

class _Pair {
  _Pair(this.a, this.b);

  final int a;
  final int b;

  int get better => a < b ? a : b;
  int get worse => a < b ? b : a;
}

void main() {
  Glados<_Pair>((r) => _Pair(r.nextInt(5000), r.nextInt(5000))).test(
    'TP-6: a better measurement never gives a worse label',
    (pair) {
      expect(
        accuracyTier(pair.better / 5000).index,
        lessThanOrEqualTo(accuracyTier(pair.worse / 5000).index),
      );
      expect(
        delayTier(pair.better).index,
        lessThanOrEqualTo(delayTier(pair.worse).index),
      );
      expect(
        memoryGigabytes(pair.better * 1000000),
        lessThanOrEqualTo(memoryGigabytes(pair.worse * 1000000)),
      );
    },
  );

  test('BR2.7: tier boundaries', () {
    expect(accuracyTier(0.15), AccuracyTier.high);
    expect(accuracyTier(0.151), AccuracyTier.good);
    expect(accuracyTier(0.35), AccuracyTier.fair);
    expect(accuracyTier(0.36), AccuracyTier.lower);
    expect(delayTier(499), DelayTier.halfSecond);
    expect(delayTier(500), DelayTier.underSecond);
    expect(delayTier(1999), DelayTier.secondOrTwo);
    expect(delayTier(2000), DelayTier.several);
    expect(memoryGigabytes(945000000), 1.0);
    expect(memoryGigabytes(1300000000), 1.5);
  });
}
