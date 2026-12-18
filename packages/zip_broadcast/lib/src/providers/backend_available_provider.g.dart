// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backend_available_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether this build can reach a hosted backend (Unit 16, NET-01, NET-03).
///
/// The Zip Broadcast alpha ships without one: its backend address points at
/// `localhost` until Unit 12. While this is `false`, sign-in and broadcasting
/// stay visible but inert and show the one "Not available in this alpha"
/// notice, and no screen starts a network request.
///
/// Unit 12 removes this provider and the branches that read it in one change.
/// Tests that exercise sign-in or broadcasting override it with `true`.

@ProviderFor(backendAvailable)
final backendAvailableProvider = BackendAvailableProvider._();

/// Whether this build can reach a hosted backend (Unit 16, NET-01, NET-03).
///
/// The Zip Broadcast alpha ships without one: its backend address points at
/// `localhost` until Unit 12. While this is `false`, sign-in and broadcasting
/// stay visible but inert and show the one "Not available in this alpha"
/// notice, and no screen starts a network request.
///
/// Unit 12 removes this provider and the branches that read it in one change.
/// Tests that exercise sign-in or broadcasting override it with `true`.

final class BackendAvailableProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether this build can reach a hosted backend (Unit 16, NET-01, NET-03).
  ///
  /// The Zip Broadcast alpha ships without one: its backend address points at
  /// `localhost` until Unit 12. While this is `false`, sign-in and broadcasting
  /// stay visible but inert and show the one "Not available in this alpha"
  /// notice, and no screen starts a network request.
  ///
  /// Unit 12 removes this provider and the branches that read it in one change.
  /// Tests that exercise sign-in or broadcasting override it with `true`.
  BackendAvailableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backendAvailableProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backendAvailableHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return backendAvailable(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$backendAvailableHash() => r'dfeb594ce1b672cf8df3b6101cd4c86e7911708a';
