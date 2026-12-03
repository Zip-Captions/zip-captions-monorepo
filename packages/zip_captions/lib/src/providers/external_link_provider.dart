import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

part 'external_link_provider.g.dart';

/// The public privacy policy, linked from Settings (NFR-U11-PRV-01).
const String privacyPolicyUrl = 'https://www.zipsolutions.org/privacy';

/// Opens an external URI and reports whether the platform accepted it.
typedef ExternalLinkOpener = Future<bool> Function(Uri uri);

/// Hands a URI to the platform's external application.
///
/// Kept behind a provider so the Settings screen's link is testable without a
/// platform channel. A refusal (no browser, a blocked scheme) reports `false`
/// rather than throwing; nothing about the URI is logged, so no user text can
/// reach a log through this path.
@Riverpod(keepAlive: true)
ExternalLinkOpener externalLinkOpener(Ref ref) => (uri) async {
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on PlatformException {
    return false;
  }
};
