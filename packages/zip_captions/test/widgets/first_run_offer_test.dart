import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_captions/src/l10n/zc_strings.dart';
import 'package:zip_captions/src/widgets/speech_model_offer.dart';
import 'package:zip_core/src/local_stt/catalog/catalog_codec.dart';
import 'package:zip_core/zip_core.dart';

class _Controller extends ModelDownloadController {
  _Controller(this.offer);
  final ModelEntry offer;
  final List<String> asked = [];

  @override
  Map<String, InstallProgress> build() => const {};

  @override
  Future<ModelEntry?> takeFirstRunOffer(String localeId) async {
    asked.add(localeId);
    return offer;
  }
}

class _Picker implements SessionEnginePicker {
  @override
  Future<EnginePick> pick(String localeId) => throw UnimplementedError();

  @override
  Future<EnginePick> pickAfterFailure(String localeId, String modelId) =>
      throw UnimplementedError();

  @override
  Future<void> release() async {}

  @override
  void useAutomaticOnce() {}
}

void main() {
  late ZcStrings strings;
  late ModelEntry model;

  setUpAll(() {
    final decoded =
        jsonDecode(File('l10n/arb/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    strings = ZcStrings.fromMap({
      for (final entry in decoded.entries)
        if (entry.value is String) entry.key: entry.value as String,
    });
    model = parseCatalog(
      File('../zip_core/assets/models/catalog.json').readAsStringSync(),
    ).document!.models.first;
  });

  Future<_Controller> pump(
    WidgetTester tester, {
    required bool localEngine,
  }) async {
    final controller = _Controller(model);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          modelDownloadControllerProvider.overrideWith(() => controller),
          zcStringsProvider.overrideWith((ref) async => strings),
          resolvedLocaleIdProvider.overrideWithValue('en-US'),
          if (localEngine)
            sessionEnginePickerProvider.overrideWithValue(_Picker()),
        ],
        child: const MaterialApp(
          home: SpeechModelOffer(child: Scaffold(body: Text('home'))),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return controller;
  }

  testWidgets('BR4.1: the first run offers the model', (tester) async {
    final controller = await pump(tester, localEngine: true);

    expect(controller.asked, ['en-US']);
    expect(find.text('Download the speech model'), findsOneWidget);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(find.text('Download the speech model'), findsNothing);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('nothing is offered where no local engine is used', (
    tester,
  ) async {
    final controller = await pump(tester, localEngine: false);

    expect(controller.asked, isEmpty);
    expect(find.text('Download the speech model'), findsNothing);
  });
}
