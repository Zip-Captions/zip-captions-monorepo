import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/local_stt/selection/engine_choice.dart';
import 'package:zip_core/src/providers/base_settings_notifier.dart';

part 'engine_choice_provider.g.dart';

/// The persisted engine setting (BR1.1).
@Riverpod(keepAlive: true)
class EngineChoiceNotifier extends _$EngineChoiceNotifier {
  static const _key = 'stt.engineChoice';

  @override
  EngineChoice build() => engineChoiceFromStored(
    ref.read(sharedPreferencesProvider).get(_key),
  );

  /// Sets and persists the choice.
  Future<void> set(EngineChoice choice) async {
    state = choice;
    await ref.read(sharedPreferencesProvider).setString(_key, choice.stored);
  }
}
