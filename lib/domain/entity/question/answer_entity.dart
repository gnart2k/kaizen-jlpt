class AnswerEntity {
  final String id;
  final String content;
  final bool isCorrect;
  final int? position;

  AnswerEntity({
    required this.id,
    required this.content,
    required this.isCorrect,
    this.position,
  });
}
