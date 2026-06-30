part of 'login_cubit.dart';

enum LoginStatus { initial, loading, success, failure }

@immutable
final class LoginState {
  final LoginStatus status;
  final bool obscurePassword;
  final String? errorMessage;
  final String? email;

  const LoginState({
    this.status = LoginStatus.initial,
    this.obscurePassword = true,
    this.errorMessage,
    this.email,
  });

  bool get isLoading => status == LoginStatus.loading;
  bool get isSuccess => status == LoginStatus.success;
  bool get isFailure => status == LoginStatus.failure;

  LoginState copyWith({
    LoginStatus? status,
    bool? obscurePassword,
    String? errorMessage,
    String? email,
  }) {
    return LoginState(
      status: status ?? this.status,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      errorMessage: errorMessage,
      email: email ?? this.email,
    );
  }
}
