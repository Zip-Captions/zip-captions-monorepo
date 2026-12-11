import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/readiness_checker.dart';
import 'package:zip_core/src/local_stt/session/local_stt_providers.dart';

part 'model_check.g.dart';

/// Starts a hash check of a model (BR5.4).
typedef ModelChecker = Future<HashCheck> Function(ModelEntry model);

/// The Check model action. A damaged model is marked, so that the next start
/// sees it without hashing again.
@Riverpod(keepAlive: true)
ModelChecker modelChecker(Ref ref) => (model) async {
  final store = await ref.read(modelStoreProvider.future);
  final check = ReadinessChecker(store).verifyHashes(model);
  return HashCheck.of(
    progress: check.progress,
    result: check.result.then((result) {
      if (result?.status == ReadinessStatus.corrupt) {
        store.markCorrupt(model.modelId);
      }
      return result;
    }),
    cancel: check.cancel,
  );
};
