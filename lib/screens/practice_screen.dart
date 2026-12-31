import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/data/default_sign_data.dart';
import 'package:untitled3/models/quiz_models.dart';
import 'package:untitled3/services/quiz_controller.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/asl_hand_widget.dart';
import 'package:untitled3/widgets/glass_card.dart';
import 'package:untitled3/widgets/glow_button.dart';

enum PracticeTab { guide, quiz, spell }

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  final QuizController _quiz = QuizController();
  PracticeTab _activeTab = PracticeTab.guide;
  String _guideLetter = 'A';
  bool _slowMode = false;

  // Spell Mode State
  final String _spellTarget = 'DAN';
  final List<String> _userSpelled = [];

  @override
  void initState() {
    super.initState();
    _quiz.addListener(_refresh);
    _quiz.startQuiz(QuizType.practice);
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _quiz.removeListener(_refresh);
    _quiz.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Practice & Quiz Suite')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Segmented Tabs: "Guide", "Quiz", "Spell" (Short non-wrapping labels)
              SegmentedButton<PracticeTab>(
                segments: const [
                  ButtonSegment(
                    value: PracticeTab.guide,
                    label: Text('Guide'),
                    icon: Icon(Icons.back_hand, size: 16),
                  ),
                  ButtonSegment(
                    value: PracticeTab.quiz,
                    label: Text('Quiz'),
                    icon: Icon(Icons.quiz, size: 16),
                  ),
                  ButtonSegment(
                    value: PracticeTab.spell,
                    label: Text('Spell'),
                    icon: Icon(Icons.spellcheck, size: 16),
                  ),
                ],
                selected: {_activeTab},
                onSelectionChanged: (set) {
                  setState(() => _activeTab = set.first);
                },
              ),

              const SizedBox(height: 20),

              // Active Mode Body
              if (_activeTab == PracticeTab.guide) _buildGuideMode(),
              if (_activeTab == PracticeTab.quiz) _buildQuizMode(),
              if (_activeTab == PracticeTab.spell) _buildSpellMode(),
            ],
          ),
        ),
      ),
    );
  }

  // 1. Hand Guide Mode Body
  Widget _buildGuideMode() {
    final signs = DefaultSignData.getSigns();
    final sign = signs[_guideLetter] ?? signs['A']!;

    return Column(
      children: [
        GlassCard(
          child: Column(
            children: [
              Text(
                'ASL Hand Guide: Letter ${sign.letter}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: SignVisionTheme.emerald),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 220,
                child: AslHandWidget(pose: sign.pose),
              ),
              const SizedBox(height: 12),
              Text(
                sign.description,
                textAlign: TextAlign.center,
                style: const TextStyle(color: SignVisionTheme.textSecondary, fontSize: 13),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // A-Z Quick Selector
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: signs.keys.map((char) {
            final isSelected = _guideLetter == char;
            return ChoiceChip(
              label: Text(char),
              selected: isSelected,
              onSelected: (_) => setState(() => _guideLetter = char),
            );
          }).toList(),
        ),
      ],
    );
  }

  // 2. Recognition Quiz Mode Body
  Widget _buildQuizMode() {
    if (_quiz.questions.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_quiz.isFinished) {
      final scorePercent = ((_quiz.currentScore / _quiz.questions.length) * 100).toInt();
      return GlassCard(
        glowColor: SignVisionTheme.emerald,
        child: Column(
          children: [
            const Icon(Icons.emoji_events, size: 72, color: SignVisionTheme.amber),
            const SizedBox(height: 16),
            Text(
              'Quiz Score: $scorePercent%',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'You correctly answered ${_quiz.currentScore} of ${_quiz.questions.length} questions!',
              textAlign: TextAlign.center,
              style: const TextStyle(color: SignVisionTheme.textSecondary),
            ),
            const SizedBox(height: 20),
            GlowButton(
              text: 'Try Again',
              onPressed: () => _quiz.startQuiz(_quiz.currentType),
            ),
          ],
        ),
      );
    }

    final q = _quiz.questions[_quiz.currentIndex];
    final targetSign = DefaultSignData.getSigns()[q.targetSign] ?? DefaultSignData.getSigns()['A']!;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${_quiz.currentIndex + 1} of ${_quiz.questions.length}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            Text(
              'Score: ${_quiz.currentScore}',
              style: const TextStyle(color: SignVisionTheme.emerald, fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Question Sign Viewport (Name hidden)
        GlassCard(
          child: Column(
            children: [
              const Text(
                'Identify the ASL Sign:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 180,
                child: AslHandWidget(pose: targetSign.pose),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // 4 Large Glass Option Cards
        ...List.generate(q.options.length, (idx) {
          final isSelected = _quiz.selectedAnswerIndex == idx;
          final isCorrect = idx == q.correctIndex;

          Color borderColor = SignVisionTheme.glassBorder;
          if (_quiz.selectedAnswerIndex != null) {
            if (isCorrect) borderColor = SignVisionTheme.emerald;
            if (isSelected && !isCorrect) borderColor = SignVisionTheme.amber;
          }

          return GlassCard(
            margin: const EdgeInsets.only(bottom: 10),
            borderColor: borderColor,
            onTap: () => _quiz.answerQuestion(idx),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: borderColor.withOpacity(0.3),
                  child: Text(
                    String.fromCharCode(65 + idx),
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 12),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    q.options[idx],
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          );
        }),

        if (_quiz.selectedAnswerIndex != null) ...[
          const SizedBox(height: 12),
          GlowButton(
            text: 'Next Question',
            onPressed: _quiz.nextQuestion,
          ),
        ],
      ],
    );
  }

  // 3. Spell the Word Mode Body
  Widget _buildSpellMode() {
    final targetChars = _spellTarget.split('');
    final isComplete = _userSpelled.join('') == _spellTarget;

    return Column(
      children: [
        GlassCard(
          child: Column(
            children: [
              const Text(
                'Spell the Target Word',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: SignVisionTheme.cyan),
              ),
              const SizedBox(height: 8),
              Text(
                _spellTarget,
                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 4.0),
              ),
              const SizedBox(height: 16),

              // Spelled User Ribbon
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(targetChars.length, (idx) {
                  final hasChar = idx < _userSpelled.length;
                  final char = hasChar ? _userSpelled[idx] : '_';
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: hasChar ? SignVisionTheme.emerald.withOpacity(0.3) : SignVisionTheme.glassBorder,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: hasChar ? SignVisionTheme.emerald : SignVisionTheme.glassBorder,
                      ),
                    ),
                    child: Text(
                      char,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        if (isComplete)
          GlassCard(
            glowColor: SignVisionTheme.emerald,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, color: SignVisionTheme.emerald, size: 28),
                const SizedBox(width: 10),
                const Text(
                  'Correct! Word Spelled! 🎉',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: SignVisionTheme.emerald),
                ),
                const SizedBox(width: 16),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: () => setState(() => _userSpelled.clear()),
                ),
              ],
            ),
          )
        else
          // A-Z Keypad
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 54,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
            ),
            itemCount: 26,
            itemBuilder: (context, idx) {
              final char = String.fromCharCode(65 + idx);
              return ChoiceChip(
                label: Text(char, style: const TextStyle(fontSize: 12)),
                selected: false,
                onSelected: (_) {
                  if (_userSpelled.length < targetChars.length) {
                    setState(() => _userSpelled.add(char));
                  }
                },
              );
            },
          ),
      ],
    );
  }
}
