import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState());

  void startSplash() {
    Timer(const Duration(seconds: 3), () {
      if (!isClosed) emit(state.copyWith(status: SplashStatus.completed));
    });
  }
}
