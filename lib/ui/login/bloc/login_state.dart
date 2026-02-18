import 'package:flutter_bloc_template/base/bloc/base_bloc/base_state.dart';

class LoginState extends BaseState {
  final String email;
  final String password;
  final bool isLoading;
  final Object? error;
  final bool isSuccess;
  final bool isFirstTime;

  LoginState({
    this.email = '',
    this.password = '',
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
    this.isFirstTime = false,
  });

  LoginState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    Object? error,
    bool? isSuccess,
    bool? isFirstTime,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isSuccess: isSuccess ?? this.isSuccess,
      isFirstTime: isFirstTime ?? this.isFirstTime,
    );
  }

  @override
  List<Object?> get props => [email, password, isLoading, error, isSuccess, isFirstTime];
}
