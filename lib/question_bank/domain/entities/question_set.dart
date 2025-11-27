import 'question.dart';

class QuestionSet {
  final String id;
  final String name;
  final List<Question> questions;

  QuestionSet({
    required this.id,
    required this.name,
    required this.questions,
  });

  // ==== EQUALITY ====
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionSet &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          questions == other.questions;

  @override
  int get hashCode =>
      id.hashCode ^ name.hashCode ^ questions.hashCode;
}