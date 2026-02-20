import '../../../../base/bloc/base_bloc/base_event.dart';

abstract class PracticeSessionEvent extends BaseEvent {}

class PracticeSessionStartedEvent extends PracticeSessionEvent {
  final String level;
  final String category;
  final int questionCount;
  PracticeSessionStartedEvent({
    required this.level,
    required this.category,
    required this.questionCount,
  });

  @override
  List<Object?> get props => [level, category, questionCount];
}

class PracticeAnswerSelectedEvent extends PracticeSessionEvent {
  final int answerIndex;
  PracticeAnswerSelectedEvent(this.answerIndex);

  @override
  List<Object?> get props => [answerIndex];
}

class PracticeAnswerSubmittedEvent extends PracticeSessionEvent {
  @override
  List<Object?> get props => [];
}

class PracticeNextQuestionEvent extends PracticeSessionEvent {
  @override
  List<Object?> get props => [];
}

class PracticePreviousQuestionEvent extends PracticeSessionEvent {
  @override
  List<Object?> get props => [];
}

class PracticeSessionEndedEvent extends PracticeSessionEvent {
  @override
  List<Object?> get props => [];
}
