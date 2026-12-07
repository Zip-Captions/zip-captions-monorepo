import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_broadcast/src/providers/browser_source_url_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<String> urlFor({required bool enabled}) async {
    SharedPreferences.setMockInitialValues({
      'output.browserSourceEnabled': enabled,
      'output.browserSourcePort': 9123,
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final sub = container.listen(browserSourceUrlProvider, (_, _) {});
    // The settings notifier loads from preferences asynchronously.
    await pumpEventQueue();
    return sub.read();
  }

  test('is the address of the caption page when enabled', () async {
    expect(await urlFor(enabled: true), 'http://localhost:9123/');
  });

  test('is empty when disabled', () async {
    expect(await urlFor(enabled: false), '');
  });
}
