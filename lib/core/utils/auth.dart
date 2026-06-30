import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Lightweight session holder. Tokens live both in memory (for fast access
/// inside the Dio interceptor) and in encrypted secure storage (so the session
/// survives an app restart).
abstract class Auth {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static const String _kAccess = 'access_token';
  static const String _kRefresh = 'refresh_token';

  static String accessToken = '';
  static String refreshToken = '';

  static bool get isLoggedIn => accessToken.isNotEmpty;

  static Future<void> saveTokens({
    required String access,
    required String refresh,
  }) async {
    accessToken = access;
    refreshToken = refresh;
    await _storage.write(key: _kAccess, value: access);
    await _storage.write(key: _kRefresh, value: refresh);
  }

  static Future<void> loadTokens() async {
    accessToken = await _storage.read(key: _kAccess) ?? '';
    refreshToken = await _storage.read(key: _kRefresh) ?? '';
  }

  static Future<void> logout() async {
    accessToken = '';
    refreshToken = '';
    await _storage.deleteAll();
  }
}
