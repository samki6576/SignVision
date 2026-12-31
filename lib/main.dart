import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/core/appwrite_config.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/screens/auth/splash_screen.dart';
import 'package:untitled3/screens/auth/onboarding_screen.dart';
import 'package:untitled3/screens/auth/welcome_screen.dart';
import 'package:untitled3/screens/auth/login_screen.dart';
import 'package:untitled3/screens/auth/signup_screen.dart';
import 'package:untitled3/screens/auth/verify_email_screen.dart';
import 'package:untitled3/screens/auth/goal_selection_screen.dart';
import 'package:untitled3/screens/auth/skill_quiz_screen.dart';
import 'package:untitled3/screens/main_scaffold.dart';
import 'package:untitled3/screens/dashboard_screen.dart';
import 'package:untitled3/screens/translator_screen.dart';
import 'package:untitled3/screens/dictionary_screen.dart';
import 'package:untitled3/screens/skit_theater_screen.dart';
import 'package:untitled3/screens/practice_screen.dart';
import 'package:untitled3/screens/evaluation_screen.dart';
import 'package:untitled3/screens/settings_screen.dart';
import 'package:untitled3/screens/learn/module_detail_screen.dart';
import 'package:untitled3/screens/learn/curriculum_map_screen.dart';
import 'package:untitled3/screens/learn/letter_detail_screen.dart';
import 'package:untitled3/screens/learn/lesson_complete_screen.dart';
import 'package:untitled3/screens/learn/avatar_skit_screen.dart';
import 'package:untitled3/screens/practice/practice_hub_screen.dart';
import 'package:untitled3/screens/practice/tracing_practice_screen.dart';
import 'package:untitled3/screens/practice/tracing_result_screen.dart';
import 'package:untitled3/screens/progress/progress_overview_screen.dart';
import 'package:untitled3/screens/progress/achievements_screen.dart';
import 'package:untitled3/screens/profile/edit_profile_screen.dart';
import 'package:untitled3/screens/profile/settings_screen.dart' as profile_settings;
import 'package:untitled3/screens/profile/account_security_screen.dart';
import 'package:untitled3/screens/system/offline_banner_screen.dart';
import 'package:untitled3/screens/system/error_screen.dart';
import 'package:untitled3/screens/system/maintenance_screen.dart';
import 'package:untitled3/screens/system/permission_request_screen.dart';
import 'package:untitled3/screens/culture/culture_lessons_screen.dart';
import 'package:untitled3/screens/practice/gesture_game_screen.dart';
import 'package:untitled3/screens/social/sign_off_screen.dart';
import 'package:untitled3/services/progress_service.dart';
import 'package:untitled3/services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppwriteConfig();
  await StorageService().init();
  await ProgressService().initialize();
  runApp(const SignVisionApp());
}

class SignVisionApp extends StatelessWidget {
  const SignVisionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sign Vision',
      theme: SignVisionTheme.theme,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.onboarding: (context) => const OnboardingScreen(),
        AppRoutes.welcome: (context) => const WelcomeScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.signup: (context) => const SignUpScreen(),
        AppRoutes.verifyEmail: (context) => const VerifyEmailScreen(),
        AppRoutes.goalSelection: (context) => const GoalSelectionScreen(),
        AppRoutes.skillQuiz: (context) => const SkillQuizScreen(),
        AppRoutes.mainScaffold: (context) => const MainScaffold(),
        AppRoutes.dashboardScreen: (context) => const DashboardScreen(),
        AppRoutes.translatorScreen: (context) => const TranslatorScreen(),
        AppRoutes.dictionaryScreen: (context) => const DictionaryScreen(),
        AppRoutes.skitTheaterScreen: (context) => const SkitTheaterScreen(),
        AppRoutes.practiceScreen: (context) => const PracticeScreen(),
        AppRoutes.evaluationScreen: (context) => const EvaluationScreen(),
        AppRoutes.settingsScreen: (context) => const SettingsScreen(),
        AppRoutes.curriculumMap: (context) => CurriculumMapScreen(),
        AppRoutes.moduleDetail: (context) => const ModuleDetailScreen(),
        AppRoutes.letterDetail: (context) => const LetterDetailScreen(),
        AppRoutes.lessonComplete: (context) => const LessonCompleteScreen(),
        AppRoutes.avatarSkit: (context) => const AvatarSkitScreen(),
        AppRoutes.practiceHub: (context) => const PracticeHubScreen(),
        AppRoutes.tracingPractice: (context) => const TracingPracticeScreen(),
        AppRoutes.tracingResult: (context) => const TracingResultScreen(),
        AppRoutes.progressOverview: (context) => const ProgressOverviewScreen(),
        AppRoutes.achievements: (context) => const AchievementsScreen(),
        AppRoutes.editProfile: (context) => const EditProfileScreen(),
        AppRoutes.settings: (context) => const profile_settings.SettingsScreen(),
        AppRoutes.accountSecurity: (context) => const AccountSecurityScreen(),
        AppRoutes.offline: (context) => const OfflineBannerScreen(),
        AppRoutes.error: (context) => const ErrorScreen(),
        AppRoutes.maintenance: (context) => const MaintenanceScreen(),
        AppRoutes.permission: (context) => const PermissionRequestScreen(),
        AppRoutes.culture: (context) => const CultureLessonsScreen(),
        AppRoutes.gestureGame: (context) => const GestureGameScreen(),
        AppRoutes.signOff: (context) => const SignOffScreen(),
      },
    );
  }
}
