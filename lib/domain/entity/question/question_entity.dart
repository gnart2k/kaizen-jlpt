import 'answer_entity.dart';

class QuestionEntity {
  final String id;
  final String? body;
  final List<AnswerEntity> answers;

  QuestionEntity({
    required this.id,
    this.body,
    this.answers = const [],
  });
}
