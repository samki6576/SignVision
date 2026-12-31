import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;

  SharedPreferences? _prefs;

  StorageService._internal();

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  int getPreTestScore() => _prefs?.getInt('pre_test_score') ?? 4;
  Future<void> setPreTestScore(int val) async => await _prefs?.setInt('pre_test_score', val);

  int getPostTestScore() => _prefs?.getInt('post_test_score') ?? 9;
  Future<void> setPostTestScore(int val) async => await _prefs?.setInt('post_test_score', val);

  int getBestQuizScore() => _prefs?.getInt('best_quiz_score') ?? 90;
  Future<void> setBestQuizScore(int val) async => await _prefs?.setInt('best_quiz_score', val);

  double getLastSusScore() => _prefs?.getDouble('last_sus_score') ?? 87.5;
  Future<void> setLastSusScore(double val) async => await _prefs?.setDouble('last_sus_score', val);

  int getLearnedLettersCount() => _prefs?.getInt('learned_letters_count') ?? 18;
  Future<void> setLearnedLettersCount(int val) async => await _prefs?.setInt('learned_letters_count', val);

  bool getSlowMode() => _prefs?.getBool('slow_mode') ?? false;
  Future<void> setSlowMode(bool val) async => await _prefs?.setBool('slow_mode', val);

  bool getMirrorHand() => _prefs?.getBool('mirror_hand') ?? false;
  Future<void> setMirrorHand(bool val) async => await _prefs?.setBool('mirror_hand', val);

  double getPlaybackSpeed() => _prefs?.getDouble('playback_speed') ?? 1.0;
  Future<void> setPlaybackSpeed(double val) async => await _prefs?.setDouble('playback_speed', val);

  bool getAmbientBg() => _prefs?.getBool('ambient_bg') ?? true;
  Future<void> setAmbientBg(bool val) async => await _prefs?.setBool('ambient_bg', val);
}
