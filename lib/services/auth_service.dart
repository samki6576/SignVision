import 'package:appwrite/appwrite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled3/core/appwrite_config.dart';
import 'package:untitled3/models/user_model.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;

  final AppwriteConfig _appwriteConfig = AppwriteConfig();
  UserModel? currentUser;

  AuthService._internal();

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('auth.guest') == true) return true;
    final user = await getCurrentUser();
    return user != null;
  }

  Future<UserModel?> getCurrentUser() async {
    try {
      final user = await _appwriteConfig.account
          .get()
          .timeout(const Duration(seconds: 4));
      currentUser = UserModel(
        id: user.$id,
        name: user.name,
        email: user.email,
      );
      return currentUser;
    } catch (_) {
      return currentUser;
    }
  }

  Future<void> continueAsGuest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('auth.guest', true);
  }

  /// Register new user account in Appwrite
  Future<String?> register(String name, String email, String password) async {
    try {
      await _appwriteConfig.account.create(
        userId: ID.unique(),
        email: email,
        password: password,
        name: name,
      );
      final loginError = await login(email, password);
      return loginError;
    } on AppwriteException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  /// Login with email & password session
  Future<String?> login(String email, String password) async {
    try {
      await _appwriteConfig.account.createEmailPasswordSession(
        email: email,
        password: password,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth.guest');
      await getCurrentUser();
      return null;
    } on AppwriteException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  /// Signup convenience method
  Future<UserModel?> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    final error = await register(name, email, password);
    return error == null ? currentUser : null;
  }

  Future<void> logout() async {
    try {
      await _appwriteConfig.account.deleteSession(sessionId: 'current');
    } catch (_) {}
    currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth.guest');
  }

  Future<void> updateGoal(String goal) async {
    if (currentUser != null) {
      currentUser = UserModel(
        id: currentUser!.id,
        name: currentUser!.name,
        email: currentUser!.email,
        streakDays: currentUser!.streakDays,
        totalXp: currentUser!.totalXp,
        goal: goal,
        currentModuleId: currentUser!.currentModuleId,
        avatarUrl: currentUser!.avatarUrl,
      );
    }
  }
}
