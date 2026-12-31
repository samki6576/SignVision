import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled3/models/practice_model.dart';

/// Local-first progress store. All learning remains available without a network.
class ProgressService {
  static final ProgressService _instance = ProgressService._internal();
  factory ProgressService() => _instance;

  int currentStreak = 0;
  int currentXp = 0;
  int dailyXpGoal = 50;
  int todayXpEarned = 0;
  int completedSessions = 0;
  final Set<String> completedCultureLessons = {};
  final Set<String> practiceDates = {};
  String _lastPracticeDate = '';

  ProgressService._internal();

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    currentXp = prefs.getInt('progress.xp') ?? 0;
    currentStreak = prefs.getInt('progress.streak') ?? 0;
    completedSessions = prefs.getInt('progress.sessions') ?? 0;
    dailyXpGoal = prefs.getInt('progress.goal') ?? 50;
    completedCultureLessons
      ..clear()
      ..addAll(prefs.getStringList('culture.completed') ?? const []);
    practiceDates
      ..clear()
      ..addAll(prefs.getStringList('progress.practiceDates') ?? const []);
    _lastPracticeDate = prefs.getString('progress.lastPractice') ?? '';
    final today = _dateKey(DateTime.now());
    todayXpEarned = prefs.getString('progress.today') == today
        ? prefs.getInt('progress.todayXp') ?? 0
        : 0;
  }

  List<BadgeModel> getBadges() => [
        BadgeModel(
            id: 'first',
            title: 'First Sign',
            description: 'Complete your first practice session.',
            iconName: 'star',
            isUnlocked: completedSessions > 0),
        BadgeModel(
            id: 'streak5',
            title: '5-Day Streak',
            description: 'Practice on five consecutive days.',
            iconName: 'local_fire_department',
            isUnlocked: currentStreak >= 5),
        BadgeModel(
            id: 'master',
            title: 'Practice Regular',
            description: 'Complete ten practice sessions.',
            iconName: 'touch_app',
            isUnlocked: completedSessions >= 10),
        BadgeModel(
            id: 'xp500',
            title: 'XP Collector',
            description: 'Earn 500 XP.',
            iconName: 'emoji_events',
            isUnlocked: currentXp >= 500),
        BadgeModel(
            id: 'xp1000',
            title: 'Sign Star',
            description: 'Earn 1,000 XP.',
            iconName: 'bolt',
            isUnlocked: currentXp >= 1000),
      ];

  Future<void> addXp(int xp) async {
    if (xp <= 0) return;
    currentXp += xp;
    final today = _dateKey(DateTime.now());
    if (_lastPracticeDate != today) {
      final yesterday =
          _dateKey(DateTime.now().subtract(const Duration(days: 1)));
      currentStreak = _lastPracticeDate == yesterday ? currentStreak + 1 : 1;
      _lastPracticeDate = today;
      todayXpEarned = 0;
    }
    todayXpEarned += xp;
    completedSessions++;
    practiceDates.add(today);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('progress.xp', currentXp);
    await prefs.setInt('progress.streak', currentStreak);
    await prefs.setInt('progress.sessions', completedSessions);
    await prefs.setInt('progress.todayXp', todayXpEarned);
    await prefs.setString('progress.today', today);
    await prefs.setString('progress.lastPractice', _lastPracticeDate);
    await prefs.setStringList('progress.practiceDates', practiceDates.toList());
  }

  Future<void> completeCultureLesson(String lessonId) async {
    if (!completedCultureLessons.add(lessonId)) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        'culture.completed', completedCultureLessons.toList());
  }

  Future<void> setDailyGoal(int xp) async {
    dailyXpGoal = xp;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('progress.goal', xp);
  }

  static String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}
