import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:permission_handler_platform_interface/permission_handler_platform_interface.dart';
import 'package:zip_core/src/services/stt/stt_engine_registry.dart';
import 'package:zip_core/src/services/stt/stt_session_manager.dart';
import 'package:zip_core/src/stt/stt_session_event_source.dart';

import '../helpers/mock_permission_handler.dart';
import '../helpers/mock_stt_engine.dart';

class _EventSourceEngine extends MockSttEngine
    implements SttSessionEventSource {
  _EventSourceEngine() : super(engineId: 'events');

  void Function(SttSessionEvent)? listener;

  @override
  void setSessionEventListener(void Function(SttSessionEvent)? value) =>
      listener = value;
}

void main() {
  late _EventSourceEngine engine;
  late SttSessionManager manager;

  setUp(() {
    engine = _EventSourceEngine();
    manager = SttSessionManager(
      registry: SttEngineRegistry()..register(engine),
    );
    final permissions = MockPermissionHandlerPlatform();
    PermissionHandlerPlatform.instance = permissions;
    when(
      () => permissions.checkPermissionStatus(Permission.microphone),
    ).thenAnswer((_) async => PermissionStatus.granted);
  });

  Future<List<SttSessionEvent>> initialize() async {
    final events = <SttSessionEvent>[];
    manager.sessionEventListener = events.add;
    await manager.initialize(
      engineId: 'events',
      localeId: 'en-US',
      onResult: (_) {},
      onError: (_) {},
    );
    return events;
  }

  test('D6: events of the engine reach the session', () async {
    final events = await initialize();

    SttSessionEvent.values.forEach(engine.listener!);

    expect(events, SttSessionEvent.values);
  });

  test('dispose removes the listener', () async {
    await initialize();

    manager.dispose();

    expect(engine.listener, isNull);
  });
}
