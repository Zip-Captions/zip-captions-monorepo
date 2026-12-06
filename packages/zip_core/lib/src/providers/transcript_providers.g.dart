// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transcript_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides a file-backed [TranscriptRepository] for the session lifetime.
///
/// Opens `transcripts.db` in the application documents directory.
/// Corruption is handled by [TranscriptDatabase.open]; the repository
/// emits a `RepositoryEvent.corruption` event when recovery occurs.

@ProviderFor(transcriptRepository)
final transcriptRepositoryProvider = TranscriptRepositoryProvider._();

/// Provides a file-backed [TranscriptRepository] for the session lifetime.
///
/// Opens `transcripts.db` in the application documents directory.
/// Corruption is handled by [TranscriptDatabase.open]; the repository
/// emits a `RepositoryEvent.corruption` event when recovery occurs.

final class TranscriptRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<TranscriptRepository>,
          TranscriptRepository,
          FutureOr<TranscriptRepository>
        >
    with
        $FutureModifier<TranscriptRepository>,
        $FutureProvider<TranscriptRepository> {
  /// Provides a file-backed [TranscriptRepository] for the session lifetime.
  ///
  /// Opens `transcripts.db` in the application documents directory.
  /// Corruption is handled by [TranscriptDatabase.open]; the repository
  /// emits a `RepositoryEvent.corruption` event when recovery occurs.
  TranscriptRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transcriptRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transcriptRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<TranscriptRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TranscriptRepository> create(Ref ref) {
    return transcriptRepository(ref);
  }
}

String _$transcriptRepositoryHash() =>
    r'19c2053913c1d645c9bfa19c4bf2451ce6538e6c';

/// Manages [TranscriptSettings] persistence via `SharedPreferences`.

@ProviderFor(TranscriptSettingsNotifier)
final transcriptSettingsNotifierProvider =
    TranscriptSettingsNotifierProvider._();

/// Manages [TranscriptSettings] persistence via `SharedPreferences`.
final class TranscriptSettingsNotifierProvider
    extends $NotifierProvider<TranscriptSettingsNotifier, TranscriptSettings> {
  /// Manages [TranscriptSettings] persistence via `SharedPreferences`.
  TranscriptSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transcriptSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transcriptSettingsNotifierHash();

  @$internal
  @override
  TranscriptSettingsNotifier create() => TranscriptSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TranscriptSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TranscriptSettings>(value),
    );
  }
}

String _$transcriptSettingsNotifierHash() =>
    r'd900138569b30a1822856961657bb9f30e3bccd8';

/// Manages [TranscriptSettings] persistence via `SharedPreferences`.

abstract class _$TranscriptSettingsNotifier
    extends $Notifier<TranscriptSettings> {
  TranscriptSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TranscriptSettings, TranscriptSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TranscriptSettings, TranscriptSettings>,
              TranscriptSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Returns all sessions ordered by date descending, or BM25-ranked search
/// results when [query] is non-empty.

@ProviderFor(transcriptSessionList)
final transcriptSessionListProvider = TranscriptSessionListFamily._();

/// Returns all sessions ordered by date descending, or BM25-ranked search
/// results when [query] is non-empty.

final class TranscriptSessionListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TranscriptSession>>,
          List<TranscriptSession>,
          FutureOr<List<TranscriptSession>>
        >
    with
        $FutureModifier<List<TranscriptSession>>,
        $FutureProvider<List<TranscriptSession>> {
  /// Returns all sessions ordered by date descending, or BM25-ranked search
  /// results when [query] is non-empty.
  TranscriptSessionListProvider._({
    required TranscriptSessionListFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'transcriptSessionListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$transcriptSessionListHash();

  @override
  String toString() {
    return r'transcriptSessionListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<TranscriptSession>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<TranscriptSession>> create(Ref ref) {
    final argument = this.argument as String;
    return transcriptSessionList(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TranscriptSessionListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$transcriptSessionListHash() =>
    r'ac5f2f61db5b00dbacab248a653275b8317f4167';

/// Returns all sessions ordered by date descending, or BM25-ranked search
/// results when [query] is non-empty.

final class TranscriptSessionListFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<TranscriptSession>>, String> {
  TranscriptSessionListFamily._()
    : super(
        retry: null,
        name: r'transcriptSessionListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Returns all sessions ordered by date descending, or BM25-ranked search
  /// results when [query] is non-empty.

  TranscriptSessionListProvider call(String query) =>
      TranscriptSessionListProvider._(argument: query, from: this);

  @override
  String toString() => r'transcriptSessionListProvider';
}

/// Returns the session with [sessionId], or `null` if it does not exist.

@ProviderFor(transcriptSession)
final transcriptSessionProvider = TranscriptSessionFamily._();

/// Returns the session with [sessionId], or `null` if it does not exist.

final class TranscriptSessionProvider
    extends
        $FunctionalProvider<
          AsyncValue<TranscriptSession?>,
          TranscriptSession?,
          FutureOr<TranscriptSession?>
        >
    with
        $FutureModifier<TranscriptSession?>,
        $FutureProvider<TranscriptSession?> {
  /// Returns the session with [sessionId], or `null` if it does not exist.
  TranscriptSessionProvider._({
    required TranscriptSessionFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'transcriptSessionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$transcriptSessionHash();

  @override
  String toString() {
    return r'transcriptSessionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<TranscriptSession?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TranscriptSession?> create(Ref ref) {
    final argument = this.argument as String;
    return transcriptSession(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TranscriptSessionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$transcriptSessionHash() => r'f216cc4e77670fe6744f47d5adf53d87afb28461';

/// Returns the session with [sessionId], or `null` if it does not exist.

final class TranscriptSessionFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<TranscriptSession?>, String> {
  TranscriptSessionFamily._()
    : super(
        retry: null,
        name: r'transcriptSessionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Returns the session with [sessionId], or `null` if it does not exist.

  TranscriptSessionProvider call(String sessionId) =>
      TranscriptSessionProvider._(argument: sessionId, from: this);

  @override
  String toString() => r'transcriptSessionProvider';
}

/// Returns all segments for [sessionId] ordered by start time ascending.

@ProviderFor(transcriptSegments)
final transcriptSegmentsProvider = TranscriptSegmentsFamily._();

/// Returns all segments for [sessionId] ordered by start time ascending.

final class TranscriptSegmentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TranscriptSegment>>,
          List<TranscriptSegment>,
          FutureOr<List<TranscriptSegment>>
        >
    with
        $FutureModifier<List<TranscriptSegment>>,
        $FutureProvider<List<TranscriptSegment>> {
  /// Returns all segments for [sessionId] ordered by start time ascending.
  TranscriptSegmentsProvider._({
    required TranscriptSegmentsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'transcriptSegmentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$transcriptSegmentsHash();

  @override
  String toString() {
    return r'transcriptSegmentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<TranscriptSegment>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<TranscriptSegment>> create(Ref ref) {
    final argument = this.argument as String;
    return transcriptSegments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TranscriptSegmentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$transcriptSegmentsHash() =>
    r'0f63805b805e07db2c4a65860198ac2215246c0b';

/// Returns all segments for [sessionId] ordered by start time ascending.

final class TranscriptSegmentsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<TranscriptSegment>>, String> {
  TranscriptSegmentsFamily._()
    : super(
        retry: null,
        name: r'transcriptSegmentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Returns all segments for [sessionId] ordered by start time ascending.

  TranscriptSegmentsProvider call(String sessionId) =>
      TranscriptSegmentsProvider._(argument: sessionId, from: this);

  @override
  String toString() => r'transcriptSegmentsProvider';
}
