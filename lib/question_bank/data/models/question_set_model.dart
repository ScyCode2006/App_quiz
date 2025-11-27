import 'package:hive/hive.dart';
import 'question_model.dart';

class QuestionSetModel extends HiveObject {
  String id;
  String name;
  List<QuestionModel> questions;

  QuestionSetModel({
    required this.id,
    required this.name,
    required this.questions,
  });

  // ==== EQUALITY ====
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionSetModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          questions == other.questions;

  @override
  int get hashCode =>
      id.hashCode ^ name.hashCode ^ questions.hashCode;
}