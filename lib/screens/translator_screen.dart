import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/models/sign_models.dart';
import 'package:untitled3/services/skit_controller.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/asl_hand_widget.dart';
import 'package:untitled3/widgets/cartoon_avatar_widget.dart';
import 'package:untitled3/widgets/glass_card.dart';
import 'package:untitled3/widgets/glow_button.dart';
import 'package:untitled3/widgets/sequence_ribbon.dart';

class TranslatorScreen extends StatefulWidget {
  const TranslatorScreen({super.key});

  @override
  State<TranslatorScreen> createState() => _TranslatorScreenState();
}

class _TranslatorScreenState extends State<TranslatorScreen> {
  final SkitController _skit = SkitController();
  final TextEditingController _textController = TextEditingController();
  bool _slowMode = false;
  bool _mirrorHand = false;

  @override
  void initState() {
    super.initState();
    _skit.addListener(_refresh);
    _skit.init();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _skit.removeListener(_refresh);
    _skit.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _play() {
    FocusScope.of(context).unfocus();
    _skit.playText(
      _textController.text,
      speed: _slowMode ? 0.5 : 1.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    final letters = _skit.handController.data ?? const <String, SignModel>{};

    return AmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('ASL Translator'),
          actions: [
            IconButton(
              tooltip: 'Mirror Hand',
              icon: Icon(_mirrorHand ? Icons.flip : Icons.flip_outlined),
              onPressed: () => setState(() => _mirrorHand = !_mirrorHand),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Input & Action Controls Bar
                GlassCard(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _textController,
                              textCapitalization: TextCapitalization.characters,
                              decoration: const InputDecoration(
                                labelText: 'Type Word or Command',
                                hintText: 'DAN, HELLO, SIT, STAND, SKIT',
                                border: OutlineInputBorder(),
                              ),
                              onSubmitted: (_) => _play(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          GlowButton(
                            text: 'Play',
                            icon: Icons.play_arrow,
                            onPressed: _play,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Quick Action Chips
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilterChip(
                            label: const Text('Slow Mode (0.5x)'),
                            selected: _slowMode,
                            onSelected: (v) => setState(() => _slowMode = v),
                          ),
                          ActionChip(
                            avatar: const Icon(Icons.waving_hand, size: 16),
                            label: const Text('Hi'),
                            onPressed: () => _skit.doHi(speed: _slowMode ? 0.5 : 1.0),
                          ),
                          ActionChip(
                            avatar: const Icon(Icons.chair, size: 16),
                            label: Text(_skit.isSitting ? 'Stand' : 'Sit'),
                            onPressed: _skit.isSitting ? _skit.doStand : _skit.doSit,
                          ),
                          ActionChip(
                            avatar: const Icon(Icons.theater_comedy, size: 16),
                            label: const Text('Run Skit'),
                            onPressed: _skit.isBusy
                                ? null
                                : () => _skit.runGreetingSkit(speed: _slowMode ? 0.5 : 1.0),
                          ),
                          ...['DAN', 'HELLO', 'HELP', 'THANK YOU'].map((word) {
                            return ActionChip(
                              label: Text(word),
                              onPressed: () {
                                _textController.text = word;
                                _play();
                              },
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Sequence Ribbon
                SequenceRibbon(
                  text: _textController.text,
                  activeLetter: _skit.handController.currentLetter,
                ),

                const SizedBox(height: 16),

                // Programmatic Avatar & Hand Dual Stage Layout
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth > 700;

                    final avatarStage = GlassCard(
                      child: Column(
                        children: [
                          const Text(
                            'Full-Body Avatar',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 260),
                            child: CartoonAvatarWidget(pose: _skit.avatarPose),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Status: ${_skit.status}',
                            style: const TextStyle(
                              color: SignVisionTheme.emerald,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );

                    final handStage = GlassCard(
                      child: Column(
                        children: [
                          const Text(
                            '5-Finger ASL Hand (A–Z)',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 260),
                            child: AslHandWidget(
                              pose: _skit.handController.currentPose,
                              mirror: _mirrorHand,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _skit.handController.currentLetter != null
                                ? 'Active Letter: ${_skit.handController.currentLetter}'
                                : 'Ready for fingerspelling',
                            style: const TextStyle(
                              color: SignVisionTheme.cyan,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );

                    if (isWide) {
                      return Row(
                        children: [
                          Expanded(child: avatarStage),
                          const SizedBox(width: 14),
                          Expanded(child: handStage),
                        ],
                      );
                    }

                    return Column(
                      children: [
                        avatarStage,
                        const SizedBox(height: 14),
                        handStage,
                      ],
                    );
                  },
                ),

                const SizedBox(height: 20),

                // Interactive A–Z Grid
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Interactive Alphabet A–Z',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 12),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 60,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemCount: letters.length,
                  itemBuilder: (context, i) {
                    final key = letters.keys.elementAt(i);
                    final selected = _skit.handController.currentLetter == key;

                    return GestureDetector(
                      onTap: () {
                        _skit.handController.showLetter(key);
                        _textController.text = key;
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected
                              ? SignVisionTheme.emerald.withOpacity(0.3)
                              : SignVisionTheme.glassSurface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selected
                                ? SignVisionTheme.emerald
                                : SignVisionTheme.glassBorder,
                            width: selected ? 2 : 1,
                          ),
                        ),
                        child: Text(
                          key,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: selected ? Colors.white : SignVisionTheme.textSecondary,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
