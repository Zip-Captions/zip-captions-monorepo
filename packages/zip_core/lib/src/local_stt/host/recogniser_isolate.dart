import 'dart:async';
import 'dart:isolate';

import 'package:sherpa_onnx/sherpa_onnx.dart' as sherpa;
import 'package:zip_core/src/local_stt/audio/pcm16_converter.dart';
import 'package:zip_core/src/local_stt/host/recogniser_client.dart';
import 'package:zip_core/src/local_stt/host/recogniser_host_logic.dart';
import 'package:zip_core/src/local_stt/local_stt_constants.dart';
import 'package:zip_core/src/stt/adapters/online_recognizer_adapter.dart';
import 'package:zip_core/src/stt/adapters/sherpa_online_recognizer_adapter.dart';

/// Builds the recogniser inside the isolate. Must be a top-level function.
typedef RecogniserFactory =
    OnlineRecognizerAdapter Function(
      RecogniserModel model,
    );

/// The production factory. Coverage excluded: native calls only.
OnlineRecognizerAdapter createSherpaRecognizer(RecogniserModel model) {
  // Each isolate has its own binding state.
  sherpa.initBindings();
  return SherpaOnlineRecognizerAdapter(
    sherpa.OnlineRecognizer(
      sherpa.OnlineRecognizerConfig(
        model: sherpa.OnlineModelConfig(
          transducer: sherpa.OnlineTransducerModelConfig(
            encoder: model.encoder,
            decoder: model.decoder,
            joiner: model.joiner,
          ),
          tokens: model.tokens,
          numThreads: localEngineThreads,
          debug: false,
        ),
        rule3MinUtteranceLength: maxUtteranceSeconds,
      ),
    ),
  );
}

/// A message to the recogniser isolate.
sealed class HostCommand {
  const HostCommand();
}

/// Opens a stream.
class OpenStreamCommand extends HostCommand {
  /// Creates an [OpenStreamCommand].
  const OpenStreamCommand(this.streamId, this.languageTag);

  /// The stream.
  final int streamId;

  /// Its language.
  final String languageTag;
}

/// Audio for a stream.
class FeedCommand extends HostCommand {
  /// Creates a [FeedCommand].
  const FeedCommand(this.streamId, this.pcm16);

  /// The stream.
  final int streamId;

  /// PCM16 bytes, moved rather than copied.
  final TransferableTypedData pcm16;
}

/// Finishes a stream.
class FinishStreamCommand extends HostCommand {
  /// Creates a [FinishStreamCommand].
  const FinishStreamCommand(this.streamId);

  /// The stream.
  final int streamId;
}

/// Discards a stream.
class CloseStreamCommand extends HostCommand {
  /// Creates a [CloseStreamCommand].
  const CloseStreamCommand(this.streamId);

  /// The stream.
  final int streamId;
}

/// Frees the recogniser and ends the isolate.
class DisposeCommand extends HostCommand {
  /// Creates a [DisposeCommand].
  const DisposeCommand();
}

/// The model failed to load.
class HostLoadFailed {
  /// Creates a [HostLoadFailed].
  const HostLoadFailed();
}

/// The isolate's entry point. It sends its command port once the model is
/// loaded, then replies for its streams.
void runRecogniserHost((SendPort, RecogniserModel, RecogniserFactory) job) {
  final (port, model, factory) = job;
  final OnlineRecognizerAdapter recognizer;
  try {
    recognizer = factory(model);
  } on Object {
    port.send(const HostLoadFailed());
    return;
  }
  final logic = RecogniserHostLogic(recognizer, port.send);
  final converters = <int, Pcm16Converter>{};
  final commands = ReceivePort();
  var pumping = false;

  // One block per turn of the event loop, so that audio arriving meanwhile is
  // queued and a growing backlog is seen.
  void pump() {
    pumping = logic.processNext();
    if (pumping) Timer.run(pump);
  }

  commands.listen((message) {
    switch (message as HostCommand) {
      case OpenStreamCommand(:final streamId, :final languageTag):
        converters[streamId] = Pcm16Converter();
        logic.openStream(streamId, languageTag);
      case FeedCommand(:final streamId, :final pcm16):
        final converter = converters[streamId];
        if (converter == null) return;
        logic.feed(
          streamId,
          converter.convert(pcm16.materialize().asUint8List()),
        );
        if (!pumping) {
          pumping = true;
          Timer.run(pump);
        }
      case FinishStreamCommand(:final streamId):
        converters.remove(streamId);
        logic.finishStream(streamId);
      case CloseStreamCommand(:final streamId):
        converters.remove(streamId);
        logic.closeStream(streamId);
      case DisposeCommand():
        logic.dispose();
        commands.close();
    }
  });
  port.send(commands.sendPort);
}
