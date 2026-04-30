import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question_model.dart';
import '../../core/constants/app_constants.dart';

class QuestionRepository {
  final _firestore = FirebaseFirestore.instance;

  Future<List<QuestionModel>> getByCategory(String category) async {
    final snapshot = await _firestore
        .collection(AppConstants.questionsCollection)
        .where('category', isEqualTo: category)
        .limit(AppConstants.totalQuestions)
        .get();

    final list = snapshot.docs
        .map((doc) => QuestionModel.fromMap(doc.data(), doc.id))
        .toList();

    list.shuffle();
    return list;
  }
}
