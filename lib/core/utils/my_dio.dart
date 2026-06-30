import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';

import 'api_paths.dart';
import 'auth.dart';

/// Thrown when an API call fails. [message] is already user-friendly, so the
/// UI can show it directly in a SnackBar.
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

/// Thin wrapper around a single configured [Dio] instance.
class ApiService {
  ApiService._();

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiPaths.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
      // Don't let Dio throw on 4xx — we read the body and build our own message.
      validateStatus: (status) => status != null && status < 500,
    ),
  )..interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        if (Auth.accessToken.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer ${Auth.accessToken}';
        }
        log('➡️  ${options.method}  ${options.uri}\n    body: ${options.data}');
        handler.next(options);
      },
      onResponse: (response, handler) {
        log('✅  ${response.statusCode}  ${response.requestOptions.uri}');
        handler.next(response);
      },
      onError: (error, handler) {
        log('❌  ${error.type}  ${error.response?.statusCode}  '
            '${error.response?.data ?? error.error ?? error.message}');
        handler.next(error);
      },
    ),
  );

  static Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    try {
      final response = await _dio.post(endpoint, data: body);
      return _ensureSuccess(response);
    } on DioException catch (e) {
      throw _toApiException(e);
    }
  }

  static Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? query,
  }) async {
    try {
      final response = await _dio.get(endpoint, queryParameters: query);
      return _ensureSuccess(response);
    } on DioException catch (e) {
      throw _toApiException(e);
    }
  }

  /// Turns a [Response] into a Map, or throws an [ApiException] carrying the
  /// server's own error message for non-2xx responses.
  static Map<String, dynamic> _ensureSuccess(Response response) {
    final data = _asMap(response.data);
    final code = response.statusCode ?? 0;
    if (code >= 200 && code < 300) return data;
    throw ApiException(_messageFrom(data), statusCode: code);
  }

  /// Safely coerces a response body to `Map<String, dynamic>`, decoding it
  /// first if the server sent a raw JSON string.
  static Map<String, dynamic> _asMap(dynamic data) {
    if (data is Map) return Map<String, dynamic>.from(data);
    if (data is String && data.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {/* fall through */}
    }
    return <String, dynamic>{};
  }

  /// The login API returns `{ "detail": "Invalid email or password." }`.
  static String _messageFrom(Map<String, dynamic> data) {
    return (data['detail'] ?? data['message'] ?? 'Login failed. Please check '
            'your credentials and try again.')
        .toString();
  }

  static ApiException _toApiException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException('Connection timed out. Please try again.');
      case DioExceptionType.connectionError:
        return const ApiException(
          'Unable to reach the server. Check your internet connection.',
        );
      case DioExceptionType.badResponse:
        return ApiException(
          _messageFrom(_asMap(e.response?.data)),
          statusCode: e.response?.statusCode,
        );
      default:
        if (e.error is SocketException) {
          return const ApiException('No internet connection.');
        }
        // Surface the underlying reason in logs so it isn't lost.
        log('Unhandled Dio error → type:${e.type} error:${e.error} '
            'message:${e.message}');
        return ApiException(e.message ?? 'Something went wrong. Please try again.');
    }
  }
}
