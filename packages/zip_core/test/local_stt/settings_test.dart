import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice_provider.dart';
import 'package:zip_core/src/local_stt/silence/silence_policy.dart';
import 'package:zip_core/src/local_stt/silence/silence_policy_provider.dart';
import 'package:zip_core/src/providers/base_settings_notifier.dart';

import '../helpers/pbt.dart';

Future<ProviderContainer> _container(
  Map<String, Object> values, {
  SilencePolicy? defaults,
}) async {
  SharedPreferences.setMockInitialValues(values);
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      if (defaults != null) silenceDefaultsProvider.overrideWithValue(defaults),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('engine choice', () {
    test('BR1.1: absent, unknown and old engine ids are automatic', () async {
      for (final stored in <Map<String, Object>>[
        {},
        {'stt.engineChoice': 'cloud'},
        {'stt.engineChoice': 'local:'},
        {'stt.engineChoice': 42},
        {'stt.activeEngineId': 'platform'},
      ]) {
        final container = await _container(stored);

        expect(
          container.read(engineChoiceNotifierProvider),
          const EngineChoice.automatic(),
          reason: '$stored',
        );
      }
    });

    test('a choice is stored and read back', () async {
      for (final choice in const [
        EngineChoice.automatic(),
        EngineChoice.device(),
        EngineChoice.local('nemotron'),
      ]) {
        final container = await _container({});
        await container.read(engineChoiceNotifierProvider.notifier).set(choice);
        container.invalidate(engineChoiceNotifierProvider);

        expect(container.read(engineChoiceNotifierProvider), choice);
      }
    });
  });

  group('silence setting', () {
    Glados<int>((r) => r.nextInt(400) - 200).test(
      'TP-10: clamping twice equals clamping once, within 1 to 60',
      (minutes) {
        final once = clampSilenceMinutes(minutes);

        expect(clampSilenceMinutes(once), once);
        expect(once, inInclusiveRange(1, 60));
      },
    );

    test('BR8.1: Zip Captions defaults to stop after five minutes', () async {
      final container = await _container({});

      final policy = container.read(silencePolicyNotifierProvider);

      expect(policy.enabled, isTrue);
      expect(policy.minutes, 5);
      expect(policy.action, SilenceAction.stop);
      expect(policy.timeout, const Duration(minutes: 5));
    });

    test('an app may default to off and pause', () async {
      final container = await _container(
        {},
        defaults: const SilencePolicy(
          enabled: false,
          action: SilenceAction.pause,
        ),
      );

      expect(container.read(silencePolicyNotifierProvider).timeout, isNull);
    });

    test('BR8.1: changes persist and stored values are clamped', () async {
      final container = await _container({'silence.minutes': 600});
      expect(container.read(silencePolicyNotifierProvider).minutes, 60);

      final notifier = container.read(silencePolicyNotifierProvider.notifier);
      await notifier.setMinutes(0);
      await notifier.setEnabled(enabled: false);
      container.invalidate(silencePolicyNotifierProvider);

      final policy = container.read(silencePolicyNotifierProvider);
      expect(policy.minutes, 1);
      expect(policy.enabled, isFalse);
    });
  });
}
