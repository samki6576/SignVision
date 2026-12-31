import 'package:untitled3/models/skit_models.dart';

class DefaultSkitData {
  static List<SkitModel> getSkits() {
    return const [
      SkitModel(
        id: 'skit_greeting',
        title: 'Friendly Greeting Skit',
        description: 'Avatar greets user, sits down on stool, waves while sitting, then stands back up.',
        steps: [
          SkitStep(actionName: 'HI', label: 'Wave Hi & Smile', durationMs: 1400),
          SkitStep(actionName: 'SIT', label: 'Sit down on stool', durationMs: 1200),
          SkitStep(actionName: 'HI', label: 'Wave while seated', durationMs: 1400),
          SkitStep(actionName: 'STAND', label: 'Stand back up', durationMs: 1000),
        ],
      ),
      SkitModel(
        id: 'skit_help',
        title: 'Assistance & Thanks Skit',
        description: 'Avatar expresses concern, demonstrates Help gesture, then signs Thank You.',
        steps: [
          SkitStep(actionName: 'HELP', label: 'Sign "Help"', durationMs: 1500),
          SkitStep(actionName: 'THANK_YOU', label: 'Sign "Thank You"', durationMs: 1500),
          SkitStep(actionName: 'GOOD', label: 'Smile & Sign "Good"', durationMs: 1200),
        ],
      ),
      SkitModel(
        id: 'skit_intro',
        title: 'Self-Introduction Skit',
        description: 'Avatar introduces self: Hello -> Name -> Good.',
        steps: [
          SkitStep(actionName: 'HI', label: 'Say Hello', durationMs: 1400),
          SkitStep(actionName: 'NAME', label: 'Sign "Name"', durationMs: 1400),
          SkitStep(actionName: 'GOOD', label: 'Sign "Good"', durationMs: 1200),
        ],
      ),
    ];
  }
}
