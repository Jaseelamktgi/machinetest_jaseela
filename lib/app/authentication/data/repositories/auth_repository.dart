import 'dart:developer';

import 'package:machinetest_jaseela/app/authentication/data/models/login_request.dart';
import 'package:machinetest_jaseela/app/authentication/data/models/login_response.dart';
import 'package:machinetest_jaseela/core/utils/api_paths.dart';
import 'package:machinetest_jaseela/core/utils/auth.dart';
import 'package:machinetest_jaseela/core/utils/my_dio.dart';

/// Single source of truth for authentication. The Cubit talks to this, never
/// to Dio directly — that keeps the presentation layer free of network details.
class AuthRepository {
  /// Calls `POST /login/` and, on success, persists the returned tokens.
  /// Throws an [ApiException] (with a user-friendly message) on failure.
  Future<LoginResponse> login(LoginRequest request) async {
    final json = await ApiService.post(
      ApiPaths.login,
      body: request.toJson(),
    );

    final response = LoginResponse.fromJson(json);

    // Persisting the tokens must NEVER turn a successful login into a failure.
    // Keep them in memory regardless; only secure-storage write is best-effort.
    Auth.accessToken = response.access;
    Auth.refreshToken = response.refresh;
    try {
      await Auth.saveTokens(
        access: response.access,
        refresh: response.refresh,
      );
    } catch (e, s) {
      log('Token persistence failed (non-fatal): $e', stackTrace: s);
    }

    return response;
  }
}
