import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../base/bloc/base_bloc/base_bloc.dart';
import 'practice_session_event.dart';
import 'practice_session_state.dart';

@injectable
class PracticeSessionBloc
    extends BaseBloc<PracticeSessionEvent, PracticeSessionState> {
  PracticeSessionBloc() : super(PracticeSessionState()) {
    on<PracticeSessionStartedEvent>(_onStarted);
    on<PracticeAnswerSelectedEvent>(_onAnswerSelected);
    on<PracticeAnswerSubmittedEvent>(_onAnswerSubmitted);
    on<PracticeNextQuestionEvent>(_onNextQuestion);
    on<PracticeSessionEndedEvent>(_onSessionEnded);
  }

  FutureOr<void> _onStarted(
      PracticeSessionStartedEvent event, Emitter<PracticeSessionState> emit) {
    emit(state.copyWith(isLoading: true));

    // Generate mock questions based on config.
    // TODO: Replace with real API call when backend is ready.
    final questions = _generateQuestions(
      level: event.level,
      category: event.category,
      count: event.questionCount,
    );

    emit(state.copyWith(
      questions: questions,
      currentIndex: 0,
      correctCount: 0,
      status: PracticeSessionStatus.answering,
      isLoading: false,
      clearSelectedAnswer: true,
    ));
  }

  FutureOr<void> _onAnswerSelected(
      PracticeAnswerSelectedEvent event, Emitter<PracticeSessionState> emit) {
    if (state.status != PracticeSessionStatus.answering) return null;
    emit(state.copyWith(selectedAnswerIndex: event.answerIndex));
  }

  FutureOr<void> _onAnswerSubmitted(
      PracticeAnswerSubmittedEvent event, Emitter<PracticeSessionState> emit) {
    if (state.selectedAnswerIndex == null) return null;
    final newCorrectCount =
        state.correctCount + (state.isAnswerCorrect ? 1 : 0);
    emit(state.copyWith(
      status: PracticeSessionStatus.showingResult,
      correctCount: newCorrectCount,
    ));
  }

  FutureOr<void> _onNextQuestion(
      PracticeNextQuestionEvent event, Emitter<PracticeSessionState> emit) {
    if (state.isLastQuestion) {
      emit(state.copyWith(status: PracticeSessionStatus.finished));
    } else {
      emit(state.copyWith(
        currentIndex: state.currentIndex + 1,
        status: PracticeSessionStatus.answering,
        clearSelectedAnswer: true,
      ));
    }
  }

  FutureOr<void> _onSessionEnded(
      PracticeSessionEndedEvent event, Emitter<PracticeSessionState> emit) {
    emit(state.copyWith(status: PracticeSessionStatus.finished));
  }

  /// Generates mock questions. Replace with real data source later.
  List<PracticeQuestion> _generateQuestions({
    required String level,
    required String category,
    required int count,
  }) {
    // Generate questions matching the question count
    return List.generate(count, (i) {
      return PracticeQuestion(
        question: '[$level • $category] Question ${i + 1}: What is the meaning of「勉強」?',
        options: ['Study', 'Eat', 'Sleep', 'Run'],
        correctIndex: 0,
      );
    });
  }
}
