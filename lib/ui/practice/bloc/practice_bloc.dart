import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_bloc_template/base/helper/result.dart';
import 'package:flutter_bloc_template/domain/entity/exam/exam_category_entity.dart';
import 'package:flutter_bloc_template/domain/entity/exam/exam_level_entity.dart';
import 'package:flutter_bloc_template/domain/repo/exam_repo.dart';
import 'package:flutter_bloc_template/domain/repo/user_repo.dart';

import '../../../base/bloc/base_bloc/base_bloc.dart';
import 'practice_event.dart';
import 'practice_state.dart';

@injectable
class PracticeBloc extends BaseBloc<PracticeEvent, PracticeState> {
  final ExamRepo _examRepo;
  final UserRepo _userRepo;

  PracticeBloc(this._examRepo, this._userRepo) : super(PracticeState()) {
    on<PracticeInitEvent>(_onInit);
    on<PracticeLevelChangedEvent>(_onLevelChanged);
    on<PracticeCategoryChangedEvent>(_onCategoryChanged);
    on<PracticeQuestionCountChangedEvent>(_onQuestionCountChanged);
    on<PracticeStartedEvent>(_onStarted);
  }

  FutureOr<void> _onInit(PracticeInitEvent event, Emitter<PracticeState> emit) async {
    // Reset config to defaults on each page entry
    emit(PracticeState(isLoading: true));

    final examRes = await _userRepo.fetchCurrentExam();
    
    if (examRes is! Ok<String?>) {
        emit(state.copyWith(isLoading: false, error: (examRes as Failure).error));
        return;
    }
    
    final examId = examRes.data;
    if (examId == null) {
        emit(state.copyWith(isLoading: false, error: Exception('No exam selected')));
        return;
    }

    // Fetch levels and categories in parallel
    final results = await Future.wait([
      _examRepo.fetchLevels(examId),
      _examRepo.fetchCategories(examId),
    ]);

    final levelsRes = results[0] as Result<List<ExamLevelEntity>>;
    final categoriesRes = results[1] as Result<List<ExamCategoryEntity>>;

    final levels = (levelsRes is Ok<List<ExamLevelEntity>>) 
        ? levelsRes.data ?? const [] 
        : const <ExamLevelEntity>[];
        
    final categories = (categoriesRes is Ok<List<ExamCategoryEntity>>) 
        ? categoriesRes.data ?? const [] 
        : const <ExamCategoryEntity>[];

    emit(state.copyWith(
      isLoading: false,
      levels: levels,
      categories: categories,
    ));
  }

  FutureOr<void> _onLevelChanged(
      PracticeLevelChangedEvent event, Emitter<PracticeState> emit) {
    emit(state.copyWith(selectedLevel: event.level, error: null));
  }

  FutureOr<void> _onCategoryChanged(
      PracticeCategoryChangedEvent event, Emitter<PracticeState> emit) {
    emit(state.copyWith(selectedCategory: event.category, error: null));
  }

  FutureOr<void> _onQuestionCountChanged(
      PracticeQuestionCountChangedEvent event, Emitter<PracticeState> emit) {
    emit(state.copyWith(questionCount: event.count, error: null));
  }

  FutureOr<void> _onStarted(
      PracticeStartedEvent event, Emitter<PracticeState> emit) {
    if (!state.isConfigValid) return null;
    emit(state.copyWith(isLoading: false));
  }
}
