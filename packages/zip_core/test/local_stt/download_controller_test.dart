import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/device/device_profile.dart';
import 'package:zip_core/src/local_stt/install/install_progress.dart';
import 'package:zip_core/src/local_stt/install/install_state.dart';
import 'package:zip_core/src/local_stt/install/model_installer.dart';
import 'package:zip_core/src/local_stt/session/local_stt_providers.dart';
import 'package:zip_core/src/local_stt/session/model_download_controller.dart';
import 'package:zip_core/src/providers/base_settings_notifier.dart';
import 'package:zip_core/src/providers/wake_lock_service_provider.dart';

import '../helpers/fake_preferences.dart';
import '../helpers/local_stt_generators.dart';
import '../helpers/mock_wake_lock_service.dart';

final ModelEntry _model = genModelEntry(Random(1), modelId: 'local').copyWith(
  downloadSizeBytes: 600 * 1024 * 1024,
  hardLimits: const HardLimits(
    platforms: {DevicePlatform.android},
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

class _Installer extends Mock implements ModelInstaller {}

InstallProgress _at(InstallPhase phase, [InstallFailure? failure]) =>
    InstallProgress(
      modelId: 'local',
      phase: phase,
      totalBytes: 10,
      failure: failure,
    );

void main() {
  late _Installer installer;
  late FakePreferences preferences;
  late MockWakeLockService wakeLock;
  late Completer<InstallProgress> done;
  late InstallListener? listener;

  setUpAll(() => registerFallbackValue(_model));

  setUp(() {
    installer = _Installer();
    preferences = FakePreferences();
    wakeLock = MockWakeLockService();
    done = Completer();
    when(wakeLock.acquire).thenAnswer((_) async {});
    when(wakeLock.release).thenAnswer((_) async {});
    when(() => installer.stateOf(any())).thenReturn(InstallState.absent);
    when(
      () => installer.install(any(), onProgress: any(named: 'onProgress')),
    ).thenAnswer((i) {
      listener = i.namedArguments[#onProgress] as InstallListener?;
      return done.future;
    });
  });

  ProviderContainer containerWith() {
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        wakeLockServiceProvider.overrideWithValue(wakeLock),
        localModelsProvider.overrideWith((ref) async => [_model]),
        deviceProfileProvider.overrideWith(
          (ref) async => const DeviceProfile(
            platform: DevicePlatform.android,
            architecture: CpuArchitecture.arm64,
          ),
        ),
        modelInstallerProvider.overrideWith((ref) async => installer),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  ModelDownloadController controllerOf(ProviderContainer c) =>
      c.read(modelDownloadControllerProvider.notifier);

  Future<void> finish(InstallProgress last) async {
    done.complete(last);
    await pumpEventQueue();
  }

  group('BR4.1: the offer', () {
    test('the first-run step is offered once ever', () async {
      final first = controllerOf(containerWith());
      expect(await first.takeFirstRunOffer('en-US'), _model);

      final next = controllerOf(containerWith());
      expect(await next.takeFirstRunOffer('en-US'), isNull);
    });

    test('at Start it returns once per launch', () async {
      final subject = controllerOf(containerWith());
      expect(await subject.takeStartOffer('en-US'), _model);
      expect(await subject.takeStartOffer('en-US'), isNull);

      final relaunched = controllerOf(containerWith());
      expect(await relaunched.takeStartOffer('en-US'), _model);
    });

    test('nothing is offered with a model installed', () async {
      when(() => installer.stateOf(any())).thenReturn(InstallState.installed);
      final subject = controllerOf(containerWith());

      expect(await subject.takeFirstRunOffer('en-US'), isNull);
      expect(await subject.takeStartOffer('en-US'), isNull);
    });

    test('nothing is offered for a language no model covers', () async {
      final subject = controllerOf(containerWith());

      expect(await subject.takeStartOffer('ja-JP'), isNull);
    });
  });

  test('BR4.2: a download above 100 MB needs confirmation', () {
    final subject = controllerOf(containerWith());

    expect(subject.needsConfirmation(_model), isTrue);
    expect(
      subject.needsConfirmation(_model.copyWith(downloadSizeBytes: 1)),
      isFalse,
    );
  });

  test('progress is held while the user is elsewhere (BR4.3)', () async {
    final container = containerWith();
    final running = controllerOf(container).download(_model);
    await pumpEventQueue();

    listener!(_at(InstallPhase.extracting));
    expect(
      container.read(modelDownloadControllerProvider)['local']?.phase,
      InstallPhase.extracting,
    );

    await finish(_at(InstallPhase.done));
    expect(await running, isTrue);
  });

  test('a failure is kept until cleared', () async {
    final container = containerWith();
    final running = controllerOf(container).download(_model);
    await pumpEventQueue();

    await finish(_at(InstallPhase.failed, InstallFailure.network));

    expect(await running, isFalse);
    expect(
      container.read(modelDownloadControllerProvider)['local']?.failure,
      InstallFailure.network,
    );
    controllerOf(container).clear('local');
    expect(container.read(modelDownloadControllerProvider), isEmpty);
  });

  test('a cancelled download leaves nothing to show', () async {
    when(() => installer.cancel(any())).thenReturn(null);
    final container = containerWith();
    final running = controllerOf(container).download(_model);
    await pumpEventQueue();

    await controllerOf(container).cancel('local');
    await finish(_at(InstallPhase.failed, InstallFailure.cancelled));

    expect(await running, isFalse);
    expect(container.read(modelDownloadControllerProvider), isEmpty);
  });

  test('a cancel while unpacking is honoured though it installs', () async {
    when(() => installer.cancel(any())).thenReturn(null);
    var starts = 0;
    final container = containerWith();
    final pending = controllerOf(container).startAfterDownload(
      _model,
      () async => starts++,
    );
    await pumpEventQueue();

    await controllerOf(container).cancel('local');
    listener!(_at(InstallPhase.extracting));
    await finish(_at(InstallPhase.done));
    await pending;

    expect(starts, 0);
    expect(container.read(modelDownloadControllerProvider), isEmpty);
  });

  group('BR4.11: a start waiting for the model', () {
    test('proceeds when the model is ready', () async {
      var starts = 0;
      final subject = controllerOf(containerWith());
      final pending = subject.startAfterDownload(
        _model,
        () async => starts++,
      );
      await pumpEventQueue();
      expect(starts, 0);

      await finish(_at(InstallPhase.done));
      await pending;
      expect(starts, 1);
    });

    test('does not proceed once cancelled', () async {
      var starts = 0;
      final subject = controllerOf(containerWith());
      final pending = subject.startAfterDownload(
        _model,
        () async => starts++,
      );
      await pumpEventQueue();

      subject.cancelPendingStart();
      await finish(_at(InstallPhase.done));
      await pending;
      expect(starts, 0);
    });

    test('does not proceed after a failure', () async {
      var starts = 0;
      final subject = controllerOf(containerWith());
      final pending = subject.startAfterDownload(
        _model,
        () async => starts++,
      );
      await pumpEventQueue();

      await finish(_at(InstallPhase.failed, InstallFailure.network));
      await pending;
      expect(starts, 0);
    });
  });

  group('BR4.3: the screen stays awake while the view is visible', () {
    test('and is released when it closes', () async {
      final subject = controllerOf(containerWith());

      await subject.viewVisible(visible: true, sessionActive: false);
      verify(wakeLock.acquire).called(1);
      await subject.viewVisible(visible: false, sessionActive: false);
      verify(wakeLock.release).called(1);
    });

    test('but a running session keeps its own lock', () async {
      final subject = controllerOf(containerWith());

      await subject.viewVisible(visible: false, sessionActive: true);
      verifyNever(wakeLock.release);
    });
  });
}
