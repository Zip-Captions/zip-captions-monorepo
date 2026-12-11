// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_check.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The Check model action. A damaged model is marked, so that the next start
/// sees it without hashing again.

@ProviderFor(modelChecker)
final modelCheckerProvider = ModelCheckerProvider._();

/// The Check model action. A damaged model is marked, so that the next start
/// sees it without hashing again.

final class ModelCheckerProvider
    extends $FunctionalProvider<ModelChecker, ModelChecker, ModelChecker>
    with $Provider<ModelChecker> {
  /// The Check model action. A damaged model is marked, so that the next start
  /// sees it without hashing again.
  ModelCheckerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'modelCheckerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$modelCheckerHash();

  @$internal
  @override
  $ProviderElement<ModelChecker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ModelChecker create(Ref ref) {
    return modelChecker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ModelChecker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ModelChecker>(value),
    );
  }
}

String _$modelCheckerHash() => r'5e5e6b23c76ed062b236692e470a3dec44c05927';
