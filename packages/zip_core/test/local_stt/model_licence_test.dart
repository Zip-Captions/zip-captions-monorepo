import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/zip_core.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final published = File('../../docs/licences/nemotron-3.5.md');

  test('NFR-U15-SEC-05: the bundled page is the published page', () {
    expect(
      File('assets/licences/nemotron-3.5.md').readAsStringSync(),
      published.readAsStringSync(),
    );
  });

  test('NFR-U15-SEC-05: the licences screen gets the page', () async {
    registerModelLicences(read: (key) async => published.readAsString());

    final entry = await LicenseRegistry.licenses.firstWhere(
      (entry) => entry.packages.contains('Nemotron 3.5 speech model'),
    );
    final text = entry.paragraphs.map((p) => p.text).join(' ');

    expect(text, contains('OpenMDW License Agreement, version 1.1'));
    expect(text, contains('huggingface.co/nvidia'));
  });

  test('the asset is bundled under the key that is read', () async {
    String? asked;
    registerModelLicences(
      read: (key) async {
        asked = key;
        return 'x';
      },
    );
    await LicenseRegistry.licenses.toList();

    expect(asked, 'packages/zip_core/assets/licences/nemotron-3.5.md');
  });
}
