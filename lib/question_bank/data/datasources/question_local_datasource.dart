import '../models/question_model.dart';
import '../models/question_set_model.dart';

abstract class QuestionLocalDataSource {
  Future<List<QuestionSetModel>> getAllSets();
  Future<QuestionSetModel> createSet(QuestionSetModel set);
  Future<bool> deleteSet(String id);
  Future<QuestionModel> addQuestion(String setId, QuestionModel question);
  Future<bool> deleteQuestion(String setId, String questionId);
}