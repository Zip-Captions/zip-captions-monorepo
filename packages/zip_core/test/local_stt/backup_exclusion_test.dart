import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/install/backup_exclusion.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('app.zipcaptions/backup');
  final directory = Directory('/tmp/models');
  late List<MethodCall> calls;
  Object? failure;

  setUp(() {
    calls = [];
    failure = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          if (failure != null) throw PlatformException(code: 'failed');
          return null;
        });
  });

  test('D4: Apple platforms are asked to leave the directory out', () async {
    await excludeFromBackup(directory, isApple: true);

    expect(calls.single.method, 'excludeFromBackup');
    expect(calls.single.arguments, '/tmp/models');
  });

  test('Android excludes it by its backup rules, not by a call', () async {
    await excludeFromBackup(directory, isApple: false);

    expect(calls, isEmpty);
  });

  test('a failure does not stop the install', () async {
    failure = true;

    await expectLater(excludeFromBackup(directory, isApple: true), completes);
  });
}
