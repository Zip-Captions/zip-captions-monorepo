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
  // The root zone: this timer belongs to the run, not to one test.
  Zone.root.run(() {
    Timer.periodic(patience, (_) {
      // Not gated on `hasScheduledFrame`: a hidden app has frame scheduling
      // turned off, which is exactly when a frame is needed.
      if (sinceLastFrame.elapsed > patience &&
          binding.schedulerPhase == SchedulerPhase.idle) {
        // A timestamp that moves on, or animations never finish. It stays
        // behind the engine's clock, so later real frames do not go back.
        binding
          ..handleBeginFrame(
            binding.currentSystemFrameTimeStamp + sinceLastFrame.elapsed,
          )
          ..handleDrawFrame();
      }
    });
  });
}
