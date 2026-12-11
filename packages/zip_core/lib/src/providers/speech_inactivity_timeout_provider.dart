import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/local_stt/silence/silence_policy_provider.dart';

part 'speech_inactivity_timeout_provider.g.dart';

/// The inactivity timeout in force (BR-U10-52, BR8.1), or `null` when the
/// silence rule is off.
///
/// It follows the silence setting. The recording notifier and the notice read
/// it and nothing else.
@Riverpod(keepAlive: true)
Duration? speechInactivityTimeout(Ref ref) =>
    ref.watch(silencePolicyNotifierProvider).timeout;
