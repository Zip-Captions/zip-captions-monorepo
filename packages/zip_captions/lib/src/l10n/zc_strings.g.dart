// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zc_strings.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the loaded [ZcStrings] for the app lifetime.
///
/// Kept alive so the asset is read once; widget tests override it with a
/// sentinel map (Design Q6).

@ProviderFor(zcStrings)
final zcStringsProvider = ZcStringsProvider._();

/// Provides the loaded [ZcStrings] for the app lifetime.
///
/// Kept alive so the asset is read once; widget tests override it with a
/// sentinel map (Design Q6).

final class ZcStringsProvider
    extends
        $FunctionalProvider<
          AsyncValue<ZcStrings>,
          ZcStrings,
          FutureOr<ZcStrings>
        >
    with $FutureModifier<ZcStrings>, $FutureProvider<ZcStrings> {
  /// Provides the loaded [ZcStrings] for the app lifetime.
  ///
  /// Kept alive so the asset is read once; widget tests override it with a
  /// sentinel map (Design Q6).
  ZcStringsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'zcStringsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$zcStringsHash();

  @$internal
  @override
  $FutureProviderElement<ZcStrings> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<ZcStrings> create(Ref ref) {
    return zcStrings(ref);
  }
}

String _$zcStringsHash() => r'bb27fbacf296901b44640a23fdfdbe38bcd6a715';
