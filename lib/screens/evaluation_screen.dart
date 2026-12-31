import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/models/evaluation_models.dart';
import 'package:untitled3/models/quiz_models.dart';
import 'package:untitled3/services/evaluation_controller.dart';
import 'package:untitled3/services/storage_service.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/glass_card.dart';
import 'package:untitled3/widgets/glow_button.dart';
import 'package:untitled3/widgets/score_gauge.dart';

class EvaluationScreen extends StatefulWidget {
  const EvaluationScreen({super.key});

  @override
  State<EvaluationScreen> createState() => _EvaluationScreenState();
}

class _EvaluationScreenState extends State<EvaluationScreen> {
  final EvaluationController _eval = EvaluationController();
  final StorageService _storage = StorageService();
  EvaluationRecord? _submittedRecord;

  @override
  void initState() {
    super.initState();
    _eval.addListener(_refresh);
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _eval.removeListener(_refresh);
    _eval.dispose();
    super.dispose();
  }

  void _copyReportSummary() {
    final pre = _storage.getPreTestScore();
    final post = _storage.getPostTestScore();
    final sus = _eval.computeSusScore();
    final learned = _storage.getLearnedLettersCount();

    final summary = EvaluationSummary(
      preTestScore: pre,
      postTestScore: post,
      susScore: sus,
      learnedLettersCount: learned,
      userName: _eval.evaluatorName,
      date: DateTime.now().toIso8601String().split('T').first,
    );

    Clipboard.setData(ClipboardData(text: summary.toReportText()));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('FYP Evaluation Report copied to clipboard!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final susScore = _eval.computeSusScore();

    return AmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('SUS System Usability Scale')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Calculated Gauge Header
              GlassCard(
                glowColor: SignVisionTheme.amber,
                child: Column(
                  children: [
                    ScoreGauge(
                      score: susScore,
                      label: 'SUS Score',
                      subLabel: '/ 100',
                      color: SignVisionTheme.amber,
                      size: 140,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Standard System Usability Scale (Brooke, 1996)',
                      style: TextStyle(color: SignVisionTheme.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: GlowButton(
                      text: 'Submit SUS',
                      icon: Icons.cloud_upload,
                      onPressed: () async {
                        final rec = await _eval.submitEvaluation();
                        setState(() => _submittedRecord = rec);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Evaluation saved to Appwrite Cloud & Local Cache!')),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GlowButton(
                      text: 'Copy Report',
                      icon: Icons.copy,
                      color: SignVisionTheme.cyan,
                      onPressed: _copyReportSummary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '10 SUS Questionnaire Items',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 12),

              // 10 SUS Questions List
              ...List.generate(_eval.susQuestions.length, (idx) {
                final currentVal = _eval.susAnswers[idx];
                return GlassCard(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _eval.susQuestions[idx],
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('1 (Disagree)', style: TextStyle(fontSize: 10, color: SignVisionTheme.textSecondary)),
                          ...List.generate(5, (valIdx) {
                            final rating = valIdx + 1;
                            final isSelected = currentVal == rating;
                            return ChoiceChip(
                              label: Text('$rating'),
                              selected: isSelected,
                              onSelected: (_) => _eval.setSusAnswer(idx, rating),
                            );
                          }),
                          const Text('5 (Agree)', style: TextStyle(fontSize: 10, color: SignVisionTheme.textSecondary)),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
