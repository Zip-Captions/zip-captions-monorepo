import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zip_captions/src/l10n/zc_model_strings.dart';
import 'package:zip_captions/src/l10n/zc_strings.dart';
import 'package:zip_captions/src/providers/external_link_provider.dart';
import 'package:zip_captions/src/providers/settings_notifier.dart';
import 'package:zip_captions/src/widgets/speech_model_offer.dart';
import 'package:zip_core/zip_core.dart';

/// Settings screen — grouped configuration for all user-facing preferences.
///
/// All changes are persisted immediately; there is no Save button.
class SettingsScreen extends ConsumerWidget {
  /// Creates a [SettingsScreen].
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displaySettings = ref.watch(displaySettingsProvider);
    final displayNotifier = ref.read(displaySettingsProvider.notifier);
    final transcriptSettings = ref.watch(transcriptSettingsNotifierProvider);
    final transcriptNotifier = ref.read(
      transcriptSettingsNotifierProvider.notifier,
    );
    final wakeLockSettings = ref.watch(wakeLockSettingsNotifierProvider);
    final wakeLockNotifier = ref.read(
      wakeLockSettingsNotifierProvider.notifier,
    );
    final isDeviceSecured = ref.watch(deviceSecuredProvider);
    final strings = ref.watch(zcStringsProvider).value;

    final isDesktop = MediaQuery.of(context).size.width > 768;

    return Scaffold(
      appBar: isDesktop ? AppBar(title: const Text('Settings')) : null,
      body: ListView(
        children: [
          const _SectionHeader('Display'),
          ListTile(
            title: const Text('Text size'),
            trailing: DropdownButton<CaptionTextSize>(
              value: displaySettings.captionTextSize,
              items: CaptionTextSize.values
                  .map(
                    (s) => DropdownMenuItem(
                      value: s,
                      child: Text(s.name.toUpperCase()),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) unawaited(displayNotifier.setCaptionTextSize(v));
              },
            ),
          ),
          ListTile(
            title: const Text('Caption font'),
            trailing: DropdownButton<CaptionFont>(
              value: displaySettings.captionFont,
              items: CaptionFont.values
                  .map(
                    (f) => DropdownMenuItem(
                      value: f,
                      child: Text(
                        f.fontFamily,
                        style: GoogleFonts.getFont(
                          f.fontFamily,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) unawaited(displayNotifier.setCaptionFont(v));
              },
            ),
          ),
          ListTile(
            title: const Text('Scroll direction'),
            trailing: SegmentedButton<ScrollDirection>(
              segments: const [
                ButtonSegment(
                  value: ScrollDirection.bottomToTop,
                  label: Text('↑ New'),
                ),
                ButtonSegment(
                  value: ScrollDirection.topToBottom,
                  label: Text('↓ New'),
                ),
              ],
              selected: {displaySettings.scrollDirection},
              onSelectionChanged: (v) =>
                  unawaited(displayNotifier.setScrollDirection(v.first)),
            ),
          ),
          ListTile(
            title: const Text('Theme'),
            trailing: DropdownButton<ThemeModeSetting>(
              value: displaySettings.themeModeSetting,
              items: const [
                DropdownMenuItem(
                  value: ThemeModeSetting.system,
                  child: Text('System'),
                ),
                DropdownMenuItem(
                  value: ThemeModeSetting.light,
                  child: Text('Light'),
                ),
                DropdownMenuItem(
                  value: ThemeModeSetting.dark,
                  child: Text('Dark'),
                ),
              ],
              onChanged: (v) {
                if (v != null) {
                  unawaited(displayNotifier.setThemeModeSetting(v));
                }
              },
            ),
          ),
          const _SectionHeader('Transcripts'),
          _TranscriptToggle(
            enabled: transcriptSettings.captureEnabled,
            deviceSecured: isDeviceSecured,
            onChanged: (v) =>
                unawaited(transcriptNotifier.setCaptureEnabled(value: v)),
          ),
          // Only where a start chooses a local model.
          if (strings != null &&
              ref.watch(sessionEnginePickerProvider) != null) ...[
            _SectionHeader(strings.engineSettingTitle),
            SpeechEngineSettings(
              localeId: ref.watch(resolvedLocaleIdProvider),
              copy: speechEngineCopy(strings),
              onDownload: (model) => offerSpeechModel(
                context,
                ref,
                model,
                // A running session keeps its hold on the screen.
                sessionActive: switch (ref.read(
                  recordingStateNotifierProvider,
                )) {
                  IdleState() || StoppedState() => false,
                  _ => true,
                },
              ),
            ),
          ],
          const _SectionHeader('Accessibility'),
          SwitchListTile(
            title: const Text('Keep screen on'),
            subtitle: const Text(
              'Prevents screen from dimming while captioning',
            ),
            value: wakeLockSettings.enabled,
            onChanged: (v) => unawaited(
              wakeLockNotifier.update(wakeLockSettings.copyWith(enabled: v)),
            ),
          ),
          if (strings != null) SilenceSetting(copy: speechEngineCopy(strings)),
          _SectionHeader(strings?.settingsAboutSection ?? 'About'),
          ListTile(
            key: const Key('settings-licences-tile'),
            leading: const Icon(Icons.description_outlined),
            title: Text(strings?.settingsLicences ?? 'Licences'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showLicensePage(context: context),
          ),
          ListTile(
            key: const Key('settings-privacy-policy-tile'),
            leading: const Icon(Icons.privacy_tip_outlined),
            title: Text(strings?.settingsPrivacyPolicy ?? 'Privacy policy'),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => unawaited(_openPrivacyPolicy(context, ref, strings)),
          ),
        ],
      ),
    );
  }
}

/// Opens the privacy policy in the external browser (NFR-U11-PRV-01).
///
/// A refusal shows a short notice that repeats the URL, so the policy stays
/// reachable when no browser can be opened. The URL itself is public copy,
/// never user text.
Future<void> _openPrivacyPolicy(
  BuildContext context,
  WidgetRef ref,
  ZcStrings? strings,
) async {
  // Read before the await: a `WidgetRef` may not be used once the widget has
  // been disposed (Riverpod 3 throws `UnmountedRefException`). The closure
  // itself outlives the widget.
  final openLink = ref.read(externalLinkOpenerProvider);
  final opened = await openLink(Uri.parse(privacyPolicyUrl));
  if (opened || !context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        strings?.settingsPrivacyPolicyOpenFailed ??
            "Couldn't open the privacy policy.",
      ),
    ),
  );
}

class _TranscriptToggle extends StatelessWidget {
  const _TranscriptToggle({
    required this.enabled,
    required this.deviceSecured,
    required this.onChanged,
  });

  final bool enabled;
  final AsyncValue<bool> deviceSecured;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final secured = deviceSecured.value ?? false;
    return SwitchListTile(
      title: const Text('Save transcripts'),
      subtitle: secured
          ? null
          : const Text(
              'Requires a screen lock (PIN, pattern, or biometrics) '
              'to protect stored data.',
            ),
      // The stored choice, which can always be turned off.
      value: enabled,
      onChanged: secured || enabled ? onChanged : null,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
