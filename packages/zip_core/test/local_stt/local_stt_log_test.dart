import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:zip_core/src/local_stt/local_stt_log.dart';

void main() {
  late List<LogRecord> records;

  setUp(() {
    records = [];
    hierarchicalLoggingEnabled = true;
    Logger.root.level = Level.ALL;
    final subscription = Logger.root.onRecord.listen(records.add);
    addTearDown(subscription.cancel);
  });

  test('writes the event name and its typed fields', () {
    localSttLog(
      LocalSttEvent.modelLoaded,
      fields: {
        LocalSttField.milliseconds: const LogValue.number(1800),
        LocalSttField.ok: const LogValue.flag(value: true),
        LocalSttField.kind: const LogValue.kind(LocalSttEvent.behind),
      },
    );

    expect(records.single.loggerName, 'zip_core.localStt');
    expect(
      records.single.message,
      'modelLoaded milliseconds=1800 ok=true kind=behind',
    );
    expect(records.single.error, isNull);
  });

  test('writes an event without fields', () {
    localSttLog(LocalSttEvent.modelLoadStarted);

    expect(records.single.message, 'modelLoadStarted');
  });
}
