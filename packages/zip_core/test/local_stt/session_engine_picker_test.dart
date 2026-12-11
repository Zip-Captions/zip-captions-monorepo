import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/device/device_profile.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice.dart';
import 'package:zip_core/src/local_stt/selection/selection_result.dart';
import 'package:zip_core/src/local_stt/session/session_engine_picker.dart';
import 'package:zip_core/src/services/stt/stt_engine_registry.dart';

import '../helpers/local_stt_generators.dart';
import '../helpers/mock_stt_engine.dart';

final ModelEntry _model = genModelEntry(Random(1), modelId: 'local').copyWith(
  hardLimits: const HardLimits(
    platforms: {DevicePlatform.android, DevicePlatform.macos},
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
);

class _Engine extends MockSttEngine {
  _Engine(String id) : super(engineId: id);

  int disposals = 0;

  @override
  void dispose() => disposals++;
}

void main() {
  late SttEngineRegistry registry;
  late _Engine device;
  late List<_Engine> created;
  late List<String> verified;
  late List<String?> captured;
  late Map<String, InstallState> installed;
  late EngineChoice choice;
  late DevicePlatform platform;

  setUp(() {
    device = _Engine('platform');
    registry = SttEngineRegistry()..register(device);
    created = [];
    verified = [];
    captured = [];
    installed = {'local': InstallState.installed};
    choice = const EngineChoice.automatic();
    platform = DevicePlatform.android;
  });

  LocalSessionEnginePicker picker() => LocalSessionEnginePicker(
    models: () async => [_model],
    device: () async => DeviceProfile(
      platform: platform,
      architecture: CpuArchitecture.arm64,
    ),
    installStates: (_) async => installed,
    choice: () => choice,
    deviceEngine: () => device,
    createLocal: (model) async => (String? captureDeviceId) {
      final engine = _Engine(model.modelId);
      created.add(engine);
      captured.add(captureDeviceId);
      return engine;
    },
    verifyAfterFailure: (model) async => verified.add(model.modelId),
    registry: registry,
  );

  test('BR12.1: a plan for several inputs makes one engine per input, none '
      'registered', () async {
    final plan = await picker().planInputs('en-US');

    expect(plan.selection.outcome, SelectionOutcome.useLocal);
    plan.create!(inputId: 'a', captureDeviceId: 'usb');
    plan.create!(inputId: 'b');

    expect(created, hasLength(2));
    expect(created.first, isNot(same(created.last)));
    expect(captured, ['usb', null]);
    expect(registry.getEngine('local'), isNull);
  });

  test('BR1.6: a plan after a failure leaves that model out', () async {
    final plan = await picker().planInputsAfterFailure('en-US', 'local');

    expect(verified, ['local']);
    expect(plan.selection.outcome, SelectionOutcome.useDeviceFallback);
  });

  test('a blocked plan has no engines to make', () async {
    choice = const EngineChoice.local('local');
    installed = {'local': InstallState.absent};

    final plan = await picker().planInputs('en-US');

    expect(plan.create, isNull);
  });

  test('an installed model is used and registered under its id', () async {
    final pick = await picker().pick('en-US');

    expect(pick.engine, same(created.single));
    expect(pick.selection.outcome, SelectionOutcome.useLocal);
    expect(registry.getEngine('local'), same(created.single));
  });

  test('BR11.5: release disposes and unregisters the local engine', () async {
    final subject = picker();
    await subject.pick('en-US');

    await subject.release();
    await subject.release();

    expect(created.single.disposals, 1);
    expect(registry.getEngine('local'), isNull);
    expect(device.disposals, 0);
  });

  test('BR1.3: without a model a phone falls back to the device', () async {
    installed = {};

    final pick = await picker().pick('en-US');

    expect(pick.engine, same(device));
    expect(pick.selection.outcome, SelectionOutcome.useDeviceFallback);
    expect(created, isEmpty);
  });

  test(
    'BR1.6: a model that fails to start is checked, then replaced',
    () async {
      final subject = picker();
      await subject.pick('en-US');

      final pick = await subject.pickAfterFailure('en-US', 'local');

      expect(verified, ['local']);
      expect(created.single.disposals, 1);
      expect(pick.engine, same(device));
      expect(pick.selection.reason, ReasonKind.localFailedUsingDevice);
    },
  );

  test('the next start tries the local model again', () async {
    final subject = picker();
    await subject.pick('en-US');
    await subject.pickAfterFailure('en-US', 'local');

    final pick = await subject.pick('en-US');

    expect(pick.selection.outcome, SelectionOutcome.useLocal);
  });

  test('BR1.5: an explicit choice is never substituted', () async {
    choice = const EngineChoice.local('local');
    installed = {};

    final pick = await picker().pick('en-US');

    expect(pick.engine, isNull);
    expect(pick.selection.outcome, SelectionOutcome.blocked);
  });

  test('BR1.5: use Automatic applies to one start only', () async {
    choice = const EngineChoice.local('local');
    installed = {};
    final subject = picker()..useAutomaticOnce();

    expect((await subject.pick('en-US')).engine, same(device));
    expect((await subject.pick('en-US')).engine, isNull);
  });

  test('on a desktop without a model nothing is started', () async {
    platform = DevicePlatform.macos;
    installed = {};

    final pick = await picker().pick('en-US');

    expect(pick.engine, isNull);
    expect(pick.selection.outcome, SelectionOutcome.needsDownload);
  });
}
