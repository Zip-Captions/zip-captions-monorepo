// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_engine_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The picker of this build, or `null` where the registered engine is used as
/// it is (tests, the web and development fakes). Apps override it.

@ProviderFor(sessionEnginePicker)
final sessionEnginePickerProvider = SessionEnginePickerProvider._();

/// The picker of this build, or `null` where the registered engine is used as
/// it is (tests, the web and development fakes). Apps override it.

final class SessionEnginePickerProvider
    extends
        $FunctionalProvider<
          SessionEnginePicker?,
          SessionEnginePicker?,
          SessionEnginePicker?
        >
    with $Provider<SessionEnginePicker?> {
  /// The picker of this build, or `null` where the registered engine is used as
  /// it is (tests, the web and development fakes). Apps override it.
  SessionEnginePickerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionEnginePickerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionEnginePickerHash();

  @$internal
  @override
  $ProviderElement<SessionEnginePicker?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionEnginePicker? create(Ref ref) {
    return sessionEnginePicker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionEnginePicker? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionEnginePicker?>(value),
    );
  }
}

String _$sessionEnginePickerHash() =>
    r'62586f9b4d35ab467159ce77bceca0d5415425f8';

/// Holds the [SessionEngineStatus].

@ProviderFor(SessionEngineStatusNotifier)
final sessionEngineStatusNotifierProvider =
    SessionEngineStatusNotifierProvider._();

/// Holds the [SessionEngineStatus].
final class SessionEngineStatusNotifierProvider
    extends
        $NotifierProvider<SessionEngineStatusNotifier, SessionEngineStatus> {
  /// Holds the [SessionEngineStatus].
  SessionEngineStatusNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionEngineStatusNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionEngineStatusNotifierHash();

  @$internal
  @override
  SessionEngineStatusNotifier create() => SessionEngineStatusNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionEngineStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionEngineStatus>(value),
    );
  }
}

String _$sessionEngineStatusNotifierHash() =>
    r'b5494646b37c2d5d44942a3f773fe9c910d8b62f';

/// Holds the [SessionEngineStatus].

abstract class _$SessionEngineStatusNotifier
    extends $Notifier<SessionEngineStatus> {
  SessionEngineStatus build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SessionEngineStatus, SessionEngineStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SessionEngineStatus, SessionEngineStatus>,
              SessionEngineStatus,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
