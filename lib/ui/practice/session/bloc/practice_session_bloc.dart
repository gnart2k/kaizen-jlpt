import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_bloc_template/base/helper/result.dart';
import 'package:flutter_bloc_template/domain/entity/question/question_entity.dart';
import 'package:flutter_bloc_template/domain/repo/question_repo.dart';

import '../../../../base/bloc/base_bloc/base_bloc.dart';
import 'practice_session_event.dart';
import 'practice_session_state.dart';

@injectable
class PracticeSessionBloc
    extends BaseBloc<PracticeSessionEvent, PracticeSessionState> {
  final QuestionRepo _questionRepo;

  PracticeSessionBloc(this._questionRepo) : super(PracticeSessionState()) {
    on<PracticeSessionStartedEvent>(_onStarted);
    on<PracticeAnswerSelectedEvent>(_onAnswerSelected);
    on<PracticeAnswerSubmittedEvent>(_onAnswerSubmitted);
    on<PracticeNextQuestionEvent>(_onNextQuestion);
    on<PracticePreviousQuestionEvent>(_onPreviousQuestion);
    on<PracticeSessionEndedEvent>(_onSessionEnded);
  }

  FutureOr<void> _onStarted(PracticeSessionStartedEvent event,
      Emitter<PracticeSessionState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await _questionRepo.fetchQuestions(
      levelId: event.level,
      categoryId: event.category,
      limit: event.questionCount,
    );

    if (result is! Ok<List<QuestionEntity>>) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load questions. Please try again.',
      ));
      return;
    }

    final entities = result.data ?? [];

    if (entities.isEmpty) {
      emit(state.copyWith(
        isLoading: false,
        questions: [],
        errorMessage: null,
      ));
      return;
    }

    final questions = entities
        .map((q) {
          final options = q.answers.map((a) => a.content).toList();
          final correctIndex = q.answers.indexWhere((a) => a.isCorrect);

          return PracticeQuestion(
            id: q.id,
            question: q.body ?? '',
            options: options,
            correctIndex: correctIndex == -1 ? 0 : correctIndex,
          );
        })
        .where((q) => q.question.isNotEmpty && q.options.isNotEmpty)
        .toList();

    emit(state.copyWith(
      questions: questions,
      currentIndex: 0,
      correctCount: 0,
      status: PracticeSessionStatus.answering,
      isLoading: false,
      clearSelectedAnswer: true,
      userAnswers: {},
      submittedIndices: {},
    ));
  }

  FutureOr<void> _onAnswerSelected(
      PracticeAnswerSelectedEvent event, Emitter<PracticeSessionState> emit) {
    if (state.submittedIndices.contains(state.currentIndex)) return null;
    
    final newUserAnswers = Map<int, int?>.from(state.userAnswers);
    newUserAnswers[state.currentIndex] = event.answerIndex;

    emit(state.copyWith(
      selectedAnswerIndex: event.answerIndex,
      userAnswers: newUserAnswers,
    ));
  }

  FutureOr<void> _onAnswerSubmitted(
      PracticeAnswerSubmittedEvent event, Emitter<PracticeSessionState> emit) {
    if (state.selectedAnswerIndex == null) return null;
    if (state.submittedIndices.contains(state.currentIndex)) return null;

    final newSubmittedIndices = Set<int>.from(state.submittedIndices);
    newSubmittedIndices.add(state.currentIndex);

    final newCorrectCount =
        state.correctCount + (state.isAnswerCorrect ? 1 : 0);
        
    emit(state.copyWith(
      status: PracticeSessionStatus.showingResult,
      correctCount: newCorrectCount,
      submittedIndices: newSubmittedIndices,
    ));
  }

  FutureOr<void> _onNextQuestion(
      PracticeNextQuestionEvent event, Emitter<PracticeSessionState> emit) {
    if (state.isLastQuestion) {
      emit(state.copyWith(status: PracticeSessionStatus.finished));
    } else {
      final nextIndex = state.currentIndex + 1;
      final isSubmitted = state.submittedIndices.contains(nextIndex);
      final savedAnswer = state.userAnswers[nextIndex];

      emit(state.copyWith(
        currentIndex: nextIndex,
        status: isSubmitted
            ? PracticeSessionStatus.showingResult
            : PracticeSessionStatus.answering,
        selectedAnswerIndex: savedAnswer,
        clearSelectedAnswer: savedAnswer == null,
      ));
    }
  }

  FutureOr<void> _onPreviousQuestion(
      PracticePreviousQuestionEvent event, Emitter<PracticeSessionState> emit) {
    if (state.isFirstQuestion) return null;

    final prevIndex = state.currentIndex - 1;
    final isSubmitted = state.submittedIndices.contains(prevIndex);
    final savedAnswer = state.userAnswers[prevIndex];

    emit(state.copyWith(
      currentIndex: prevIndex,
      status: isSubmitted
          ? PracticeSessionStatus.showingResult
          : PracticeSessionStatus.answering,
      selectedAnswerIndex: savedAnswer,
      clearSelectedAnswer: savedAnswer == null,
    ));
  }

  FutureOr<void> _onSessionEnded(
      PracticeSessionEndedEvent event, Emitter<PracticeSessionState> emit) {
    emit(state.copyWith(status: PracticeSessionStatus.finished));
  }
}
