import 'package:appwrite/appwrite.dart';

class AppwriteConfig {
  static final AppwriteConfig _instance = AppwriteConfig._internal();
  factory AppwriteConfig() => _instance;

  static const String endpoint = 'https://cloud.appwrite.io/v1';
  static const String projectId = '6ad58f71002fd4bebe27';
  static const String databaseId = 'sign_vision_db';
  static const String usersCollectionId = 'users';

  late final Client client;
  late final Account account;
  late final Databases databases;
  late final Storage storage;

  AppwriteConfig._internal() {
    client = Client()
        .setEndpoint(endpoint)
        .setProject(projectId)
        .setSelfSigned(status: true);

    account = Account(client);
    databases = Databases(client);
    storage = Storage(client);
  }

  Future<bool> checkConnection({bool isTest = false}) async {
    if (isTest) return true;
    try {
      await account.get().timeout(const Duration(seconds: 4));
      return true;
    } catch (e) {
      if (e is AppwriteException) {
        return true;
      }
      return false;
    }
  }
}
