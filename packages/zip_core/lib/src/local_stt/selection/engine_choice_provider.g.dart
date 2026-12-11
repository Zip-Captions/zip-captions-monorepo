// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engine_choice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The persisted engine setting (BR1.1).

@ProviderFor(EngineChoiceNotifier)
final engineChoiceNotifierProvider = EngineChoiceNotifierProvider._();

/// The persisted engine setting (BR1.1).
final class EngineChoiceNotifierProvider
    extends $NotifierProvider<EngineChoiceNotifier, EngineChoice> {
  /// The persisted engine setting (BR1.1).
  EngineChoiceNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'engineChoiceNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$engineChoiceNotifierHash();

  @$internal
  @override
  EngineChoiceNotifier create() => EngineChoiceNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EngineChoice value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EngineChoice>(value),
    );
  }
}

String _$engineChoiceNotifierHash() =>
    r'ce7974a7da33c7e11f4d7a69eb0481d3f91cdfb3';

/// The persisted engine setting (BR1.1).

abstract class _$EngineChoiceNotifier extends $Notifier<EngineChoice> {
  EngineChoice build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EngineChoice, EngineChoice>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EngineChoice, EngineChoice>,
              EngineChoice,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
