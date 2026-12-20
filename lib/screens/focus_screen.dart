import 'dart:async';
import 'package:flutter/material.dart';

/// Uses elapsed monotonic time rather than counting timer callbacks.
class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});
  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  final Stopwatch _watch = Stopwatch();
  Timer? _ticker;
  int _minutes = 25;
  bool _finished = false;
  int get _seconds => (_minutes * 60 - _watch.elapsed.inSeconds)
      .clamp(0, _minutes * 60).toInt();

  void _toggle() {
    if (_watch.isRunning) {
      _watch.stop();
      _ticker?.cancel();
    } else {
      if (_finished) _reset();
      _watch.start();
      _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
        if (!mounted) return;
        setState(() {
          if (_seconds == 0) {
            _watch.stop();
            _ticker?.cancel();
            _finished = true;
          }
        });
      });
    }
    setState(() {});
  }

  void _reset() {
    _ticker?.cancel();
    _watch.stop();
    _watch.reset();
    _finished = false;
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _watch.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final seconds = _seconds;
    final display = '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Odak modu')),
      body: SafeArea(child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Bir işe odaklan', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text('Süreyi seç, zamanlayıcıyı başlat ve işine odaklan. Bu sayaç ekran açıkken çalışır; ekranı kapatınca oturum sona erer.'),
          const SizedBox(height: 24),
          Wrap(spacing: 10, children: [5, 15, 25, 45].map((value) =>
            ChoiceChip(label: Text('$value dk'), selected: _minutes == value,
              onSelected: _watch.isRunning ? null : (_) => setState(() {
                _reset(); _minutes = value;
              }))).toList()),
          const SizedBox(height: 32),
          Center(child: SizedBox.square(dimension: 210, child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(child: CircularProgressIndicator(
                value: seconds / (_minutes * 60), strokeWidth: 12,
                backgroundColor: colors.surfaceContainerHighest,
              )),
              Column(mainAxisSize: MainAxisSize.min, children: [
                Text(display, style: Theme.of(context).textTheme.displaySmall),
                Text(_finished ? 'Süre tamamlandı' : _watch.isRunning ? 'Odaklanılıyor' : 'Hazır'),
              ]),
            ],
          ))),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: _toggle,
            icon: Icon(_watch.isRunning ? Icons.pause : Icons.play_arrow),
            label: Text(_watch.isRunning ? 'Duraklat' : _finished ? 'Yeniden başlat' : 'Başlat'),
          ),
          OutlinedButton.icon(
            onPressed: () => setState(_reset),
            icon: const Icon(Icons.restart_alt),
            label: const Text('Sıfırla'),
          ),
        ],
      )),
    );
  }
}
