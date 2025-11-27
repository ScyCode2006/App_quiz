import 'package:hive_flutter/hive_flutter.dart';
import '../models/question_set_model.dart';
import '../models/question_model.dart';
import 'question_local_datasource.dart';

class QuestionLocalDataSourceImpl implements QuestionLocalDataSource {
  final Box<QuestionSetModel> box;

  QuestionLocalDataSourceImpl(this.box);

  @override
  Future<List<QuestionSetModel>> getAllSets() async {
    return box.values.toList();
  }

  @override
  Future<QuestionSetModel> createSet(QuestionSetModel set) async {
    await box.put(set.id, set);
    return set;
  }

  @override
  Future<bool> deleteSet(String id) async {
    await box.delete(id);
    return true;
  }

  @override
  Future<QuestionModel> addQuestion(String setId, QuestionModel question) async {
    final set = box.get(setId);
    if (set == null) throw Exception("Set not found");

    set.questions.add(question);
    await set.save();

    return question;
  }

  @override
  Future<bool> deleteQuestion(String setId, String questionId) async {
    final set = box.get(setId);
    if (set == null) throw Exception("Set not found");

    set.questions.removeWhere((q) => q.id == questionId);
    await set.save();

    return true;
  }
}