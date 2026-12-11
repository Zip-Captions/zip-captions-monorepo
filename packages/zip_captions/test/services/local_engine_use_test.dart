import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_captions/src/services/stt_engine_registration.dart';

void main() {
  test('BR1.1: only the phones caption with a local model', () {
    for (final platform in TargetPlatform.values) {
      expect(
        usesLocalEngine(platform: platform, isWeb: false, forceFake: false),
        platform == TargetPlatform.android || platform == TargetPlatform.iOS,
        reason: platform.name,
      );
    }
  });

  test('not on the web, and not when scripted captions were asked for', () {
    expect(
      usesLocalEngine(
        platform: TargetPlatform.android,
        isWeb: true,
        forceFake: false,
      ),
      isFalse,
    );
    expect(
      usesLocalEngine(
        platform: TargetPlatform.iOS,
        isWeb: false,
        forceFake: true,
      ),
      isFalse,
    );
  });
}
