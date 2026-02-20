import '../../../../base/bloc/base_bloc/base_state.dart';

/// A single practice question (mocked for now).
class PracticeQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;

  PracticeQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

enum PracticeSessionStatus { initial, answering, showingResult, finished }

class PracticeSessionState extends BaseState {
  final List<PracticeQuestion> questions;
  final int currentIndex;
  final int? selectedAnswerIndex;
  final PracticeSessionStatus status;
  final int correctCount;
  final bool isLoading;
  final String? errorMessage;
  final Map<int, int?> userAnswers;
  final Set<int> submittedIndices;

  PracticeSessionState({
    this.questions = const [],
    this.currentIndex = 0,
    this.selectedAnswerIndex,
    this.status = PracticeSessionStatus.initial,
    this.correctCount = 0,
    this.isLoading = false,
    this.errorMessage,
    this.userAnswers = const {},
    this.submittedIndices = const {},
  });

  PracticeQuestion? get currentQuestion =>
      questions.isNotEmpty && currentIndex < questions.length
          ? questions[currentIndex]
          : null;

  bool get isLastQuestion => currentIndex >= questions.length - 1;
  bool get isFirstQuestion => currentIndex <= 0;

  bool get isAnswerCorrect =>
      selectedAnswerIndex != null &&
      currentQuestion != null &&
      selectedAnswerIndex == currentQuestion!.correctIndex;

  PracticeSessionState copyWith({
    List<PracticeQuestion>? questions,
    int? currentIndex,
    int? selectedAnswerIndex,
    bool clearSelectedAnswer = false,
    PracticeSessionStatus? status,
    int? correctCount,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    Map<int, int?>? userAnswers,
    Set<int>? submittedIndices,
  }) {
    return PracticeSessionState(
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedAnswerIndex: clearSelectedAnswer
          ? null
          : (selectedAnswerIndex ?? this.selectedAnswerIndex),
      status: status ?? this.status,
      correctCount: correctCount ?? this.correctCount,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      userAnswers: userAnswers ?? this.userAnswers,
      submittedIndices: submittedIndices ?? this.submittedIndices,
    );
  }

  @override
  List<Object?> get props => [
        questions,
        currentIndex,
        selectedAnswerIndex,
        status,
        correctCount,
        isLoading,
        errorMessage,
        userAnswers,
        submittedIndices,
      ];
}
