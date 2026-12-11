import 'package:flutter/material.dart';
import 'package:zip_captions/src/l10n/zc_model_strings.dart';
import 'package:zip_captions/src/l10n/zc_strings.dart';
import 'package:zip_captions/src/widgets/speech_model_offer.dart';
import 'package:zip_core/zip_core.dart';

/// Whether [selection] left the start without an engine, so that
/// [StartOutcomeMessage] explains it.
bool startNeedsAction(SelectionResult? selection) =>
    switch (selection?.outcome) {
      SelectionOutcome.blocked ||
      SelectionOutcome.needsDownload ||
      SelectionOutcome.noEngine => true,
      SelectionOutcome.useLocal ||
      SelectionOutcome.useDeviceFallback ||
      SelectionOutcome.useDeviceChosen ||
      null => false,
    };

/// Why no engine could start, and the ways forward (BR1.5, BR1.9).
class StartOutcomeMessage extends StatelessWidget {
  /// Creates a [StartOutcomeMessage].
  const StartOutcomeMessage({
    required this.selection,
    required this.language,
    required this.strings,
    required this.onAction,
    required this.onBack,
    super.key,
  });

  /// The decision of the refused start.
  final SelectionResult selection;

  /// The name of the session language.
  final String language;

  /// The app's text.
  final ZcStrings strings;

  /// Runs a recovery action.
  final ValueChanged<RecoveryAction> onAction;

  /// Leaves the screen.
  final VoidCallback onBack;

  String _label(RecoveryAction action) => strings.action(
    'action${action.name[0].toUpperCase()}${action.name.substring(1)}',
  );

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                speechEngineCopy(strings).reason(selection.reason, language),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              for (final action in selection.actions)
                // This app has no language picker to send the user to.
                if (action != RecoveryAction.changeLanguage)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: FilledButton(
                      key: Key('start-action-${action.name}'),
                      onPressed: () => onAction(action),
                      child: Text(_label(action)),
                    ),
                  ),
              TextButton(
                key: const Key('start-outcome-back'),
                onPressed: onBack,
                child: Text(strings.failureBack),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The engine in use and what the session has to say about it (BR1.7, BR1.8,
/// BR6.4, BR11.5).
class SessionEngineBanner extends StatelessWidget {
  /// Creates a [SessionEngineBanner].
  const SessionEngineBanner({
    required this.status,
    required this.strings,
    required this.modelReady,
    super.key,
  });

  /// The session's engine.
  final SessionEngineStatus status;

  /// The app's text.
  final ZcStrings strings;

  /// Whether a model finished downloading during this fallback session.
  final bool modelReady;

  String? _engineLine() {
    final selection = status.selection;
    if (selection == null || startNeedsAction(selection)) return null;
    final name = switch (selection.outcome) {
      SelectionOutcome.useDeviceChosen => strings.engineDeviceRecogniser,
      SelectionOutcome.useDeviceFallback =>
        '${strings.engineDeviceRecogniser} '
            '(${strings.engineFallbackSuffix})',
      _ => status.engineName,
    };
    return name == null ? null : strings.engineInUse(name);
  }

  @override
  Widget build(BuildContext context) {
    final engine = _engineLine();
    final notices = [
      if (status.preparing) strings.noticePreparing,
      if (status.selection?.isFallback ?? false) ...[
        if (modelReady)
          strings.noticeModelReadyNextStart
        else
          strings.noticeFallbackInUse,
      ],
      if (status.interrupted) strings.noticeAudioInterrupted,
      if (status.behind) strings.noticeBehind,
    ];
    if (engine == null && notices.isEmpty) return const SizedBox.shrink();
    final style = Theme.of(context).textTheme.bodySmall;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Column(
          children: [
            if (engine != null)
              Text(engine, key: const Key('engine-in-use'), style: style),
            for (final notice in notices)
              Text(notice, style: style, textAlign: TextAlign.center),
            if (status.preparing) const LinearProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
