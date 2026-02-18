import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_template/base/bloc/base_bloc/base_bloc.dart';
import 'package:flutter_bloc_template/base/helper/duration_provider.dart';
import 'package:flutter_bloc_template/ui/login/bloc/login_event.dart';
import 'package:flutter_bloc_template/ui/login/bloc/login_state.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@injectable
class LoginBloc extends BaseBloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState()) {
    on<LoginEmailChangedEvent>(_onLoginEmailChangedEvent);
    on<LoginPasswordChangedEvent>(_onLoginPasswordChangedEvent);

    onThrottle<LoginSubmittedEvent>(
      _onLoginSubmittedEvent,
      duration: const OneSecondDuration(),
    );
  }

  Future<void> _onLoginEmailChangedEvent(
    LoginEmailChangedEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(
      email: event.value,
      error: null,        // ✅ clear error
      isSuccess: false,   // ✅ reset success
    ));
  }

  FutureOr<void> _onLoginPasswordChangedEvent(
    LoginPasswordChangedEvent event,
    Emitter<LoginState> emit,
  ) {
    emit(state.copyWith(
      password: event.value,
      error: null,        // ✅ clear error
      isSuccess: false,   // ✅ reset success
    ));
  }

  FutureOr<void> _onLoginSubmittedEvent(
    LoginSubmittedEvent event,
    Emitter<LoginState> emit,
  ) {
    return runAction(
      onAction: () async {
        // reset flags before request
        emit(state.copyWith(
          isLoading: true,
          error: null,
          isSuccess: false,
        ));

        final authResponse = await Supabase.instance.client.auth.signInWithPassword(
          email: state.email,
          password: state.password,
        );

        // Fetch selected exam to check if oncology onboarding is needed
        final selectedExam = await Supabase.instance.client
            .from('user_selected_exams')
            .select('exam_id')
            .eq('user_id', authResponse.user!.id)
            .maybeSingle();

        final bool isFirstTime = selectedExam == null;

        // ✅ emit success so UI can redirect
        emit(state.copyWith(
          isLoading: false,
          isSuccess: true,
          isFirstTime: isFirstTime,
        ));
      },
      onError: (error) {
        emit(state.copyWith(
          isLoading: false,
          error: error,
          isSuccess: false,
        ));
      },
    );
  }
}
