import 'dart:async';
import 'dart:ui';

import 'package:logging/logging.dart';
import 'package:zip_core/overlay.dart';
import 'package:zip_core/zip_core.dart' hide Failed;

import '../../test/helpers/fake_display_enumerator.dart';

class FakeAuthService implements AuthService {
  FakeAuthService({required bool signedIn})
    : currentUserId = signedIn ? 'test-user' : null;

  final _changes = StreamController<AuthState>.broadcast();

  @override
  String? currentUserId;

  @override
  Stream<AuthState> get authStateChanges => _changes.stream;

  @override
  Future<void> signIn(String providerId) async {
    currentUserId = 'test-user';
    _changes.add(const AuthState.signedIn(userId: 'test-user'));
  }

  @override
  Future<void> signOut() async {
    currentUserId = null;
    _changes.add(const AuthState.signedOut());
  }
}

class FakeIdentityRepository implements BroadcastIdentityRepository {
  bool fail = false;

  @override
  Future<BroadcastId> getOrCreateMine() async {
    if (fail) throw StateError('identity');
    return BroadcastId.parse('K7M9X2');
  }
}

class FakeIceServerProvider implements IceServerProvider {
  bool fail = false;

  @override
  Future<List<IceServer>> iceServersFor(String sessionId) async {
    if (fail) throw StateError('relay');
    return const [];
  }

  @override
  Future<List<IceServer>> iceServersForBroadcast(String broadcastId) async =>
      const [];
}

class FakeStatusChannel implements StatusChannel {
  bool failPublish = false;
  int publishLiveCount = 0;
  int closeCount = 0;

  @override
  Future<void> publishLive({
    required String sessionId,
    required String sessionName,
  }) async {
    if (failPublish) throw StateError('signaling');
    publishLiveCount++;
  }

  @override
  Future<void> publishOffline() async {}

  @override
  Stream<BroadcastStatus> watch() => const Stream.empty();

  @override
  Future<void> close() async => closeCount++;
}

class FakeSignalingService implements SignalingService {
  final channel = FakeStatusChannel();

  @override
  StatusChannel statusChannel(BroadcastId id) => channel;

  @override
  Stream<JoinRequest> joinRequests(BroadcastId broadcastId) =>
      const Stream.empty();

  @override
  Future<void> submitJoinRequest(BroadcastId broadcastId, String peerId) =>
      throw UnimplementedError();

  @override
  SessionSignalingChannel sessionChannel(String sessionId, String peerId) =>
      throw UnimplementedError();
}

class FakeBroadcastTransport implements BroadcastTransport {
  bool failStart = false;
  int startCount = 0;
  int stopCount = 0;
  int endedSentCount = 0;
  final sent = <CaptionWireMessage>[];
  final _viewers = StreamController<List<ViewerConnectionInfo>>.broadcast();

  void emitViewers(List<ViewerConnectionInfo> viewers) => _viewers.add(viewers);

  @override
  Future<void> start(BroadcastTransportContext context) async {
    if (failStart) throw StateError('transport');
    startCount++;
  }

  @override
  Future<void> stop() async => stopCount++;

  @override
  void sendToAll(CaptionWireMessage message) => sent.add(message);

  @override
  void sendTo(String peerId, CaptionWireMessage message) => sent.add(message);

  @override
  Stream<List<ViewerConnectionInfo>> get viewers => _viewers.stream;

  @override
  Stream<String> get viewerJoined => const Stream.empty();

  @override
  Stream<String> get viewerLeft => const Stream.empty();

  @override
  Future<void> sendBroadcastEnded() async => endedSentCount++;
}

class CountingWakeLockService implements WakeLockService {
  int acquireCount = 0;
  int releaseCount = 0;
  int pauseCount = 0;

  @override
  WakeLockSettings get settings => const WakeLockSettings();

  @override
  void updateSettings(WakeLockSettings settings) {}

  @override
  Future<void> acquire() async => acquireCount++;

  @override
  Future<void> release() async => releaseCount++;

  @override
  Future<void> onPause() async => pauseCount++;
}

const testDisplays = [
  DisplayInfo(
    id: 'primary',
    label: 'Built-in',
    bounds: Rect.fromLTWH(0, 0, 1920, 1080),
    scaleFactor: 1,
    isPrimary: true,
  ),
  DisplayInfo(
    id: 'second',
    label: 'Projector',
    bounds: Rect.fromLTWH(1920, 0, 1280, 720),
    scaleFactor: 1,
    isPrimary: false,
  ),
];

/// The platform side of one overlay window kind. Records window calls and
/// lets a test report the window ready, failed or closed.
class FakeWindowPlatform
    implements DesktopWindowService, SubWindowClosedChannel {
  bool failCreate = false;
  int _nextId = 1;
  final created = <int>[];
  final shown = <int>[];
  final closedByApp = <int>[];
  OverlayMethodHandler? _handler;
  final _closed = StreamController<int>.broadcast();

  OverlayWindowController controller(OverlayWindowMode mode) =>
      OverlayWindowController(
        windowService: this,
        enumerator: FakeDisplayEnumerator(initial: testDisplays),
        handlerInstaller: (handler) => _handler = handler,
        log: Logger('test.window'),
        mode: mode,
        closeChannel: this,
      );

  /// The new window's engine reports that it is ready.
  Future<void> reportReady() => _handler!('overlayReady', created.last);

  /// The user closes the window with the operating system's own control.
  void closeFromOutside() => _closed.add(created.last);

  @override
  bool get isSupported => true;

  @override
  Future<int> createWindow(String arguments) async {
    if (failCreate) throw StateError('window');
    final id = _nextId++;
    created.add(id);
    return id;
  }

  @override
  Future<void> closeWindow(int windowId) async => closedByApp.add(windowId);

  @override
  Future<void> setFrame(int windowId, Rect frame) async {}

  @override
  Future<void> show(int windowId) async => shown.add(windowId);

  @override
  Future<void> invokeMethod(
    int windowId,
    String method,
    dynamic arguments,
  ) async {}

  @override
  void install() {}

  @override
  Stream<int> get closed => _closed.stream;

  @override
  void dispose() {}
}
