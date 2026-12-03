
/// Disables Riverpod 3's automatic retry for every provider in a scope
/// (B-R1, Unit 11).
///
/// Riverpod 3 retries a failing provider by default. Riverpod 2 did not, and
/// the apps run their own explicit error and retry flows (microphone
/// permission, engine start, language packs), so a second, invisible retry
/// would repeat work the user is already being asked about. Passing this to
/// the `retry` parameter of a root `ProviderScope` or `ProviderContainer`
/// restores the Riverpod 2 behaviour: a provider that fails stays failed
/// until something else rebuilds it.
///
/// A nested `ProviderScope` inherits its parent's `retry`
/// (`ProviderContainer(retry: retry ?? parent?.retry)`), so it only needs the
/// root.
Duration? noProviderRetry(int retryCount, Object error) => null;
