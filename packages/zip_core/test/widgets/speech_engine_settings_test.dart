import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:zip_core/zip_core.dart';

import '../helpers/fake_preferences.dart';
import '../helpers/local_stt_generators.dart';

final ModelEntry _model = genModelEntry(Random(1), modelId: 'local').copyWith(
  displayName: 'Speech model',
  downloadSizeBytes: 600 * 1024 * 1024,
  hardLimits: const HardLimits(
    platforms: {DevicePlatform.android, DevicePlatform.linux},
    architectures: {CpuArchitecture.arm64},
    minOsByPlatform: {},
    minPhysicalMemoryBytes: 1,
    storageNeededBytes: 1,
  ),
  languages: const [
    LanguageCoverage(
      languageCode: 'en',
      defaultModelTag: 'en-US',
      locales: [LocaleMapping(appLocaleId: 'en-US', modelTag: 'en-US')],
    ),
  ],
  measurements: const [],
);

class _Installer extends Mock implements ModelInstaller {}

class _Recogniser extends Mock implements RecogniserClient {}

class _Check implements HashCheck {
  final progressController = StreamController<double>();
  final completer = Completer<ReadinessResult?>();
  bool cancelled = false;

  @override
  Stream<double> get progress => progressController.stream;

  @override
  Future<ReadinessResult?> get result => completer.future;

  @override
  void Function() get cancel => () {
    cancelled = true;
    completer.complete(null);
  };
}

final _copy = SpeechEngineCopy(
  automatic: 'AUTOMATIC',
  deviceRecogniser: 'DEVICE',
  reason: (kind, language) => 'REASON ${kind.name} $language',
  accuracy: (tier, language) => 'ACCURACY ${tier.name} $language',
  delay: (tier) => 'DELAY ${tier.name}',
  notYetTested: (language) => 'UNTESTED $language',
  languageNotCovered: (language) => 'NOTCOVERED $language',
  downloadSize: (size) => 'SIZE $size',
  memory: (memory) => 'MEMORY $memory',
  notInstalled: 'NOTINSTALLED',
  installed: 'INSTALLED',
  corrupt: 'CORRUPT',
  downloading: 'DOWNLOADING',
  verifying: 'VERIFYING',
  extracting: 'EXTRACTING',
  percent: (value) => '$value%',
  download: 'DOWNLOAD',
  cancel: 'CANCEL',
  removeDownload: 'REMOVEDOWNLOAD',
  remove: 'REMOVE',
  inUse: 'INUSE',
  check: 'CHECK',
  checkOk: 'CHECKOK',
  checkCorrupt: 'CHECKCORRUPT',
  silenceTitle: 'SILENCE',
  silenceMinutes: 'MINUTES',
);

void main() {
  late _Installer installer;
  late _Recogniser recogniser;
  late InstallState state;
  late List<ModelEntry> asked;
  late List<_Check> checks;
  late FakePreferences preferences;
  late ProviderContainer container;

  setUp(() {
    installer = _Installer();
    recogniser = _Recogniser();
    state = InstallState.absent;
    asked = [];
    checks = [];
    preferences = FakePreferences();
    when(() => installer.stateOf(_model)).thenAnswer((_) => state);
    when(() => installer.remove(any())).thenAnswer((_) {
      state = InstallState.absent;
      return true;
    });
  });

  Future<void> pump(
    WidgetTester tester, {
    DevicePlatform platform = DevicePlatform.android,
  }) async {
    container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        localModelsProvider.overrideWith((ref) async => [_model]),
        deviceProfileProvider.overrideWith(
          (ref) async => DeviceProfile(
            platform: platform,
            architecture: CpuArchitecture.arm64,
          ),
        ),
        modelInstallerProvider.overrideWith((ref) async => installer),
        recogniserClientProvider.overrideWithValue(recogniser),
        modelCheckerProvider.overrideWithValue((model) async {
          checks.add(_Check());
          return checks.last;
        }),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Scaffold(
            body: ListView(
              children: [
                SpeechEngineSettings(
                  localeId: 'en-US',
                  copy: _copy,
                  onDownload: (model) async => asked.add(model),
                ),
                SilenceSetting(copy: _copy),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('BR1.2: automatic, each eligible model and the device '
      'recogniser on a phone', (tester) async {
    await pump(tester);

    expect(find.text('AUTOMATIC'), findsOneWidget);
    expect(find.text('Speech model'), findsOneWidget);
    expect(find.text('DEVICE'), findsOneWidget);
    expect(find.textContaining('NOTINSTALLED'), findsOneWidget);
    expect(find.textContaining('UNTESTED English'), findsOneWidget);
    expect(find.textContaining('SIZE 629 MB'), findsOneWidget);
    expect(find.textContaining('REASON '), findsOneWidget);
  });

  testWidgets('BR1.2: no device recogniser on a computer', (tester) async {
    await pump(tester, platform: DevicePlatform.linux);

    expect(find.text('DEVICE'), findsNothing);
  });

  testWidgets('BR1.1: choosing a model stores the choice', (tester) async {
    await pump(tester);

    await tester.tap(find.byKey(const Key('engine-model-local')));
    await tester.pumpAndSettle();

    expect(
      container.read(engineChoiceNotifierProvider),
      const EngineChoice.local('local'),
    );
  });

  testWidgets('an absent model offers download only', (tester) async {
    await pump(tester);

    await tester.tap(find.byKey(const Key('model-row-download-local')));

    expect(asked, [_model]);
    expect(find.text('REMOVE'), findsNothing);
    expect(find.text('CHECK'), findsNothing);
  });

  testWidgets('BR4.10: an installed model can be removed', (tester) async {
    state = InstallState.installed;
    await pump(tester);

    await tester.tap(find.byKey(const Key('model-row-remove-local')));
    await tester.pumpAndSettle();

    verify(() => installer.remove('local')).called(1);
    expect(find.textContaining('NOTINSTALLED'), findsOneWidget);
  });

  testWidgets('BR4.10: remove is disabled while the model is in use', (
    tester,
  ) async {
    state = InstallState.installed;
    when(() => recogniser.modelInUse).thenReturn('local');
    await pump(tester);

    final button = tester.widget<TextButton>(
      find.byKey(const Key('model-row-remove-local')),
    );
    expect(button.onPressed, isNull);
    expect(find.text('INUSE'), findsOneWidget);
  });

  testWidgets('BR5.4: check model shows progress and the result', (
    tester,
  ) async {
    state = InstallState.installed;
    await pump(tester);

    await tester.tap(find.byKey(const Key('model-row-check-local')));
    await tester.pump();
    checks.single.progressController.add(0.5);
    await tester.pump();
    expect(find.text('50%'), findsOneWidget);

    checks.single.completer.complete(
      const ReadinessResult(ReadinessStatus.ready, checkedHashes: true),
    );
    await tester.pumpAndSettle();
    expect(find.text('CHECKOK'), findsOneWidget);
  });

  testWidgets('BR5.4: a check can be cancelled', (tester) async {
    state = InstallState.installed;
    await pump(tester);

    await tester.tap(find.byKey(const Key('model-row-check-local')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('model-row-check-cancel-local')));
    await tester.pumpAndSettle();

    expect(checks.single.cancelled, isTrue);
    expect(find.text('CHECKOK'), findsNothing);
    expect(find.text('CHECKCORRUPT'), findsNothing);
  });

  testWidgets('BR8.1: the minutes are clamped and shown as clamped', (
    tester,
  ) async {
    await pump(tester);

    await tester.enterText(find.byKey(const Key('silence-minutes')), '90');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(container.read(silencePolicyNotifierProvider).minutes, 60);
    expect(find.text('60'), findsOneWidget);
  });

  testWidgets('BR8.1: switching it off hides the minutes', (tester) async {
    await pump(tester);

    await tester.tap(find.byKey(const Key('silence-switch')));
    await tester.pumpAndSettle();

    expect(container.read(silencePolicyNotifierProvider).enabled, isFalse);
    expect(find.byKey(const Key('silence-minutes')), findsNothing);
  });

  testWidgets('leaving the screen with the rule off does not throw', (
    tester,
  ) async {
    preferences.values['silence.enabled'] = false;
    await pump(tester);

    await tester.pumpWidget(const SizedBox.shrink());

    expect(tester.takeException(), isNull);
  });
}
