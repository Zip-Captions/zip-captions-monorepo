// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transcript_search_query_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the current search query typed into HistoryScreen's search bar.
///
/// Empty string means no active search (shows all sessions).
/// Updated with a 300ms debounce in HistoryScreen to avoid per-keystroke
/// FTS5 queries (NFR-DQ1=B).

@ProviderFor(TranscriptSearchQuery)
final transcriptSearchQueryProvider = TranscriptSearchQueryProvider._();

/// Holds the current search query typed into HistoryScreen's search bar.
///
/// Empty string means no active search (shows all sessions).
/// Updated with a 300ms debounce in HistoryScreen to avoid per-keystroke
/// FTS5 queries (NFR-DQ1=B).
final class TranscriptSearchQueryProvider
    extends $NotifierProvider<TranscriptSearchQuery, String> {
  /// Holds the current search query typed into HistoryScreen's search bar.
  ///
  /// Empty string means no active search (shows all sessions).
  /// Updated with a 300ms debounce in HistoryScreen to avoid per-keystroke
  /// FTS5 queries (NFR-DQ1=B).
  TranscriptSearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transcriptSearchQueryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transcriptSearchQueryHash();

  @$internal
  @override
  TranscriptSearchQuery create() => TranscriptSearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$transcriptSearchQueryHash() =>
    r'0004c9f3efb096fc6e0da8f704d51269a6f515f4';

/// Holds the current search query typed into HistoryScreen's search bar.
///
/// Empty string means no active search (shows all sessions).
/// Updated with a 300ms debounce in HistoryScreen to avoid per-keystroke
/// FTS5 queries (NFR-DQ1=B).

abstract class _$TranscriptSearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
