import '../../../../base/bloc/base_bloc/base_state.dart';

class PracticeState extends BaseState {
  final int questionCount;
  final String selectedLevel;
  final String selectedCategory;
  final bool isLoading;
  final Object? error;

  PracticeState({
    this.questionCount = 10,
    this.selectedLevel = '',
    this.selectedCategory = '',
    this.isLoading = false,
    this.error,
  });

  PracticeState copyWith({
    int? questionCount,
    String? selectedLevel,
    String? selectedCategory,
    bool? isLoading,
    Object? error,
  }) {
    return PracticeState(
      questionCount: questionCount ?? this.questionCount,
      selectedLevel: selectedLevel ?? this.selectedLevel,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  bool get isConfigValid =>
      selectedLevel.isNotEmpty && selectedCategory.isNotEmpty && questionCount > 0;

  @override
  List<Object?> get props =>
      [questionCount, selectedLevel, selectedCategory, isLoading, error];
}
