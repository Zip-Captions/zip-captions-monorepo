// Property runner that reports the seed and the failing input (PBT-08).
//
// The in-tree shim (`pbt.dart`) cannot shrink and does not say which of its
// 100 trials failed. This runner draws each trial from `Random(seed)` and,
// when the body fails, rethrows with the seed and the generated value so the
// failure can be replayed.

import 'dart:math';

import 'package:flutter_test/flutter_test.dart' as ft;

import 'pbt.dart';

/// Runs [body] for [trials] values drawn from [generator], one seed each.
void forAll<T>(
  String description,
  Generator<T> generator,
  dynamic Function(T value) body, {
  int trials = 200,
}) {
  ft.test(description, () async {
    for (var seed = 0; seed < trials; seed++) {
      final value = generator(Random(seed));
      try {
        await body(value);
      } on Object catch (error) {
        throw ft.TestFailure(
          'Property failed at seed $seed with input '
          '${_show(value)}: $error',
        );
      }
    }
  });
}

String _show(Object? value) =>
    value is String ? 'string(${value.runes.toList()})' : '$value';
