// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speech_engine_view.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The settings view for [localeId]. It is read again when a download moves to
/// another phase; after another change the view invalidates it.

@ProviderFor(speechEngineView)
final speechEngineViewProvider = SpeechEngineViewFamily._();

/// The settings view for [localeId]. It is read again when a download moves to
/// another phase; after another change the view invalidates it.

final class SpeechEngineViewProvider
    extends
        $FunctionalProvider<
          AsyncValue<SpeechEngineView>,
          SpeechEngineView,
          FutureOr<SpeechEngineView>
        >
    with $FutureModifier<SpeechEngineView>, $FutureProvider<SpeechEngineView> {
  /// The settings view for [localeId]. It is read again when a download moves to
  /// another phase; after another change the view invalidates it.
  SpeechEngineViewProvider._({
    required SpeechEngineViewFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'speechEngineViewProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$speechEngineViewHash();

  @override
  String toString() {
    return r'speechEngineViewProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<SpeechEngineView> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SpeechEngineView> create(Ref ref) {
    final argument = this.argument as String;
    return speechEngineView(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SpeechEngineViewProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$speechEngineViewHash() => r'9f526d845837275425a5f6db4f94c541dde215e5';

/// The settings view for [localeId]. It is read again when a download moves to
/// another phase; after another change the view invalidates it.

final class SpeechEngineViewFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<SpeechEngineView>, String> {
  SpeechEngineViewFamily._()
    : super(
        retry: null,
        name: r'speechEngineViewProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The settings view for [localeId]. It is read again when a download moves to
  /// another phase; after another change the view invalidates it.

  SpeechEngineViewProvider call(String localeId) =>
      SpeechEngineViewProvider._(argument: localeId, from: this);

  @override
  String toString() => r'speechEngineViewProvider';
}
