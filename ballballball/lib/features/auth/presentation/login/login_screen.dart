import '../../domain/login/login_entity.dart';

class LoginState {
  final bool isLoading;
  final LoginEntity? result;
  final String? errorMessage;

  const LoginState({
    this.isLoading = false,
    this.result,
    this.errorMessage,
  });

  LoginState copyWith({
    bool? isLoading,
    LoginEntity? result,
    String? errorMessage,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      result: result ?? this.result,
      errorMessage: errorMessage,
    );
  }
}
