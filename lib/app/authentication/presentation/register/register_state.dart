part of 'register_cubit.dart';

@immutable
final class RegisterState {
  final bool obscurePassword;
  final bool obscureConfirm;

  const RegisterState({
    this.obscurePassword = true,
    this.obscureConfirm = true,
  });

  RegisterState copyWith({bool? obscurePassword, bool? obscureConfirm}) {
    return RegisterState(
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirm: obscureConfirm ?? this.obscureConfirm,
    );
  }
}
