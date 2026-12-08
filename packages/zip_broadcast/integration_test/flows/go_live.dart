import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/zip_core.dart';

import '../support/actions.dart';
import '../support/test_world.dart';
import '../support/wait.dart';

const _nameField = Key('broadcast-session-name-field');
const _goLive = Key('broadcast-go-live-button');
const _end = Key('broadcast-end-button');
const _banner = Key('broadcast-captions-banner');

Future<void> _enterName(
  WidgetTester tester, [
  String name = 'Rehearsal',
]) async {
  await waitForFinder(tester, find.byKey(_nameField));
  await tester.enterText(find.byKey(_nameField), name);
  await tester.pump(const Duration(milliseconds: 200));
}

/// Opens the Go Live screen, names the session and goes live.
Future<void> _startBroadcast(WidgetTester tester) async {
  await goLiveScreen(tester);
  await _enterName(tester);
  await tapOn(tester, find.byKey(_goLive));
  await waitForFinder(tester, find.byKey(_end, skipOffstage: false));
}

bool _goLiveEnabled(WidgetTester tester) =>
    tester.widget<FilledButton>(find.byKey(_goLive)).onPressed != null;

void goLiveFlows() {
  group('go live', () {
    testWidgets('LIVE-1 signed out covers the form', (tester) async {
      final world = await TestWorld.create(signedIn: false);
      await world.launch(tester);

      await goLiveScreen(tester);

      await waitForFinder(
        tester,
        find.byKey(const Key('broadcast-signed-out-overlay')),
      );
      expect(_goLiveEnabled(tester), isFalse);
      await world.close(tester);
    });

    testWidgets('LIVE-2 going live starts the transport and publishes', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);

      await _startBroadcast(tester);

      expect(world.transport.startCount, 1);
      expect(world.signaling.channel.publishLiveCount, 1);
      expect(find.byKey(_banner), findsOneWidget);
      await world.close(tester);
    });

    testWidgets('LIVE-3 auto-start captions with the broadcast', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await goLiveScreen(tester);
      await tapOn(
        tester,
        find.byKey(const Key('broadcast-auto-start-switch')),
      );

      await _startBroadcast(tester);

      expect(world.engine.startCount, 1);
      expect(find.byKey(_banner), findsNothing);
      await world.close(tester);
    });

    testWidgets('LIVE-4 the viewer list follows joins and leaves', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await _startBroadcast(tester);

      world.transport.emitViewers([
        ViewerConnectionInfo(
          peerId: 'peer-1',
          connectionType: ConnectionType.p2pDirect,
          connectedAt: DateTime.now(),
        ),
      ]);
      const row = Key('broadcast-viewer-peer-1');
      await waitForFinder(tester, find.byKey(row, skipOffstage: false));
      expect(
        find.descendant(
          of: find.byKey(const Key('broadcast-viewer-count-stat')),
          matching: find.textContaining('1 of '),
        ),
        findsOneWidget,
      );

      world.transport.emitViewers(const []);
      await waitFor(
        tester,
        'the viewer to leave',
        () => find.byKey(row, skipOffstage: false).evaluate().isEmpty,
      );
      await world.close(tester);
    });

    testWidgets('LIVE-5 captioning controls follow the state', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await _startBroadcast(tester);

      await tapOn(
        tester,
        find.byKey(const Key('broadcast-start-captioning-button')),
      );
      await waitFor(
        tester,
        'the banner to clear',
        () => find.byKey(_banner).evaluate().isEmpty,
      );

      await tapOn(
        tester,
        find.byKey(const Key('broadcast-pause-captioning-button')),
      );
      await waitForFinder(tester, find.byKey(_banner, skipOffstage: false));

      await tapOn(
        tester,
        find.byKey(const Key('broadcast-resume-captioning-button')),
      );
      await waitFor(
        tester,
        'the banner to clear',
        () => find.byKey(_banner).evaluate().isEmpty,
      );
      expect(world.engine.pauseCount, 1);
      expect(world.engine.resumeCount, 1);
      await world.close(tester);
    });

    testWidgets('LIVE-6 sign out is refused while live', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await _startBroadcast(tester);

      await openSettingsSection(tester, l10n.settingsAccount);
      await tapOn(tester, find.text(l10n.signInSignOut));

      await waitForFinder(tester, find.text(l10n.broadcastSignOutRefused));
      expect(world.auth.currentUserId, isNotNull);
      expect(world.transport.stopCount, 0);
      await world.close(tester);
    });

    testWidgets('LIVE-7 ending unwinds and allows another broadcast', (
      tester,
    ) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await _startBroadcast(tester);

      await tapOn(tester, find.byKey(_end, skipOffstage: false));

      await waitForFinder(tester, find.byKey(_goLive, skipOffstage: false));
      expect(world.transport.sent.whereType<Ended>().length, 1);
      expect(world.transport.endedSentCount, 1);
      expect(world.transport.stopCount, 1);
      expect(world.signaling.channel.closeCount, 1);

      await tapOn(tester, find.byKey(_goLive, skipOffstage: false));
      await waitForFinder(tester, find.byKey(_end, skipOffstage: false));
      expect(world.transport.startCount, 2);
      await world.close(tester);
    });

    final failures = <String, (void Function(TestWorld), String, int)>{
      'identity': (
        (w) => w.identity.fail = true,
        l10n.broadcastFailureIdentityUnavailable,
        0,
      ),
      'relay': (
        (w) => w.ice.fail = true,
        l10n.broadcastFailureRelayUnavailable,
        0,
      ),
      'transport': (
        (w) => w.transport.failStart = true,
        l10n.broadcastFailureUnknown,
        0,
      ),
      'signaling': (
        (w) => w.signaling.channel.failPublish = true,
        l10n.broadcastFailureSignalingUnavailable,
        1,
      ),
    };
    for (final MapEntry(key: step, value: (arrange, message, stops))
        in failures.entries) {
      testWidgets('LIVE-8 a $step failure shows why and unwinds', (
        tester,
      ) async {
        final world = await TestWorld.create();
        arrange(world);
        await world.launch(tester);
        await goLiveScreen(tester);
        await _enterName(tester);

        await tapOn(tester, find.byKey(_goLive));

        final card = find.byKey(
          const Key('broadcast-failure-card'),
          skipOffstage: false,
        );
        await waitForFinder(tester, card);
        expect(
          find.descendant(
            of: card,
            matching: find.text(message, skipOffstage: false),
            skipOffstage: false,
          ),
          findsOneWidget,
        );
        expect(world.transport.stopCount, stops);
        await world.close(tester);
      });
    }

    testWidgets('LIVE-9 an empty session name cannot go live', (tester) async {
      final world = await TestWorld.create();
      await world.launch(tester);
      await goLiveScreen(tester);
      await _enterName(tester);
      expect(_goLiveEnabled(tester), isTrue);

      await _enterName(tester, '');

      await waitForFinder(
        tester,
        find.text(l10n.broadcastSessionNameErrorEmpty),
      );
      expect(_goLiveEnabled(tester), isFalse);
      await world.close(tester);
    });
  });
}
