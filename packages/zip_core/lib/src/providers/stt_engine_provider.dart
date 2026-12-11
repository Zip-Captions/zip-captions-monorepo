import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/providers/stt_engine_registry_provider.dart';
import 'package:zip_core/src/stt/stt_engine.dart';

part 'stt_engine_provider.g.dart';

/// The registry's default [SttEngine], the device recogniser where there is
/// one. Returns `null` if no engines are registered.
///
/// A downloaded model is chosen per start by the session engine picker.
@Riverpod(keepAlive: true)
SttEngine? sttEngine(Ref ref) =>
    ref.watch(sttEngineRegistryProvider).defaultEngine;
