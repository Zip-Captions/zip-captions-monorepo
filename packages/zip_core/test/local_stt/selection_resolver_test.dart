import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/device/device_profile.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice.dart';
import 'package:zip_core/src/local_stt/selection/locale_resolution.dart';
import 'package:zip_core/src/local_stt/selection/selection_resolver.dart';
import 'package:zip_core/src/local_stt/selection/selection_result.dart';

import '../helpers/local_stt_generators.dart';
import '../helpers/pbt.dart';

class _World {
  _World(this.models, this.device, this.installed, this.locale);

  final List<ModelEntry> models;
  final DeviceProfile device;
  final Map<String, InstallState> installed;
  final String locale;

  SelectionResult resolve([
    EngineChoice choice = const EngineChoice.automatic(),
  ]) => resolveSelection(
    choice: choice,
    models: models,
    device: device,
    installed: installed,
    localeId: locale,
  );
}

DeviceProfile _device(Random r) => DeviceProfile(
  platform: pick(r, DevicePlatform.values),
  architecture: pick(r, CpuArchitecture.values),
  osVersion: r.nextBool() ? '${r.nextInt(25)}.0' : null,
  physicalMemoryBytes: r.nextBool() ? r.nextInt(10) * 1000000000 : null,
);

_World _world(Random r) {
  final models = [
    for (var i = 0; i < 1 + r.nextInt(5); i++)
      genModelEntry(r, modelId: 'model_$i'),
  ];
  return _World(
    models,
    _device(r),
    {for (final m in models) m.modelId: pick(r, InstallState.values)},
    pick(r, ['en-US', 'en-CA', 'fr-CA', 'de-DE', 'es', 'ja-JP']),
  );
}

/// The BR3.2 order, written independently of the code under test (TP-3).
List<String> _oracle(_World world) {
  final candidates = [
    for (final m in world.models)
      if (world.device.passes(m.hardLimits) &&
          resolveModelTag(m, world.locale) != null)
        m,
  ];
  List<Comparable<Object>> key(ModelEntry m) {
    final language = resolveModelTag(m, world.locale)!.split('-').first;
    final measured = m.measurements.where(
      (x) =>
          x.deviceClass == world.device.deviceClass &&
          x.languageCode == language,
    );
    final x = measured.isEmpty ? null : measured.first;
    return [
      if (world.installed[m.modelId] == InstallState.installed) 0 else 1,
      x?.wordErrorRate ?? double.maxFinite,
      x?.captionDelayP90Ms ?? double.maxFinite,
      x?.peakMemoryBytes ?? double.maxFinite,
      m.downloadSizeBytes,
      m.modelId,
    ];
  }

  candidates.sort((a, b) {
    final left = key(a);
    final right = key(b);
    for (var i = 0; i < left.length; i++) {
      final order = left[i].compareTo(right[i]);
      if (order != 0) return order;
    }
    return 0;
  });
  return [for (final m in candidates) m.modelId];
}

const _english = LanguageCoverage(
  languageCode: 'en',
  defaultModelTag: 'en-US',
  locales: [LocaleMapping(appLocaleId: 'en-US', modelTag: 'en-US')],
);

ModelEntry _model(String id) => genModelEntry(Random(3), modelId: id).copyWith(
  languages: [_english],
  measurements: [],
  hardLimits: const HardLimits(
    platforms: {
      DevicePlatform.android,
      DevicePlatform.ios,
      DevicePlatform.macos,
    },
    architectures: {CpuArchitecture.arm64},
    minOsByPlatform: {},
    minPhysicalMemoryBytes: 3500000000,
    storageNeededBytes: 1,
  ),
);

const _phone = DeviceProfile(
  platform: DevicePlatform.android,
  architecture: CpuArchitecture.arm64,
);
const _mac = DeviceProfile(
  platform: DevicePlatform.macos,
  architecture: CpuArchitecture.arm64,
);
const _smallPhone = DeviceProfile(
  platform: DevicePlatform.android,
  architecture: CpuArchitecture.arm64,
  physicalMemoryBytes: 2000000000,
);

SelectionResult _resolve({
  DeviceProfile device = _phone,
  InstallState state = InstallState.installed,
  EngineChoice choice = const EngineChoice.automatic(),
  String locale = 'en-US',
  Set<String> failed = const {},
  List<ModelEntry>? models,
}) => resolveSelection(
  choice: choice,
  models: models ?? [_model('a')],
  device: device,
  installed: {'a': state},
  localeId: locale,
  failedModelIds: failed,
);

void main() {
  const Glados<_World>(_world).test(
    'TP-1: a chosen model passes the limits and covers the language',
    (world) {
      final result = world.resolve();
      if (result.modelId == null) return;
      final model = world.models.singleWhere(
        (m) => m.modelId == result.modelId,
      );

      expect(world.device.passes(model.hardLimits), isTrue);
      expect(resolveModelTag(model, world.locale), result.languageTag);
      expect(result.languageTag, isNotNull);
    },
  );

  const Glados<_World>(_world).test(
    'TP-2: reordering the catalog never changes the result',
    (world) {
      final reordered = _World(
        world.models.reversed.toList(),
        world.device,
        world.installed,
        world.locale,
      );

      expect(reordered.resolve(), world.resolve());
    },
  );

  const Glados<_World>(_world).test('TP-3: the ranking equals a plain sort', (
    world,
  ) {
    expect(
      [
        for (final m in rankModels(
          models: world.models,
          device: world.device,
          installed: world.installed,
          localeId: world.locale,
        ))
          m.modelId,
      ],
      _oracle(world),
    );
  });

  group('Automatic', () {
    test('BR1.3: uses an installed model', () {
      final result = _resolve();

      expect(result.outcome, SelectionOutcome.useLocal);
      expect(result.modelId, 'a');
      expect(result.languageTag, 'en-US');
      expect(result.reason, ReasonKind.onlyModelFits);
      expect(result.isFallback, isFalse);
    });

    test('BR3.3: names language fit when several models fit', () {
      final result = _resolve(models: [_model('a'), _model('b')]);

      expect(result.reason, ReasonKind.fitsAndCoversLanguage);
    });

    test('BR1.3: a phone without a model falls back and offers it', () {
      final result = _resolve(state: InstallState.absent);

      expect(result.outcome, SelectionOutcome.useDeviceFallback);
      expect(result.reason, ReasonKind.noModelInstalledUsingDevice);
      expect(result.modelId, 'a');
      expect(result.actions, [RecoveryAction.downloadModel]);
      expect(result.isFallback, isTrue);
    });

    test('BR1.4: a desktop without a model waits for the download', () {
      final result = _resolve(device: _mac, state: InstallState.absent);

      expect(result.outcome, SelectionOutcome.needsDownload);
      expect(result.reason, ReasonKind.waitingForModel);
      expect(result.isFallback, isFalse);
    });

    test('a corrupt model is offered for download again', () {
      final result = _resolve(device: _mac, state: InstallState.corrupt);

      expect(result.actions, [RecoveryAction.downloadAgain]);
    });

    test('BR1.10: hardware below the limits', () {
      final phone = _resolve(device: _smallPhone);
      final desktop = _resolve(
        device: const DeviceProfile(
          platform: DevicePlatform.linux,
          architecture: CpuArchitecture.arm64,
        ),
      );

      expect(phone.reason, ReasonKind.deviceBelowRequirementsUsingDevice);
      expect(phone.outcome, SelectionOutcome.useDeviceFallback);
      expect(desktop.reason, ReasonKind.noModelFitsThisComputer);
      expect(desktop.outcome, SelectionOutcome.noEngine);
    });

    test('BR1.10: language not covered', () {
      final phone = _resolve(locale: 'ja-JP');
      final desktop = _resolve(device: _mac, locale: 'ja-JP');

      expect(phone.reason, ReasonKind.languageNotCoveredUsingDevice);
      expect(desktop.reason, ReasonKind.noModelCoversLanguage);
      expect(desktop.actions, [RecoveryAction.changeLanguage]);
    });

    test('BR1.6: a failed start falls back on a phone only', () {
      final phone = _resolve(failed: {'a'});
      final desktop = _resolve(device: _mac, failed: {'a'});

      expect(phone.outcome, SelectionOutcome.useDeviceFallback);
      expect(phone.reason, ReasonKind.localFailedUsingDevice);
      expect(desktop.outcome, SelectionOutcome.blocked);
      expect(desktop.actions, [
        RecoveryAction.retry,
        RecoveryAction.checkModel,
      ]);
    });
  });

  group('explicit choice (BR1.5)', () {
    const chosen = EngineChoice.local('a');

    test('uses the model when ready', () {
      expect(_resolve(choice: chosen).outcome, SelectionOutcome.useLocal);
    });

    final blocked = <String, (SelectionResult Function(), ReasonKind)>{
      'not installed': (
        () => _resolve(choice: chosen, state: InstallState.absent),
        ReasonKind.explicitChoiceNotInstalled,
      ),
      'corrupt': (
        () => _resolve(choice: chosen, state: InstallState.corrupt),
        ReasonKind.explicitChoiceNeedsDownloadAgain,
      ),
      'below the limits': (
        () => _resolve(choice: chosen, device: _smallPhone),
        ReasonKind.explicitChoiceNotSupportedHere,
      ),
      'not in the catalog': (
        () => _resolve(choice: const EngineChoice.local('gone')),
        ReasonKind.explicitChoiceNotSupportedHere,
      ),
      'without the language': (
        () => _resolve(choice: chosen, locale: 'ja-JP'),
        ReasonKind.explicitChoiceLanguageNotCovered,
      ),
      'failing to start': (
        () => _resolve(choice: chosen, failed: {'a'}),
        ReasonKind.explicitChoiceFailedToStart,
      ),
    };

    for (final entry in blocked.entries) {
      test('is blocked when ${entry.key}, with nothing substituted', () {
        final result = entry.value.$1();

        expect(result.outcome, SelectionOutcome.blocked);
        expect(result.reason, entry.value.$2);
        expect(result.isFallback, isFalse);
        expect(
          result.actions,
          contains(RecoveryAction.useAutomaticThisSession),
        );
      });
    }

    test('device on a phone is used as chosen', () {
      final result = _resolve(choice: const EngineChoice.device());

      expect(result.outcome, SelectionOutcome.useDeviceChosen);
      expect(result.modelId, isNull);
    });

    test('BR1.1: device on a desktop is read as automatic', () {
      final result = _resolve(
        device: _mac,
        choice: const EngineChoice.device(),
      );

      expect(result.outcome, SelectionOutcome.useLocal);
    });
  });

  group('hardware banners', () {
    HardwareBanner? banner(DeviceProfile device, [List<ModelEntry>? models]) =>
        hardwareBanner(
          models: models ?? [_model('a')],
          device: device,
          localeId: 'en-US',
        );

    test('BR9.1: no model fits a desktop', () {
      expect(
        banner(
          const DeviceProfile(
            platform: DevicePlatform.windows,
            architecture: CpuArchitecture.arm64,
          ),
        ),
        HardwareBanner.noEngineAvailable,
      );
    });

    test('BR9.2: the applying model is unmeasured for the device class', () {
      expect(banner(_mac), HardwareBanner.untestedHardware);
    });

    test('BR9.2: no banner once measured', () {
      final measured = _model('a').copyWith(
        measurements: [genMeasurement(Random(1), 'en', 'macos-arm64')],
      );

      expect(banner(_mac, [measured]), isNull);
    });

    test('phones never show a banner', () {
      expect(banner(_smallPhone), isNull);
      expect(banner(_phone), isNull);
    });
  });

  test('BR1.2: the picker lists only models that pass the limits', () {
    expect(eligibleModels([_model('a')], _phone), hasLength(1));
    expect(eligibleModels([_model('a')], _smallPhone), isEmpty);
  });
}
