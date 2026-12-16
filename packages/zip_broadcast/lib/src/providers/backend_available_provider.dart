import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'backend_available_provider.g.dart';

/// Whether this build can reach a hosted backend (Unit 16, NET-01, NET-03).
///
/// The Zip Broadcast alpha ships without one: its backend address points at
/// `localhost` until Unit 12. While this is `false`, sign-in and broadcasting
/// stay visible but inert and show the one "Not available in this alpha"
/// notice, and no screen starts a network request.
///
/// Unit 12 removes this provider and the branches that read it in one change.
/// Tests that exercise sign-in or broadcasting override it with `true`.
@Riverpod(keepAlive: true)
bool backendAvailable(Ref ref) => false;
