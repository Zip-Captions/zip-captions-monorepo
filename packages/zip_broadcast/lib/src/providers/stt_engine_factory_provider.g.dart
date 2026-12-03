// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stt_engine_factory_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Factory that creates an [SttEngine] for a given [sourceId] (device ID).
///
/// Must be overridden at app startup (e.g. in `main.dart`) with a concrete
/// implementation, typically [PlatformSttEngine]. Tests override with
/// `MockSttEngine` instances.
///
/// The returned engine is NOT managed by Riverpod's lifecycle.
/// `BroadcastRecordingNotifier` owns and disposes engines directly.

@ProviderFor(sttEngineFactory)
final sttEngineFactoryProvider = SttEngineFactoryFamily._();

/// Factory that creates an [SttEngine] for a given [sourceId] (device ID).
///
/// Must be overridden at app startup (e.g. in `main.dart`) with a concrete
/// implementation, typically [PlatformSttEngine]. Tests override with
/// `MockSttEngine` instances.
///
/// The returned engine is NOT managed by Riverpod's lifecycle.
/// `BroadcastRecordingNotifier` owns and disposes engines directly.

final class SttEngineFactoryProvider
    extends $FunctionalProvider<SttEngine, SttEngine, SttEngine>
    with $Provider<SttEngine> {
  /// Factory that creates an [SttEngine] for a given [sourceId] (device ID).
  ///
  /// Must be overridden at app startup (e.g. in `main.dart`) with a concrete
  /// implementation, typically [PlatformSttEngine]. Tests override with
  /// `MockSttEngine` instances.
  ///
  /// The returned engine is NOT managed by Riverpod's lifecycle.
  /// `BroadcastRecordingNotifier` owns and disposes engines directly.
  SttEngineFactoryProvider._({
    required SttEngineFactoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'sttEngineFactoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sttEngineFactoryHash();

  @override
  String toString() {
    return r'sttEngineFactoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<SttEngine> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SttEngine create(Ref ref) {
    final argument = this.argument as String;
    return sttEngineFactory(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SttEngine value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SttEngine>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SttEngineFactoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sttEngineFactoryHash() => r'1d45dbf64625d03eff3dbaee569a2d2792c17898';

/// Factory that creates an [SttEngine] for a given [sourceId] (device ID).
///
/// Must be overridden at app startup (e.g. in `main.dart`) with a concrete
/// implementation, typically [PlatformSttEngine]. Tests override with
/// `MockSttEngine` instances.
///
/// The returned engine is NOT managed by Riverpod's lifecycle.
/// `BroadcastRecordingNotifier` owns and disposes engines directly.

final class SttEngineFactoryFamily extends $Family
    with $FunctionalFamilyOverride<SttEngine, String> {
  SttEngineFactoryFamily._()
    : super(
        retry: null,
        name: r'sttEngineFactoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Factory that creates an [SttEngine] for a given [sourceId] (device ID).
  ///
  /// Must be overridden at app startup (e.g. in `main.dart`) with a concrete
  /// implementation, typically [PlatformSttEngine]. Tests override with
  /// `MockSttEngine` instances.
  ///
  /// The returned engine is NOT managed by Riverpod's lifecycle.
  /// `BroadcastRecordingNotifier` owns and disposes engines directly.

  SttEngineFactoryProvider call(String sourceId) =>
      SttEngineFactoryProvider._(argument: sourceId, from: this);

  @override
  String toString() => r'sttEngineFactoryProvider';
}
