// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sherpa_model_catalog_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// User-facing model catalog + download lifecycle notifier.
///
/// Wraps [SherpaModelManager] and adds reactive download-state tracking,
/// confirmation gating (USA-U2.1), and engine registration on first
/// download (BR-U2-36).

@ProviderFor(SherpaModelCatalogNotifier)
final sherpaModelCatalogNotifierProvider =
    SherpaModelCatalogNotifierProvider._();

/// User-facing model catalog + download lifecycle notifier.
///
/// Wraps [SherpaModelManager] and adds reactive download-state tracking,
/// confirmation gating (USA-U2.1), and engine registration on first
/// download (BR-U2-36).
final class SherpaModelCatalogNotifierProvider
    extends
        $NotifierProvider<SherpaModelCatalogNotifier, SherpaModelCatalogState> {
  /// User-facing model catalog + download lifecycle notifier.
  ///
  /// Wraps [SherpaModelManager] and adds reactive download-state tracking,
  /// confirmation gating (USA-U2.1), and engine registration on first
  /// download (BR-U2-36).
  SherpaModelCatalogNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sherpaModelCatalogNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sherpaModelCatalogNotifierHash();

  @$internal
  @override
  SherpaModelCatalogNotifier create() => SherpaModelCatalogNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SherpaModelCatalogState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SherpaModelCatalogState>(value),
    );
  }
}

String _$sherpaModelCatalogNotifierHash() =>
    r'389b4c13bb18802ab820ec6da55365738064db1f';

/// User-facing model catalog + download lifecycle notifier.
///
/// Wraps [SherpaModelManager] and adds reactive download-state tracking,
/// confirmation gating (USA-U2.1), and engine registration on first
/// download (BR-U2-36).

abstract class _$SherpaModelCatalogNotifier
    extends $Notifier<SherpaModelCatalogState> {
  SherpaModelCatalogState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<SherpaModelCatalogState, SherpaModelCatalogState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SherpaModelCatalogState, SherpaModelCatalogState>,
              SherpaModelCatalogState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
