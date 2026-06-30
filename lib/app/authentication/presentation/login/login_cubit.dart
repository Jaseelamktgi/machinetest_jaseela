import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:machinetest_jaseela/app/authentication/data/models/login_request.dart';
import 'package:machinetest_jaseela/app/authentication/data/repositories/auth_repository.dart';
import 'package:machinetest_jaseela/core/utils/my_dio.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repository) : super(const LoginState());

  final AuthRepository _repository;

  void togglePasswordVisibility() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  Future<void> login({required String email, required String password}) async {
    emit(state.copyWith(status: LoginStatus.loading));
    try {
      final response = await _repository.login(
        LoginRequest(email: email.trim(), password: password),
      );
      emit(state.copyWith(status: LoginStatus.success, email: response.email));
    } on ApiException catch (e) {
      emit(
        state.copyWith(status: LoginStatus.failure, errorMessage: e.message),
      );
    } catch (e, s) {
      log('Login failed (unexpected): $e', stackTrace: s);
      emit(
        state.copyWith(
          status: LoginStatus.failure,
          errorMessage: 'Something went wrong. Please try again.',
        ),
      );
    }
  }
}
