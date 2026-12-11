import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:meta/meta.dart';
import 'package:zip_core/src/local_stt/catalog/model_catalog.dart';
import 'package:zip_core/src/local_stt/install/install_manifest.dart';
import 'package:zip_core/src/local_stt/install/model_store.dart';
import 'package:zip_core/src/local_stt/install/safe_extractor.dart';

/// Whether a model can be used.
enum ReadinessStatus {
  /// Installed and, as far as checked, intact.
  ready,

  /// Not installed, or installed at another version.
  missing,

  /// Installed but damaged.
  corrupt,

  /// Intact but the engine could not load it.
  loadFailed,

  /// This device is below the model's hard limits.
  unsupportedHardware,
}

/// A readiness answer: states only, no names, sizes or hashes (BR5.5).
@immutable
class ReadinessResult {
  /// Creates a [ReadinessResult].
  const ReadinessResult(this.status, {this.checkedHashes = false});

  /// The state.
  final ReadinessStatus status;

  /// Whether file contents were compared.
  final bool checkedHashes;
}

/// A running hash check (BR5.4).
class HashCheck {
  HashCheck._(this.progress, this.result, this.cancel);

  /// Creates a [HashCheck] from its parts, to wrap another one.
  HashCheck.of({
    required this.progress,
    required this.result,
    required this.cancel,
  });

  /// The fraction of bytes hashed, 0 to 1.
  final Stream<double> progress;

  /// The answer, or `null` if cancelled.
  final Future<ReadinessResult?> result;

  /// Stops the check.
  final void Function() cancel;
}

/// The checks of BR5.1 to BR5.4.
class ReadinessChecker {
  /// Creates a [ReadinessChecker].
  const ReadinessChecker(this._store);

  final ModelStore _store;

  /// Manifest, presence and sizes; run at every start (BR5.1).
  ReadinessResult checkAtStart(ModelEntry model) =>
      ReadinessResult(_checkSizes(model).$1);

  /// Compares every file with the manifest on another isolate (BR5.3).
  HashCheck verifyHashes(ModelEntry model) {
    final progress = StreamController<double>();
    final result = Completer<ReadinessResult?>();
    final port = ReceivePort();
    Isolate? isolate;
    var finished = false;

    void finish(ReadinessResult? answer) {
      if (finished) return;
      finished = true;
      port.close();
      isolate?.kill(priority: Isolate.immediate);
      unawaited(progress.close());
      result.complete(answer);
    }

    final (status, manifest) = _checkSizes(model);
    if (status != ReadinessStatus.ready) {
      scheduleMicrotask(() => finish(ReadinessResult(status)));
    } else {
      port.listen((message) {
        switch (message) {
          case final double fraction:
            progress.add(fraction);
          case final bool matches:
            finish(
              ReadinessResult(
                matches ? ReadinessStatus.ready : ReadinessStatus.corrupt,
                checkedHashes: true,
              ),
            );
          default:
            // An error or exit before an answer: the files were unreadable.
            finish(
              const ReadinessResult(
                ReadinessStatus.corrupt,
                checkedHashes: true,
              ),
            );
        }
      });
      final directory = _store.modelDirectory(model.modelId).path;
      unawaited(
        Isolate.spawn(
          _hash,
          (directory, manifest!.encode(), port.sendPort),
          onError: port.sendPort,
          onExit: port.sendPort,
        ).then((spawned) {
          if (finished) {
            spawned.kill(priority: Isolate.immediate);
          } else {
            isolate = spawned;
          }
        }),
      );
    }
    return HashCheck._(progress.stream, result.future, () => finish(null));
  }

  (ReadinessStatus, InstallManifest?) _checkSizes(ModelEntry model) {
    final directory = _store.modelDirectory(model.modelId);
    if (!File('${directory.path}/$manifestFileName').existsSync()) {
      return (ReadinessStatus.missing, null);
    }
    final manifest = _store.readManifest(directory);
    if (manifest == null || _store.corruptMarker(model.modelId).existsSync()) {
      return (ReadinessStatus.corrupt, null);
    }
    if (manifest.modelVersion != model.modelVersion) {
      return (ReadinessStatus.missing, null);
    }
    final listed = {for (final file in manifest.files) file.relativePath};
    final required = [
      model.files.encoder,
      model.files.decoder,
      model.files.joiner,
      model.files.tokens,
    ];
    final intact =
        required.every(listed.contains) &&
        manifest.files.every((file) {
          if (!isSafeRelativePath(file.relativePath)) return false;
          final stat = File(
            '${directory.path}/${file.relativePath}',
          ).statSync();
          return stat.type == FileSystemEntityType.file &&
              stat.size == file.sizeBytes;
        });
    return intact
        ? (ReadinessStatus.ready, manifest)
        : (ReadinessStatus.corrupt, null);
  }
}

/// Sends progress fractions, then whether every digest matched.
Future<void> _hash((String, String, SendPort) job) async {
  final (directory, source, port) = job;
  final manifest = InstallManifest.tryParse(source)!;
  final total = manifest.files.fold<int>(0, (sum, f) => sum + f.sizeBytes);
  final buffer = Uint8List(1024 * 1024);
  var done = 0;
  var matches = true;
  for (final file in manifest.files) {
    final handle = File('$directory/${file.relativePath}').openSync();
    final digest = await sha256.bind(() async* {
      while (true) {
        final read = handle.readIntoSync(buffer);
        if (read == 0) break;
        yield Uint8List.sublistView(buffer, 0, read);
        done += read;
        if (total > 0) port.send(done / total);
      }
    }()).first;
    handle.closeSync();
    if ('$digest' != file.sha256) {
      matches = false;
      break;
    }
  }
  port.send(matches);
}
