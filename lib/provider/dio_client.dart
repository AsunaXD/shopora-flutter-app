import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/app_constants.dart';

part 'dio_client.g.dart';

/// User-friendly exception surfaced by DioClient's error interceptor.
class ApiException implements Exception {
  const ApiException(
    this.message, {
    this.statusCode,
  });

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

/// Converts any DioException or unknown error into a readable message.
String mapDioErrorToMessage(Object error) {
  if (error is ApiException) return error.message;
  if (error is DioException) {
    if (error.error is ApiException) {
      return (error.error as ApiException).message;
    }
    return _describeDioException(error).message;
  }
  return 'Something went wrong. Please try again.';
}

ApiException _describeDioException(DioException e) {
  final statusCode = e.response?.statusCode;

  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return ApiException(
        'Connection timed out after 30 seconds. Please try again.',
        statusCode: statusCode,
      );
    case DioExceptionType.connectionError:
      return const ApiException(
        'No internet connection. Please check your network and retry.',
      );
    case DioExceptionType.cancel:
      return const ApiException('Request was cancelled.');
    case DioExceptionType.badCertificate:
      return const ApiException('Secure connection failed. Please try again.');
    case DioExceptionType.badResponse:
      if (statusCode == 400) {
        return ApiException('Invalid request.', statusCode: statusCode);
      }
      if (statusCode == 401) {
        return ApiException('Unauthorized access.', statusCode: statusCode);
      }
      if (statusCode == 403) {
        return ApiException('Access denied.', statusCode: statusCode);
      }
      if (statusCode == 404) {
        return ApiException('Requested resource was not found.',
            statusCode: statusCode);
      }
      if (statusCode == 429) {
        return ApiException('Too many requests. Please wait a moment.',
            statusCode: statusCode);
      }
      if (statusCode != null && statusCode >= 500) {
        return ApiException(
          'Server error ($statusCode). Please try again later.',
          statusCode: statusCode,
        );
      }
      return ApiException(
        'Request failed (${statusCode ?? 'unknown'}). Please try again.',
        statusCode: statusCode,
      );
    case DioExceptionType.unknown:
      return ApiException(
        'Unexpected network error. Please try again.',
        statusCode: statusCode,
      );
  }
}

class _ApiErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final apiError = _describeDioException(err);
    handler.next(
      err.copyWith(
        error: apiError,
        message: apiError.message,
      ),
    );
  }
}

/// Shared Dio HTTP client configured with base URL, 30s timeouts,
/// error mapping interceptor, and debug logging.
/// Services should pass relative endpoint paths only (e.g. `/products`).
@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: AppConstants.connectTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      sendTimeout: AppConstants.sendTimeout,
      responseType: ResponseType.json,
      headers: const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      validateStatus: (status) => status != null && status >= 200 && status < 300,
    ),
  );

  dio.interceptors.add(_ApiErrorInterceptor());

  if (kDebugMode) {
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: false,
        requestBody: true,
        responseHeader: false,
        responseBody: false,
        error: true,
      ),
    );
  }

  ref.onDispose(dio.close);
  return dio;
}
