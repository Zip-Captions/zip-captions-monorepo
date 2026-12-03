// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_session_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The broadcaster's own session orchestration (fixed shape, Application
/// Design; behavior designed in `business-logic-model.md`).
///
/// Explicit calls into already-shipped services (Units 2–5) — no reactive
/// watcher triggers a side effect (the project Riverpod convention).
/// Failure handling implements `business-rules.md` Rule 2's table exactly,
/// including its deliberate per-step unwind choices (e.g. step 6's target
/// create/register/prime failure is documented as "local operation;
/// failure = programming error" with no unwind — not an oversight).

@ProviderFor(BroadcastSessionNotifier)
final broadcastSessionNotifierProvider = BroadcastSessionNotifierProvider._();

/// The broadcaster's own session orchestration (fixed shape, Application
/// Design; behavior designed in `business-logic-model.md`).
///
/// Explicit calls into already-shipped services (Units 2–5) — no reactive
/// watcher triggers a side effect (the project Riverpod convention).
/// Failure handling implements `business-rules.md` Rule 2's table exactly,
/// including its deliberate per-step unwind choices (e.g. step 6's target
/// create/register/prime failure is documented as "local operation;
/// failure = programming error" with no unwind — not an oversight).
final class BroadcastSessionNotifierProvider
    extends
        $NotifierProvider<BroadcastSessionNotifier, BroadcasterSessionState> {
  /// The broadcaster's own session orchestration (fixed shape, Application
  /// Design; behavior designed in `business-logic-model.md`).
  ///
  /// Explicit calls into already-shipped services (Units 2–5) — no reactive
  /// watcher triggers a side effect (the project Riverpod convention).
  /// Failure handling implements `business-rules.md` Rule 2's table exactly,
  /// including its deliberate per-step unwind choices (e.g. step 6's target
  /// create/register/prime failure is documented as "local operation;
  /// failure = programming error" with no unwind — not an oversight).
  BroadcastSessionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'broadcastSessionNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$broadcastSessionNotifierHash();

  @$internal
  @override
  BroadcastSessionNotifier create() => BroadcastSessionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BroadcasterSessionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BroadcasterSessionState>(value),
    );
  }
}

String _$broadcastSessionNotifierHash() =>
    r'85649e014f01ba12dbe6207126b356dfc145f135';

/// The broadcaster's own session orchestration (fixed shape, Application
/// Design; behavior designed in `business-logic-model.md`).
///
/// Explicit calls into already-shipped services (Units 2–5) — no reactive
/// watcher triggers a side effect (the project Riverpod convention).
/// Failure handling implements `business-rules.md` Rule 2's table exactly,
/// including its deliberate per-step unwind choices (e.g. step 6's target
/// create/register/prime failure is documented as "local operation;
/// failure = programming error" with no unwind — not an oversight).

abstract class _$BroadcastSessionNotifier
    extends $Notifier<BroadcasterSessionState> {
  BroadcasterSessionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<BroadcasterSessionState, BroadcasterSessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BroadcasterSessionState, BroadcasterSessionState>,
              BroadcasterSessionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
