import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_core/src/providers/base_settings_notifier.dart';

/// Override giving a container empty preferences, for tests that never write
/// a setting.
final Override emptyPreferencesOverride = sharedPreferencesProvider
    .overrideWithValue(FakePreferences());

/// In-memory preferences that are ready without an `await`, so a harness
/// built inside `fake_async` can use them.
class FakePreferences extends Fake implements SharedPreferences {
  final Map<String, Object> values = {};

  @override
  Object? get(String key) => values[key];

  @override
  Future<bool> setBool(String key, bool value) async {
    values[key] = value;
    return true;
  }

  @override
  Future<bool> setInt(String key, int value) async {
    values[key] = value;
    return true;
  }

  @override
  Future<bool> setString(String key, String value) async {
    values[key] = value;
    return true;
  }
}
