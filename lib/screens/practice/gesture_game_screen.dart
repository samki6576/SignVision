import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/services/progress_service.dart';

/// An offline Simon-style letter memory game. Players rehearse the target ASL
/// letters using the on-screen lesson cards, then repeat their sequence.
class GestureGameScreen extends StatefulWidget {
  const GestureGameScreen({super.key});

  @override
  State<GestureGameScreen> createState() => _GestureGameScreenState();
}

class _GestureGameScreenState extends State<GestureGameScreen> {
  final _random = Random();
  final List<String> _sequence = [];
  int _inputIndex = 0;
  String _message = 'Start a round and remember the letter sequence';
  bool _showingSequence = false;
  Timer? _timer;

  Future<void> _startRound() async {
    _timer?.cancel();
    _sequence.add(String.fromCharCode(65 + _random.nextInt(26)));
    _inputIndex = 0;
    setState(() {
      _showingSequence = true;
      _message = 'Memorize the signs';
    });
    var index = 0;
    _timer = Timer.periodic(const Duration(milliseconds: 850), (timer) {
      if (!mounted) return timer.cancel();
      if (index >= _sequence.length) {
        timer.cancel();
        setState(() {
          _showingSequence = false;
          _message =
              'Repeat ${_sequence.length} sign${_sequence.length == 1 ? '' : 's'} in order';
        });
      } else {
        setState(() => _message = 'Remember: ${_sequence[index++]}');
      }
    });
  }

  Future<void> _choose(String letter) async {
    if (_showingSequence || _sequence.isEmpty) return;
    if (letter != _sequence[_inputIndex]) {
      setState(() {
        _message = 'Round over · you reached round ${_sequence.length}';
        _sequence.clear();
        _inputIndex = 0;
      });
      return;
    }
    _inputIndex++;
    if (_inputIndex == _sequence.length) {
      final xp = _sequence.length * 5;
      await ProgressService().addXp(xp);
      if (!mounted) return;
      setState(() => _message = 'Nice sequence! +$xp XP');
      await Future<void>.delayed(const Duration(milliseconds: 800));
      if (mounted) _startRound();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Simon Signs')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.pan_tool_alt, size: 64, color: AppTheme.primary),
            const SizedBox(height: 16),
            Text('Round ${_sequence.length}',
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(_message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppTheme.textSecondary)),
            const SizedBox(height: 28),
            Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: List.generate(26, (index) {
                  final letter = String.fromCharCode(65 + index);
                  return SizedBox(
                      width: 58,
                      height: 58,
                      child: ElevatedButton(
                        onPressed: () => _choose(letter),
                        child: Text(letter,
                            style: const TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold)),
                      ));
                })),
            const SizedBox(height: 24),
            OutlinedButton.icon(
                onPressed: _startRound,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start / restart')),
            const SizedBox(height: 12),
            const Text(
                'Use the lesson guide to review each handshape. This memory game works offline; it does not use camera sign recognition.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
          ]),
        ),
      );
}
