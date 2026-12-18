import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zip_broadcast/src/auth/auth_provider_config.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';
import 'package:zip_broadcast/src/providers/backend_available_provider.dart';
import 'package:zip_broadcast/src/shell/zb_app_shell.dart';
import 'package:zip_broadcast/src/widgets/alpha_not_available_notice.dart';
import 'package:zip_core/zip_core.dart';

/// The Zip Broadcast sign-in view (S-15), matching Proto-10
/// (`zip-broadcast-sign-in.html`). Renders one card per [AuthState] variant;
/// the provider button list is driven entirely by
/// [zipBroadcastAuthProviderConfig] — nothing here is hardcoded to a
/// specific provider.
class AccountSection extends ConsumerWidget {
  /// Creates an [AccountSection].
  const AccountSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authNotifierProvider);
    final l10n = ZipBroadcastLocalizations.of(context)!;
    // Unit 16: no backend in the alpha, so sign-in is shown but inert.
    final available = ref.watch(backendAvailableProvider);

    return switch (state) {
      SignedOutState() => _SignInCard(l10n: l10n, available: available),
      SigningInState(:final providerId) => _SignInCard(
        l10n: l10n,
        available: available,
        signingInProviderId: providerId,
      ),
      // A session left in the keychain counts as signed out while there is no
      // backend: its sign-out control would call one (NET-01).
      SignedInState() when !available => _SignInCard(
        l10n: l10n,
        available: available,
      ),
      SignedInState(:final userId) => _SignedInCard(l10n: l10n, userId: userId),
      AuthFailedState(:final providerId) => _AuthFailureCard(
        l10n: l10n,
        available: available,
        providerId: providerId,
      ),
    };
  }
}

class _SignInCard extends ConsumerWidget {
  const _SignInCard({
    required this.l10n,
    required this.available,
    this.signingInProviderId,
  });

  final ZipBroadcastLocalizations l10n;
  final bool available;
  final String? signingInProviderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      key: const Key('sign-in-signed-out-card'),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.podcasts, size: 40),
            const SizedBox(height: 12),
            Text(
              l10n.signInTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.signInCopy,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            for (final option in zipBroadcastAuthProviderConfig.providers)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: _ProviderButton(
                  option: option,
                  isBusy: signingInProviderId == option.id,
                  isDisabled: signingInProviderId != null || !available,
                  l10n: l10n,
                ),
              ),
            if (!available) AlphaNotAvailableNotice(l10n: l10n),
          ],
        ),
      ),
    );
  }
}

class _ProviderButton extends ConsumerWidget {
  const _ProviderButton({
    required this.option,
    required this.isBusy,
    required this.isDisabled,
    required this.l10n,
  });

  final AuthProviderOption option;
  final bool isBusy;
  final bool isDisabled;
  final ZipBroadcastLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        key: Key('sign-in-provider-${option.id}-button'),
        onPressed: isDisabled
            ? null
            : () => ref.read(authNotifierProvider.notifier).signIn(option.id),
        child: isBusy
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(l10n.signInContinueWith(option.displayLabel)),
      ),
    );
  }
}

class _SignedInCard extends ConsumerWidget {
  const _SignedInCard({required this.l10n, required this.userId});

  final ZipBroadcastLocalizations l10n;
  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      key: const Key('sign-in-signed-in-card'),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.signInAccountTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(userId),
            ),
            Text(
              l10n.signInAccountStatus,
              key: const Key('sign-in-signed-in-status'),
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: Colors.green),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.signInAccountCopy,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                key: const Key('sign-in-sign-out-button'),
                onPressed: () => ZbSignOutScope.of(context),
                child: Text(l10n.signInSignOut),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthFailureCard extends ConsumerWidget {
  const _AuthFailureCard({
    required this.l10n,
    required this.available,
    required this.providerId,
  });

  final ZipBroadcastLocalizations l10n;
  final bool available;
  final String providerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      key: const Key('sign-in-auth-failure-card'),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.podcasts, size: 40),
            const SizedBox(height: 12),
            Text(
              l10n.signInTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.signInCopy,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Container(
              key: const Key('sign-in-auth-failure-alert'),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.warning_amber,
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.signInFailureAlert,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                key: const Key('sign-in-retry-button'),
                onPressed: available
                    ? () => ref
                          .read(authNotifierProvider.notifier)
                          .signIn(providerId)
                    : null,
                child: Text(l10n.signInRetry),
              ),
            ),
            if (!available) AlphaNotAvailableNotice(l10n: l10n),
          ],
        ),
      ),
    );
  }
}
