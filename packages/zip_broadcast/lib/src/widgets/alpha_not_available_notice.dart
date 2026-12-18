import 'package:flutter/material.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';

/// The one "Not available in this alpha" notice (Unit 16, NET-03).
///
/// Shown wherever sign-in or broadcasting is offered while the build has no
/// backend. Same text everywhere, no error detail, no server address. Unit 12
/// removes it together with `backendAvailableProvider`.
class AlphaNotAvailableNotice extends StatelessWidget {
  /// Creates the notice.
  const AlphaNotAvailableNotice({required this.l10n, super.key});

  /// The localisations to read the text from.
  final ZipBroadcastLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Text(
        l10n.alphaNotAvailable,
        key: const Key('alpha-not-available-notice'),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
