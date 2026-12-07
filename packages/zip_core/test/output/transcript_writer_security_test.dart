// What the writer stores as the device's security changes mid-session.

import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/zip_core.dart';

import '../helpers/db_helpers.dart';

void main() {
  late TranscriptRepository repo;
  late TranscriptWriterTarget writer;
  var now = DateTime.utc(2026);

  setUp(() async {
    now = DateTime.utc(2026);
    repo = TranscriptRepository(await buildTestDatabase());
    writer =
        TranscriptWriterTarget(
          repository: repo,
          settings: const TranscriptSettings(),
          now: () => now,
        )..onCaptionEvent(
          const SessionStateEvent(RecordingState.recording(sessionId: 's')),
        );
  });

  tearDown(() => repo.dispose());

  void say(String text, {required int atSecond}) {
    now = DateTime.utc(2026, 1, 1, 0, 0, atSecond);
    writer.onCaptionEvent(
      SttResultEvent(
        SttResult(
          text: text,
          isFinal: true,
          confidence: 1,
          timestamp: now,
          sourceId: 'mic',
        ),
      ),
    );
  }

  Future<List<(String, int)>> saved() async {
    await writer.finalizeCurrentSession();
    return [
      for (final s in await repo.getSegments('s')) (s.text, s.endTimeMs),
    ];
  }

  test('nothing is written while a check runs', () async {
    writer.setDeviceSecured(secured: null);
    say('held', atSecond: 10);
    await pumpEventQueue();

    expect(await repo.getSessions(), isEmpty);
  });

  test('held speech is saved with its own time when secured', () async {
    writer.setDeviceSecured(secured: null);
    say('held', atSecond: 10);
    now = DateTime.utc(2026, 1, 1, 0, 0, 20);
    writer.setDeviceSecured(secured: true);

    expect(await saved(), [('held', 10000)]);
  });

  test('held speech is discarded when unsecured', () async {
    writer.setDeviceSecured(secured: null);
    say('held', atSecond: 10);
    writer.setDeviceSecured(secured: false);

    expect(await saved(), isEmpty);
  });

  test('queued writes are dropped when unsecured', () async {
    say('one', atSecond: 10);
    say('two', atSecond: 20);
    writer
      ..setDeviceSecured(secured: null)
      ..setDeviceSecured(secured: false);

    // The create had already started; neither save had.
    expect(await saved(), isEmpty);
    expect((await repo.getSessions()).single.segmentCount, 0);
  });

  test('queued writes wait for a check, then run', () async {
    say('one', atSecond: 10);
    writer.setDeviceSecured(secured: null);
    await pumpEventQueue();
    expect(await repo.getSegments('s'), isEmpty);
    writer.setDeviceSecured(secured: true);

    expect(await saved(), [('one', 10000)]);
  });

  test(
    'writes waiting on a check are dropped when the session stops',
    () async {
      say('one', atSecond: 10);
      writer.setDeviceSecured(secured: null);
      final stopped = writer.finalizeCurrentSession();
      writer.setDeviceSecured(secured: true);
      await stopped;

      expect(await repo.getSegments('s'), isEmpty);
    },
  );

  test('a row dropped before it was created is asked for again', () async {
    writer.setDeviceSecured(secured: null);
    say('held', atSecond: 10);
    writer
      ..setDeviceSecured(secured: true)
      ..setDeviceSecured(secured: false)
      ..setDeviceSecured(secured: true);
    say('after', atSecond: 20);

    expect(await saved(), contains(('after', 20000)));
  });

  test('the timeline and count carry on across a gap', () async {
    say('before', atSecond: 10);
    await pumpEventQueue();
    writer.setDeviceSecured(secured: false);
    say('unsecured', atSecond: 11);
    writer.setDeviceSecured(secured: true);
    say('after', atSecond: 12);

    expect(await saved(), [('before', 10000), ('after', 12000)]);
    expect((await repo.getSessions()).single.segmentCount, 2);
  });
}
