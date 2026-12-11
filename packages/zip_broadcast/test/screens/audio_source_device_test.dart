import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zip_broadcast/src/providers/audio_input_config_notifier.dart';
import 'package:zip_broadcast/src/providers/broadcast_engine_source_provider.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle;

import '../helpers/fake_notifiers.dart';
import '../helpers/zb_test_harness.dart';

class _Capture implements PcmCaptureService {
  @override
  bool get canOpenSeveralInputs => true;

  @override
  Future<List<CaptureDevice>> devices() async => const [
    CaptureDevice(id: 'usb-1', name: 'USB microphone'),
    CaptureDevice(id: 'usb-2', name: 'Desk microphone'),
  ];

  @override
  Future<PcmCapture> open({String? deviceId}) =>
      throw const CaptureException(CaptureFailureKind.failed);
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<ProviderContainer> pumpScreen(
    WidgetTester tester, {
    int limit = 4,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      buildZbApp(
        prefs: prefs,
        initialLocation: '/audio-inputs',
        overrides: [
          audioInputConfigNotifierProvider.overrideWith(
            FakeTwoInputAudioInputConfigNotifier.new,
          ),
          pcmCaptureServiceProvider.overrideWithValue(_Capture()),
          broadcastInputLimitProvider.overrideWithValue(limit),
        ],
      ),
    );
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(
      tester.element(find.byType(Scaffold).first),
    );
  }

  Finder dropdown(int index) => find
      .byWidgetPredicate((w) => w is DropdownButtonFormField<String>)
      .at(index);

  testWidgets('D5: each card offers the system default and the devices', (
    tester,
  ) async {
    await pumpScreen(tester);

    await tester.tap(dropdown(0));
    await tester.pumpAndSettle();

    expect(find.text('USB microphone'), findsWidgets);
    expect(find.text('Desk microphone'), findsWidgets);
    expect(find.text('System default'), findsWidgets);
  });

  testWidgets('D5: a chosen device is saved and not offered to the others', (
    tester,
  ) async {
    final container = await pumpScreen(tester);
    final first = container.read(audioInputConfigNotifierProvider).first;

    await tester.tap(dropdown(0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('USB microphone').last);
    await tester.pumpAndSettle();

    final saved = container.read(audioInputConfigNotifierProvider).first;
    expect(saved.deviceId, first.deviceId);
    expect(saved.captureDeviceId, 'usb-1');
    expect(saved.name, 'USB microphone');

    await tester.tap(dropdown(1));
    await tester.pumpAndSettle();
    expect(find.text('USB microphone'), findsOneWidget);
  });

  testWidgets('BR6.3: the one-input limit is shown', (tester) async {
    await pumpScreen(tester, limit: 1);

    expect(
      find.textContaining('one microphone at a time'),
      findsOneWidget,
    );
  });

  testWidgets('no limit message where several inputs can open', (tester) async {
    await pumpScreen(tester);

    expect(find.textContaining('one microphone at a time'), findsNothing);
  });
}
