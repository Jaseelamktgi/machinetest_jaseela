part of 'splash_cubit.dart';

enum SplashStatus { initial, completed }

@immutable
final class SplashState {
  final SplashStatus status;

  const SplashState({this.status = SplashStatus.initial});

  bool get isCompleted => status == SplashStatus.completed;

  SplashState copyWith({SplashStatus? status}) {
    return SplashState(status: status ?? this.status);
  }
}
