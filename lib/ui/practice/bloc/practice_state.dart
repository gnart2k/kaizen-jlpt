import '../../../../base/bloc/base_bloc/base_state.dart';
import '../../../../domain/entity/exam/exam_category_entity.dart';
import '../../../../domain/entity/exam/exam_level_entity.dart';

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
    this.levels = const [],
    this.categories = const [],
    this.isLoading = false,
    this.error,
  });

  final List<ExamLevelEntity> levels;
  final List<ExamCategoryEntity> categories;

  PracticeState copyWith({
    int? questionCount,
    String? selectedLevel,
    String? selectedCategory,
    List<ExamLevelEntity>? levels,
    List<ExamCategoryEntity>? categories,
    bool? isLoading,
    Object? error,
  }) {
    return PracticeState(
      questionCount: questionCount ?? this.questionCount,
      selectedLevel: selectedLevel ?? this.selectedLevel,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      levels: levels ?? this.levels,
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  bool get isConfigValid =>
      selectedLevel.isNotEmpty && selectedCategory.isNotEmpty && questionCount > 0;

  @override
  List<Object?> get props =>
      [questionCount, selectedLevel, selectedCategory, levels, categories, isLoading, error];
}
