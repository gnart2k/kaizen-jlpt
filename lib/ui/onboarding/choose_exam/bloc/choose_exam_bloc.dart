import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../base/bloc/base_bloc/base_bloc.dart';
import '../../../../base/constants/app_constants.dart';
import '../../../../base/helper/result.dart';
import '../../../../domain/use_case/user/fetch_language_exams_use_case.dart';
import '../../../../domain/use_case/user/update_exam_use_case.dart';
import 'choose_exam_event.dart';
import 'choose_exam_state.dart';

@injectable
class ChooseExamBloc extends BaseBloc<ChooseExamEvent, ChooseExamState> {
  final UpdateExamUseCase _updateExamUseCase;
  final FetchLanguageExamsUseCase _fetchLanguageExamsUseCase;

  ChooseExamBloc(
    this._updateExamUseCase,
    this._fetchLanguageExamsUseCase,
  ) : super(ChooseExamState()) {
    on<ChooseExamInitEvent>(_onInit);
    on<ChooseExamChangedEvent>(_onExamChanged);
    on<ChooseExamSubmittedEvent>(_onSubmitted);
  }

  Future<void> _onInit(ChooseExamInitEvent event, Emitter<ChooseExamState> emit) async {
    await runAction(
      onAction: () async {
        emit(state.copyWith(isLoading: true, error: null));
        // Matched with database case
        final result = await _fetchLanguageExamsUseCase.invoke(AppConstants.defaultLanguageCode);

        result.when(
          ok: (exams) {
            print('exams: $exams');
            emit(state.copyWith(isLoading: false, exams: exams));
          },
          failure: (error) {
            emit(state.copyWith(isLoading: false, error: error));
          },
        );
      },
    );
  }

  void _onExamChanged(ChooseExamChangedEvent event, Emitter<ChooseExamState> emit) {
    emit(state.copyWith(selectedExam: event.exam, error: null));
  }

  Future<void> _onSubmitted(ChooseExamSubmittedEvent event, Emitter<ChooseExamState> emit) async {
    if (state.selectedExam.isEmpty) return;

    await runAction(
      onAction: () async {
        emit(state.copyWith(isLoading: true, error: null));
        final result = await _updateExamUseCase.invoke(state.selectedExam);

        if (result.isSuccessful) {
          emit(state.copyWith(isLoading: false, isSuccess: true));
        } else {
          final error = (result as Failure).error;
          emit(state.copyWith(isLoading: false, error: error));
        }
      },
      onError: (error) {
        emit(state.copyWith(isLoading: false, error: error));
      },
    );
  }
}
