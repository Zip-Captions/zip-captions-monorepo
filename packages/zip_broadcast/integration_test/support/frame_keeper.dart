import 'dart:async';

import 'package:flutter/scheduler.dart';

/// Wraps the engine's begin-frame handler so every real frame's stamp goes
/// through [stamps]. A handler that is not set yet (null) is called as nothing.
void Function(Duration) monotonicBeginFrame(
  MonotonicStamps stamps,
  void Function(Duration)? handleBegin,
) =>
    (stamp) => handleBegin?.call(stamps.next(stamp));

/// Frame stamps that never go back.
///
/// A real frame carries the time of its vsync. Under load the UI thread can be
/// busy for a second or more, and the frame then arrives later than a frame
/// the keeper drew itself, with an older stamp. An animation started on the
/// keeper's frame would see time run backwards (`elapsedInSeconds >= 0.0`).
/// Every stamp, real or synthetic, goes through [next], which never returns
/// less than the one before.
class MonotonicStamps {
  Duration _last = Duration.zero;

  /// [candidate], or the last stamp issued when that is later.
  Duration next(Duration candidate) {
    if (candidate > _last) _last = candidate;
    return _last;
  }
}

/// Draws a frame itself when the platform is overdue with one.
///
/// In an integration test `pump()` completes only when a frame is drawn, and
/// macOS delivers no frames to a window that is not being displayed (hidden,
/// or covered by another window). Without this the suite stops until someone
/// brings the window forward.
///
/// It calls the two frame handlers directly. `scheduleWarmUpFrame` is not
/// used: it locks pointer events until a later frame, and the test binding
/// drops a tap that was queued during that lock.
Timer keepFramesComing({
  Duration patience = const Duration(milliseconds: 250),
}) {
  final binding = SchedulerBinding.instance;
  final stamps = MonotonicStamps();
  // `ensureFrameCallbacksRegistered` first: the binding registers its handler
  // only when none is set, so wrapping an unset one would drop it.
  // The method is protected only by annotation; the keeper stands in for the
  // binding's own caller of it.
  // ignore: invalid_use_of_protected_member
  binding.ensureFrameCallbacksRegistered();
  final dispatcher = binding.platformDispatcher;
  final handleBegin = dispatcher.onBeginFrame;
  dispatcher.onBeginFrame = monotonicBeginFrame(stamps, handleBegin);
  final sinceLastFrame = Stopwatch()..start();
  binding.addPersistentFrameCallback((_) => sinceLastFrame.reset());
  // Timed apart from drawing: the engine's timestamp can move on a frame that
  // is begun and never drawn.
  var lastStamp = Duration.zero;
  final sinceStamp = Stopwatch()..start();
  // The root zone: this timer belongs to the run, not to one test.
  return Zone.root.run(() {
    return Timer.periodic(patience, (_) {
      if (binding.currentSystemFrameTimeStamp != lastStamp) {
        lastStamp = binding.currentSystemFrameTimeStamp;
        sinceStamp.reset();
      }
      // Not gated on `hasScheduledFrame`: a hidden app has frame scheduling
      // turned off, which is exactly when a frame is needed.
      if (sinceLastFrame.elapsed > patience &&
          binding.schedulerPhase == SchedulerPhase.idle) {
        // A timestamp that moves on, or animations never finish. It runs
        // behind the engine's clock, so a later real frame does not go back.
        final behind = sinceStamp.elapsed - patience ~/ 2;
        binding
          ..handleBeginFrame(
            stamps.next(
              lastStamp + (behind.isNegative ? Duration.zero : behind),
            ),
          )
          ..handleDrawFrame();
      }
    });
  });
}
