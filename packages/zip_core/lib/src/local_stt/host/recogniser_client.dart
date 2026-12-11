import 'dart:typed_data';

import 'package:meta/meta.dart';
import 'package:zip_core/src/local_stt/host/host_messages.dart';

/// The installed files one recogniser is built from.
@immutable
class RecogniserModel {
  /// Creates a [RecogniserModel] of absolute file paths.
  const RecogniserModel({
    required this.modelId,
    required this.encoder,
    required this.decoder,
    required this.joiner,
    required this.tokens,
  });

  /// The model.
  final String modelId;

  /// Encoder network.
  final String encoder;

  /// Decoder network.
  final String decoder;

  /// Joiner network.
  final String joiner;

  /// Token table.
  final String tokens;

  @override
  bool operator ==(Object other) =>
      other is RecogniserModel &&
      other.modelId == modelId &&
      other.encoder == encoder &&
      other.decoder == decoder &&
      other.joiner == joiner &&
      other.tokens == tokens;

  @override
  int get hashCode => Object.hash(modelId, encoder, decoder, joiner, tokens);
}

/// The model could not be loaded.
class RecogniserLoadException implements Exception {
  /// Creates a [RecogniserLoadException].
  const RecogniserLoadException();
}

/// One caption stream on a loaded recogniser.
abstract interface class RecogniserStream {
  /// Results, behind notices and errors for this stream.
  Stream<HostReply> get replies;

  /// Queues PCM16 mono 16 kHz audio.
  void feed(Uint8List pcm16);

  /// Decodes what is left, delivers the final text and releases the stream.
  Future<void> finish();

  /// Releases the stream, discarding what is not yet decoded.
  void close();
}

/// A share in a loaded recogniser.
abstract interface class RecogniserHandle {
  /// Opens a stream in [languageTag].
  RecogniserStream openStream(String languageTag);

  /// Gives up the share; the last one frees the recogniser (BR11.5).
  Future<void> release();
}

/// The app's one recogniser, shared by every stream.
abstract interface class RecogniserClient {
  /// The model held for a user, which must not be removed (BR4.10).
  String? get modelInUse;

  /// Loads [model], or joins the recogniser already holding it.
  ///
  /// Throws [RecogniserLoadException].
  Future<RecogniserHandle> acquire(RecogniserModel model);
}
