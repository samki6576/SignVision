import 'package:flutter/material.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/services/progress_service.dart';

class CultureLessonsScreen extends StatefulWidget {
  const CultureLessonsScreen({super.key});

  @override
  State<CultureLessonsScreen> createState() => _CultureLessonsScreenState();
}

class _CultureLessonsScreenState extends State<CultureLessonsScreen> {
  final Set<int> _completed = {};
  int? _expanded;
  final List<_CultureLesson> _lessons = const [
    _CultureLesson(
        'Deaf culture and community',
        'Deaf communities are diverse, with shared languages, histories, and cultural traditions. Many people describe Deaf identity as a cultural and linguistic identity, not as something that needs to be fixed.',
        'Which description best reflects Deaf culture?',
        [
          'A single experience shared identically by everyone',
          'A diverse linguistic and cultural community',
          'A medical treatment'
        ],
        1,
        'Deaf people have varied identities and experiences; sign languages and community are important parts of many Deaf cultures.'),
    _CultureLesson(
        'Getting someone’s attention',
        'Before starting a conversation, get the person’s attention respectfully. A gentle wave in their line of sight or a light tap on the shoulder can work when appropriate. Avoid grabbing or startling someone.',
        'What is a respectful way to get attention?',
        ['Wave in their line of sight', 'Grab their hand', 'Shout from behind'],
        0,
        'Use a visible wave or another agreed signal, and respect personal space.'),
    _CultureLesson(
        'Clear visual conversation',
        'Face the person, keep your face visible, and use good lighting. Do not exaggerate mouth movements. If you miss something, ask them to repeat or clarify rather than pretending you understood.',
        'If you miss part of a signed conversation, what should you do?',
        ['Pretend you understood', 'Ask for clarification', 'Look away'],
        1,
        'A brief, direct request for clarification keeps communication honest and respectful.'),
  ];

  @override
  void initState() {
    super.initState();
    for (var index = 0; index < _lessons.length; index++) {
      if (ProgressService()
          .completedCultureLessons
          .contains('culture_$index')) {
        _completed.add(index);
      }
    }
  }

  Future<void> _answer(int lessonIndex, int answer) async {
    if (_completed.contains(lessonIndex)) return;
    final lesson = _lessons[lessonIndex];
    final correct = answer == lesson.correct;
    if (correct) {
      setState(() => _completed.add(lessonIndex));
      await ProgressService().completeCultureLesson('culture_$lessonIndex');
      await ProgressService().addXp(10);
    }
    if (!mounted) return;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(correct ? 'Correct · +10 XP' : 'Try again'),
        content: Text(lesson.explanation),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Continue'))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Culture lessons')),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _lessons.length,
          itemBuilder: (context, index) {
            final lesson = _lessons[index];
            final open = _expanded == index;
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                            _completed.contains(index)
                                ? Icons.check_circle
                                : Icons.diversity_3,
                            color: AppTheme.primary),
                        title: Text(lesson.title,
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                        trailing:
                            Icon(open ? Icons.expand_less : Icons.expand_more),
                        onTap: () =>
                            setState(() => _expanded = open ? null : index),
                      ),
                      if (open) ...[
                        Text(lesson.body, style: const TextStyle(height: 1.5)),
                        const Divider(height: 28),
                        Text(lesson.question,
                            style:
                                const TextStyle(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        for (var option = 0;
                            option < lesson.options.length;
                            option++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: OutlinedButton(
                              onPressed: _completed.contains(index)
                                  ? null
                                  : () => _answer(index, option),
                              child: SizedBox(
                                  width: double.infinity,
                                  child: Text(lesson.options[option])),
                            ),
                          ),
                        if (_completed.contains(index))
                          const Text('Lesson complete',
                              style: TextStyle(
                                  color: AppTheme.primary,
                                  fontWeight: FontWeight.bold)),
                      ],
                    ]),
              ),
            );
          },
        ),
      );
}

class _CultureLesson {
  final String title, body, question;
  final List<String> options;
  final int correct;
  final String explanation;
  const _CultureLesson(this.title, this.body, this.question, this.options,
      this.correct, this.explanation);
}
