import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../base/bloc/base_bloc/base_bloc.dart';
import 'practice_event.dart';
import 'practice_state.dart';

@injectable
class PracticeBloc extends BaseBloc<PracticeEvent, PracticeState> {
  PracticeBloc() : super(PracticeState()) {
    on<PracticeInitEvent>(_onInit);
    on<PracticeLevelChangedEvent>(_onLevelChanged);
    on<PracticeCategoryChangedEvent>(_onCategoryChanged);
    on<PracticeQuestionCountChangedEvent>(_onQuestionCountChanged);
    on<PracticeStartedEvent>(_onStarted);
  }

  FutureOr<void> _onInit(PracticeInitEvent event, Emitter<PracticeState> emit) {
    // Reset config to defaults on each page entry
    emit(PracticeState());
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
