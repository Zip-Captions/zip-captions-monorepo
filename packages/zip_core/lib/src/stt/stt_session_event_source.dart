/// Something about the running session that is not a result or an error.
enum SttSessionEvent {
  /// Captions are behind and audio was dropped (BR11.5).
  behind,

  /// Captions have caught up.
  caughtUp,

  /// The system took the microphone; the session should pause (BR6.4).
  interrupted,
}

/// An engine that reports [SttSessionEvent]s; a sibling of `SttEngine`.
///
/// A mixin used only through `implements`, as `SttErrorSource` is.
mixin SttSessionEventSource {
  /// Sets, or clears with `null`, the listener.
  void setSessionEventListener(
    void Function(SttSessionEvent event)? listener,
  );
}
