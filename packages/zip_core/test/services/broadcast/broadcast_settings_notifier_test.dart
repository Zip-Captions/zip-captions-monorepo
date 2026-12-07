import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_core/zip_core.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<ProviderContainer> containerWith(Map<String, Object> stored) async {
    SharedPreferences.setMockInitialValues(stored);
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('starts with the defaults when nothing is stored', () async {
    final container = await containerWith({});

    final settings = container.read(broadcastSettingsNotifierProvider);
    await pumpEventQueue();

    expect(settings, const BroadcastSettings());
  });

  test('restores the stored session name and auto-start', () async {
    final container = await containerWith({
      'broadcast.sessionName': 'Saved name',
      'broadcast.autoStartCaptioning': true,
    });

    container.read(broadcastSettingsNotifierProvider);
    await pumpEventQueue();

    expect(
      container.read(broadcastSettingsNotifierProvider),
      const BroadcastSettings(
        sessionName: 'Saved name',
        autoStartCaptioning: true,
      ),
    );
  });
}
