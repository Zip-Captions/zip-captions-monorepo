// Unit 15 spike harness (throwaway, never merged). Fetches the test audio
// and the Nemotron model from serve.py on the Mac, runs each engine on each
// clip at real-time pace in a background isolate, samples the thermal state,
// and posts each result back to the Mac. The screen stays on during runs.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import 'engines.dart';

const _device = MethodChannel('spike/device');
const _clips = ['en-ep30-gdp', 'fr-ep30-pib'];
const _engines = ['whistle', 'nemotron'];
const _nemotronFiles = ['encoder.int8.onnx', 'decoder.int8.onnx', 'joiner.int8.onnx', 'tokens.txt'];

void main() => runApp(const MaterialApp(home: Harness()));

// Top level, so the isolate closure captures only the spec, not widget state.
Future<Map<String, Object?>> _runInIsolate(RunSpec spec) => Isolate.run(() => runEngine(spec));

class Harness extends StatefulWidget {
  const Harness({super.key});
  @override
  State<Harness> createState() => _HarnessState();
}

class _HarnessState extends State<Harness> {
  final _server = TextEditingController(text: Platform.isAndroid ? 'http://127.0.0.1:8765' : 'http://192.168.1.10:8765');
  final _log = <String>[];
  bool _busy = false;

  void _say(String s) => setState(() => _log.insert(0, '${DateTime.now().toIso8601String().substring(11, 19)} $s'));

  Future<Directory> _dir() async => getApplicationSupportDirectory();

  Future<void> _fetch() async {
    final dir = await _dir();
    final client = HttpClient();
    Future<void> get(String path, File dest) async {
      if (dest.existsSync() && dest.lengthSync() > 0) return;
      final req = await client.getUrl(Uri.parse('${_server.text}$path'));
      final res = await req.close();
      if (res.statusCode != 200) throw HttpException('$path: ${res.statusCode}');
      dest.parent.createSync(recursive: true);
      await res.pipe(dest.openWrite());
      _say('fetched $path (${dest.lengthSync() ~/ (1 << 20)} MiB)');
    }

    final manifest = File('${dir.path}/manifest.json');
    if (manifest.existsSync()) manifest.deleteSync();
    await get('/manifest.json', manifest);
    for (final id in _clips) {
      await get('/data/$id.wav', File('${dir.path}/data/$id.wav'));
    }
    for (final f in _nemotronFiles) {
      await get('/nemotron/$f', File('${dir.path}/nemotron/$f'));
    }
    final cact = File('${dir.path}/whistle.cact');
    if (!cact.existsSync()) {
      final bytes = await rootBundle.load('assets/whistle.cact');
      cact.writeAsBytesSync(bytes.buffer.asUint8List());
    }
    client.close();
  }

  Future<void> _runAll() async {
    setState(() => _busy = true);
    await _device.invokeMethod('keepAwake', true);
    try {
      await _fetch();
      final dir = await _dir();
      final manifest = jsonDecode(File('${dir.path}/manifest.json').readAsStringSync()) as Map<String, dynamic>;
      final info = Map<String, Object?>.from(await _device.invokeMethod('info') as Map);
      for (final id in _clips) {
        final clip = (manifest['clips'] as List).firstWhere((c) => c['id'] == id) as Map<String, dynamic>;
        final lang = clip['language'] == 'en-CA' ? 'en-US' : clip['language'] as String; // no <en-CA> tag
        for (final engine in _engines) {
          final spec = RunSpec(
            engine: engine,
            clipId: id,
            wavPath: '${dir.path}/data/$id.wav',
            language: lang,
            modelDir: '${dir.path}/nemotron',
            whistlePath: '${dir.path}/whistle.cact',
            threads: 4,
          );
          _say('running $engine on $id (real time)…');
          final thermal = <String>[];
          final start = await _device.invokeMethod('thermal');
          final timer = Timer.periodic(const Duration(seconds: 5), (_) async {
            thermal.add('${await _device.invokeMethod('thermal')}');
          });
          Map<String, Object?> result;
          try {
            result = await _runInIsolate(spec);
          } catch (e) {
            result = {'error': '$e'};
          }
          timer.cancel();
          result = {
            'engine': engine,
            'clip': id,
            'device': info,
            'thermal_start': '$start',
            'thermal_series': thermal,
            'avail_mem_mb_end': await _device.invokeMethod('availMem'),
            ...result,
          };
          await _post('${info['platform']}-$engine-$id', result);
          _say('$engine $id: ${result['error'] ?? 'lag p90 ${(result['lag_ms_p90'] as num).round()} ms, '
              'rtf ${(result['rtf'] as num).toStringAsFixed(2)}, peak ${result['rss_mb_peak']} MB, late ${result['max_late_ms']} ms'}');
          _say('cooling down 60 s');
          await Future<void>.delayed(const Duration(seconds: 60));
        }
      }
      _say('all runs done');
    } catch (e) {
      _say('FAILED: $e');
    } finally {
      await _device.invokeMethod('keepAwake', false);
      setState(() => _busy = false);
    }
  }

  Future<void> _post(String name, Map<String, Object?> body) async {
    final client = HttpClient();
    final req = await client.postUrl(Uri.parse('${_server.text}/results/$name.json'));
    req.headers.contentType = ContentType.json;
    req.write(jsonEncode(body));
    final res = await req.close();
    await res.drain<void>();
    client.close();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Unit 15 bake-off (spike)')),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(children: [
            TextField(controller: _server, decoration: const InputDecoration(labelText: 'Mac server')),
            const SizedBox(height: 8),
            FilledButton(onPressed: _busy ? null : _runAll, child: Text(_busy ? 'Running…' : 'Fetch and run all')),
            const SizedBox(height: 8),
            Expanded(child: ListView(children: [for (final l in _log) Text(l, style: const TextStyle(fontSize: 12))])),
          ]),
        ),
      );
}
