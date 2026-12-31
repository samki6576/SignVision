import 'package:appwrite/appwrite.dart';
import 'package:flutter/foundation.dart';
import 'package:untitled3/config/appwrite_config.dart';
import 'package:untitled3/data/default_quiz_data.dart';
import 'package:untitled3/data/default_sign_data.dart';
import 'package:untitled3/data/default_skit_data.dart';
import 'package:untitled3/models/quiz_models.dart';
import 'package:untitled3/models/sign_models.dart';
import 'package:untitled3/models/skit_models.dart';

enum AppwriteStatus { connected, syncing, offlineFallback }

class AppwriteService extends ChangeNotifier {
  static final AppwriteService _instance = AppwriteService._internal();
  factory AppwriteService() => _instance;

  late Client client;
  late Databases databases;
  late Account account;

  AppwriteStatus status = AppwriteStatus.offlineFallback;
  String? lastErrorMessage;

  AppwriteService._internal() {
    client = Client()
        .setEndpoint(AppwriteConfig.endpoint)
        .setProject(AppwriteConfig.projectId)
        .setSelfSigned(status: true);

    databases = Databases(client);
    account = Account(client);
    checkConnection();
  }

  Future<void> checkConnection() async {
    try {
      status = AppwriteStatus.syncing;
      notifyListeners();

      await account.get().timeout(const Duration(seconds: 4));
      status = AppwriteStatus.connected;
      lastErrorMessage = null;
    } on AppwriteException catch (e) {
      // Appwrite server responded (401 Unauthorized or 400 means cloud server is ONLINE!)
      if (e.code == 401 || e.code == 400 || (e.message?.isNotEmpty ?? false)) {
        status = AppwriteStatus.connected;
        lastErrorMessage = null;
      } else {
        status = AppwriteStatus.offlineFallback;
        lastErrorMessage = e.message;
      }
    } catch (e) {
      status = AppwriteStatus.offlineFallback;
      lastErrorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<List<SignModel>> fetchSigns() async {
    try {
      if (status != AppwriteStatus.connected) throw Exception('Offline Mode');
      final res = await databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.signsCollectionId,
      );
      if (res.documents.isEmpty) return DefaultSignData.getSigns().values.toList();
      return DefaultSignData.getSigns().values.toList();
    } catch (_) {
      return DefaultSignData.getSigns().values.toList();
    }
  }

  Future<List<SkitModel>> fetchSkits() async {
    try {
      if (status != AppwriteStatus.connected) throw Exception('Offline Mode');
      final res = await databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.skitsCollectionId,
      );
      if (res.documents.isEmpty) return DefaultSkitData.getSkits();
      return DefaultSkitData.getSkits();
    } catch (_) {
      return DefaultSkitData.getSkits();
    }
  }

  Future<List<QuizQuestion>> fetchQuizQuestions() async {
    try {
      if (status != AppwriteStatus.connected) throw Exception('Offline Mode');
      final res = await databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.quizCollectionId,
      );
      if (res.documents.isEmpty) return DefaultQuizData.getQuizQuestions();
      return res.documents.map((d) => QuizQuestion.fromJson(d.data)).toList();
    } catch (_) {
      return DefaultQuizData.getQuizQuestions();
    }
  }

  Future<void> saveEvaluation(EvaluationRecord record) async {
    try {
      if (status == AppwriteStatus.connected) {
        await databases.createDocument(
          databaseId: AppwriteConfig.databaseId,
          collectionId: AppwriteConfig.evaluationsCollectionId,
          documentId: ID.unique(),
          data: record.toJson(),
        );
      }
    } catch (_) {}
  }

  Future<List<EvaluationRecord>> fetchEvaluations() async {
    try {
      if (status != AppwriteStatus.connected) throw Exception('Offline Mode');
      final res = await databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.evaluationsCollectionId,
      );
      return res.documents.map((d) => EvaluationRecord.fromJson(d.data)).toList();
    } catch (_) {
      return [];
    }
  }
}
