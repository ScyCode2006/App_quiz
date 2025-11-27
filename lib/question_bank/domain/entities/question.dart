class Question {
  final String id;
  final String text;
  final List<String> choices;
  final int correctIndex;

  Question({
    required this.id,
    required this.text,
    required this.choices,
    required this.correctIndex,
  });

  // ==== EQUALITY ====
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Question &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          text == other.text &&
          choices == other.choices &&
          correctIndex == other.correctIndex;

  @override
  int get hashCode =>
      id.hashCode ^ text.hashCode ^ choices.hashCode ^ correctIndex.hashCode;
}