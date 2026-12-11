import 'package:zip_core/src/local_stt/local_stt_constants.dart';

/// Plain-language accuracy tiers, best first (BR2.7).
enum AccuracyTier {
  /// High accuracy.
  high,

  /// Good accuracy.
  good,

  /// Fair accuracy.
  fair,

  /// Lower accuracy.
  lower,
}

/// Plain-language caption delay tiers, best first (BR2.7).
enum DelayTier {
  /// About half a second.
  halfSecond,

  /// Under a second.
  underSecond,

  /// A second or two.
  secondOrTwo,

  /// Can lag by several seconds.
  several,
}

/// The tier for a word error rate between 0 and 1.
AccuracyTier accuracyTier(double wordErrorRate) {
  if (wordErrorRate <= accuracyHighMaxWer) return AccuracyTier.high;
  if (wordErrorRate <= accuracyGoodMaxWer) return AccuracyTier.good;
  if (wordErrorRate <= accuracyFairMaxWer) return AccuracyTier.fair;
  return AccuracyTier.lower;
}

/// The tier for a caption delay p90 in milliseconds.
DelayTier delayTier(int captionDelayP90Ms) {
  if (captionDelayP90Ms < delayHalfSecondUnderMs) return DelayTier.halfSecond;
  if (captionDelayP90Ms < delayUnderSecondUnderMs) return DelayTier.underSecond;
  if (captionDelayP90Ms < delaySecondOrTwoUnderMs) return DelayTier.secondOrTwo;
  return DelayTier.several;
}

/// Memory in gigabytes, rounded to the nearest half.
double memoryGigabytes(int bytes) => (bytes / 500000000).round() / 2;
