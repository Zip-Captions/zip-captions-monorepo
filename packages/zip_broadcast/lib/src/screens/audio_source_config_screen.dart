import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zip_broadcast/src/l10n/zip_broadcast_localizations.dart';
import 'package:zip_broadcast/src/models/audio_input_config.dart';
import 'package:zip_broadcast/src/models/audio_input_visual_style.dart';
import 'package:zip_broadcast/src/providers/audio_input_config_notifier.dart';
import 'package:zip_broadcast/src/providers/broadcast_engine_source_provider.dart';
import 'package:zip_core/zip_core.dart'
    hide AudioInputConfig, AudioInputVisualStyle;

/// Screen for managing per-source [AudioInputConfig] entries (G1–G5).
///
/// Each card shows: colour dot, position, speaker label, remove button,
/// device dropdown, label text field, colour swatches. Device exclusivity
/// is enforced by removing already-assigned devices from other cards' lists.
class AudioSourceConfigScreen extends ConsumerWidget {
  /// Creates an [AudioSourceConfigScreen].
  const AudioSourceConfigScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configs = ref.watch(audioInputConfigNotifierProvider);
    final notifier = ref.read(audioInputConfigNotifierProvider.notifier);

    final l10n = ZipBroadcastLocalizations.of(context)!;

    void addInput() => unawaited(
      notifier.addConfig(
        AudioInputConfig(
          deviceId: 'device_${DateTime.now().millisecondsSinceEpoch}',
          name: l10n.audioSourceNewInputName,
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitleAudioInputs),
        leading: BackButton(
          onPressed: () {
            final router = GoRouter.of(context);
            if (router.canPop()) {
              router.pop();
            } else {
              context.go('/');
            }
          },
        ),
      ),
      // The one-input limit stays in view, however long the list is.
      persistentFooterButtons:
          configs.length > ref.watch(broadcastInputLimitProvider)
          ? [Text(l10n.audioSourceOneInputOnly)]
          : null,
      body: SafeArea(
        bottom: false,
        child: configs.isEmpty
            ? Column(
                children: [
                  Expanded(
                    child: Center(child: Text(l10n.audioSourceNoInputs)),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.add),
                      label: Text(l10n.audioSourceAddInput),
                      onPressed: addInput,
                    ),
                  ),
                ],
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: configs.length + 1, // +1 for Add button.
                itemBuilder: (context, index) {
                  if (index == configs.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.add),
                        label: Text(l10n.audioSourceAddInput),
                        onPressed: addInput,
                      ),
                    );
                  }
                  final config = configs[index];
                  return _InputCard(
                    key: ValueKey(config.deviceId),
                    config: config,
                    position: index + 1,
                    notifier: notifier,
                  );
                },
              ),
      ),
    );
  }
}

/// The microphones of this computer. Empty where they cannot be listed, which
/// leaves the system default.
final FutureProvider<List<CaptureDevice>> _captureDevicesProvider =
    FutureProvider.autoDispose<List<CaptureDevice>>((ref) async {
      try {
        return await ref.watch(pcmCaptureServiceProvider).devices();
      } on Object {
        return const [];
      }
    });

/// Chooses the microphone of one input. A microphone another input uses is not
/// offered.
class _DeviceDropdown extends ConsumerWidget {
  const _DeviceDropdown({required this.config, required this.notifier});

  /// Dropdown value of the system default, which no device id can equal.
  static const _systemDefault = '';

  final AudioInputConfig config;
  final AudioInputConfigNotifier notifier;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ZipBroadcastLocalizations.of(context)!;
    final devices = ref.watch(_captureDevicesProvider).value ?? const [];
    final taken = {
      for (final other in ref.watch(audioInputConfigNotifierProvider))
        if (other.deviceId != config.deviceId) other.captureDeviceId,
    };
    final selected = config.captureDeviceId ?? _systemDefault;
    final offered = [
      for (final device in devices)
        if (!taken.contains(device.id)) device,
    ];

    return DropdownButtonFormField<String>(
      key: ValueKey('audio-input-device-${config.deviceId}-$selected'),
      initialValue: selected,
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.audioSourceDevice),
      items: [
        DropdownMenuItem(
          value: _systemDefault,
          child: Text(l10n.audioSourceSystemDefault),
        ),
        for (final device in offered)
          DropdownMenuItem(value: device.id, child: Text(device.name)),
        if (selected != _systemDefault &&
            !offered.any((device) => device.id == selected))
          DropdownMenuItem(
            value: selected,
            child: Text(l10n.audioSourceDeviceUnavailable),
          ),
      ],
      onChanged: (value) {
        if (value == null || value == selected) return;
        final name = value == _systemDefault
            ? l10n.audioSourceSystemDefault
            : offered.firstWhere((device) => device.id == value).name;
        unawaited(
          notifier.setDevice(
            config.deviceId,
            config.copyWith(
              captureDeviceId: value == _systemDefault ? null : value,
              name: name,
            ),
          ),
        );
      },
    );
  }
}

class _InputCard extends ConsumerStatefulWidget {
  const _InputCard({
    required this.config,
    required this.position,
    required this.notifier,
    super.key,
  });

  final AudioInputConfig config;
  final int position;
  final AudioInputConfigNotifier notifier;

  @override
  ConsumerState<_InputCard> createState() => _InputCardState();
}

class _InputCardState extends ConsumerState<_InputCard> {
  late final TextEditingController _labelCtrl;

  @override
  void initState() {
    super.initState();
    _labelCtrl = TextEditingController(text: widget.config.label);
  }

  @override
  void dispose() {
    _labelCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ZipBroadcastLocalizations.of(context)!;
    final config = widget.config;
    final style = AudioInputVisualStyle.forIndex(config.colorIndex);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card header.
            Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: style.accent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.audioSourceInputPosition(widget.position),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  tooltip: l10n.audioSourceRemoveTooltip,
                  onPressed: () => unawaited(
                    widget.notifier.removeConfig(config.deviceId),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _labelCtrl,
              decoration: InputDecoration(
                labelText: l10n.audioSourceLabel,
                hintText: l10n.audioSourceLabelHint,
              ),
              onChanged: (v) => unawaited(
                widget.notifier.setLabel(config.deviceId, v),
              ),
            ),
            const SizedBox(height: 12),
            _DeviceDropdown(config: config, notifier: widget.notifier),
            if (sharesMicrophone(
              config,
              ref.watch(audioInputConfigNotifierProvider),
            ))
              Text(
                l10n.audioInputSharedMicrophone,
                key: Key('audio-input-shared-${config.deviceId}'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            const SizedBox(height: 12),
            // Colour swatches (G5).
            Text(
              l10n.audioSourceColour,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: 4),
            Row(
              children: List.generate(AudioInputVisualStyle.count, (i) {
                final s = AudioInputVisualStyle.forIndex(i);
                final selected = config.colorIndex == i;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Semantics(
                    label: l10n.audioSourceColourOption(i + 1),
                    selected: selected,
                    button: true,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => unawaited(
                        widget.notifier.setColor(config.deviceId, i),
                      ),
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: s.accent,
                          shape: BoxShape.circle,
                          border: selected
                              ? Border.all(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                  width: 2,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
