import 'package:flutter_bloc_template/domain/entity/user/language_exam_entity.dart';
import '../../../../base/bloc/base_bloc/base_state.dart';

class ChooseExamState extends BaseState {
  final List<LanguageExamEntity> exams;
  final String selectedExam;
  final bool isLoading;
  final bool isSuccess;
  final Object? error;

  ChooseExamState({
    this.exams = const [],
    this.selectedExam = '',
    this.isLoading = false,
    this.isSuccess = false,
    this.error,
  });

  ChooseExamState copyWith({
    List<LanguageExamEntity>? exams,
    String? selectedExam,
    bool? isLoading,
    bool? isSuccess,
    Object? error,
  }) {
    return ChooseExamState(
      exams: exams ?? this.exams,
      selectedExam: selectedExam ?? this.selectedExam,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [exams, selectedExam, isLoading, isSuccess, error];
}
