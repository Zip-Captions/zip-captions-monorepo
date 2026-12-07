import 'dart:async';

import 'package:flutter/scheduler.dart';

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
void keepFramesComing({
  Duration patience = const Duration(milliseconds: 250),
}) {
  final binding = SchedulerBinding.instance;
  final sinceLastFrame = Stopwatch()..start();
  binding.addPersistentFrameCallback((_) => sinceLastFrame.reset());
  // Timed apart from drawing: the engine's timestamp can move on a frame that
  // is begun and never drawn.
  var lastStamp = Duration.zero;
  final sinceStamp = Stopwatch()..start();
  // The root zone: this timer belongs to the run, not to one test.
  Zone.root.run(() {
    Timer.periodic(patience, (_) {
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
            lastStamp + (behind.isNegative ? Duration.zero : behind),
          )
          ..handleDrawFrame();
      }
    });
  });
}
