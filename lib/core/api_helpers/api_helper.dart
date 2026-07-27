import 'dart:async';
import 'dart:io';
import 'package:curl_logger_dio_interceptor/curl_logger_dio_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../injectable/injectable.dart';
import '../constants/environment_config.dart';
import '../database/database_service.dart';
import '../router/app_router.dart';
import '../utils/log_util.dart';
import '../widgets/flag_widget.dart';
import 'api_constants.dart';
import 'app_exception.dart';

@lazySingleton
class ApiHelper {
  static late final Dio _dio;
  static late String _baseUrl;
  static bool _isRefreshing = false;
  static final List<Completer<String?>> _pendingRequests = [];

  static void initialize() {
    _baseUrl = EnvironmentConfig.baseUrl;

    // dotenv.get('BASE_URL', fallback: 'could not load env file');
    Log.info('api service initialized with base url:: $_baseUrl');

    final dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(CurlLoggerDioInterceptor(printOnSuccess: true));
    }

    // Add interceptor for token refresh
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add token to every request
          final token = await getIt<DatabaseService>().getAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          // Check if error is 401 (Unauthorized)
          if (error.response?.statusCode == 401) {
            final requestOptions = error.requestOptions;

            // This request was already retried once with a fresh token and
            // still got a 401 — don't refresh again, avoid an infinite loop.
            if (requestOptions.extra['retried'] == true) {
              handler.next(error);
              return;
            }

            String? token;

            if (_isRefreshing) {
              // Already refreshing: wait for it to finish instead of
              // guessing with a fixed delay.
              final completer = Completer<String?>();
              _pendingRequests.add(completer);
              token = await completer.future;
            } else {
              _isRefreshing = true;

              try {
                // Refresh the token
                final newAccessToken = await _refreshToken();
                if (newAccessToken != null) {
                  // Save new token
                  await getIt<DatabaseService>().saveAccessToken(
                    newAccessToken,
                  );
                  token = newAccessToken;
                }
              } catch (e) {
                token = null;
              }

              _isRefreshing = false;

              // Release queued requests with the new token (or null on failure)
              for (final completer in _pendingRequests) {
                completer.complete(token);
              }
              _pendingRequests.clear();

              if (token == null) {
                // Refresh failed, clear tokens and force re-login. Only the
                // request that performed the refresh reports this — the
                // requests it was waiting on just reject below.
                await _handleRefreshFailure();
              }
            }

            if (token == null) {
              return handler.reject(error);
            }

            // Retry the original request with the fresh token. This runs
            // outside the refresh try/catch above: a failure here is the
            // retried request's own error (timeout, 500, etc.), not a
            // refresh failure, and must not force a logout.
            try {
              requestOptions.extra['retried'] = true;
              requestOptions.headers[HttpHeaders.authorizationHeader] =
                  'Bearer $token';
              final response = await dio.fetch(requestOptions);
              return handler.resolve(response);
            } on DioException catch (retryError) {
              return handler.next(retryError);
            }
          }
          handler.next(error);
        },
      ),
    );
    _dio = dio;
    // return dio;
  }

  static Future<String?> _refreshToken() async {
    try {
      final refreshToken = await getIt<DatabaseService>().getRefreshToken();

      if (refreshToken == null || refreshToken.isEmpty) {
        return null;
      }

      // Create a new Dio instance to avoid interceptor loop
      final refreshDio = Dio();

      final response = await refreshDio.post(
        '$_baseUrl${ApiConstants.refresh}',
        data: {'refresh': refreshToken},
        options: Options(
          headers: {
            HttpHeaders.contentTypeHeader: "application/json",
            HttpHeaders.acceptHeader: "application/json",
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        // Adjust these keys based on your API response structure
        final newAccessToken = response.data['access'];

        // If your API also returns a new refresh token, save it
        if (response.data.containsKey('refresh')) {
          final newRefreshToken = response.data['refresh'];
          await getIt<DatabaseService>().saveRefreshToken(newRefreshToken);
        }

        return newAccessToken;
      }

      return null;
    } catch (e) {
      Log.error('Token refresh error: $e');
      return null;
    }
  }

  static Future<void> _handleRefreshFailure() async {
    // Clear tokens
    await getIt<DatabaseService>().deleteAccessToken();
    await getIt<DatabaseService>().deleteRefreshToken();
    getIt<AuthCubit>().resetFeatureCubits();
    FlagWidget.error('Session expired. Please login again.');
    // Navigate to login screen
    await appRouter.replaceAll([LoginRoute()]);
  }

  static Future<Response> get(
    String path, {
    Map<String, dynamic>? headers,
    Map<String, dynamic> queryParameters = const {},
  }) async {
    try {
      final Response response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: Options(
          headers:
              headers ??
              {
                HttpHeaders.contentTypeHeader: "application/json",
                HttpHeaders.acceptHeader: "application/json",
              },
        ),
      );

      if (response.data == null) {
        throw AppException.emptyResponse();
      }

      return response;
    } on DioException catch (dioException) {
      throw AppException.fromDioError(dioException);
    } catch (e) {
      throw AppException.otherException(e);
    }
  }

  static Future<Response> post(
    String path, {
    Map<String, dynamic>? headers,
    dynamic body,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: body,
        options: Options(
          headers:
              headers ??
              {
                HttpHeaders.contentTypeHeader: "application/json",
                HttpHeaders.acceptHeader: "application/json",
              },
        ),
      );

      if (response.data == null) {
        throw AppException.emptyResponse();
      }
      return response;
    } on DioException catch (dioException) {
      throw AppException.fromDioError(dioException);
    } catch (e) {
      throw AppException.otherException(e);
    }
  }

  static Future<Response> delete(
    String path, {
    Map<String, dynamic>? headers,
    dynamic body,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: body,
        options: Options(
          headers:
              headers ??
              {
                HttpHeaders.contentTypeHeader: "application/json",
                HttpHeaders.acceptHeader: "application/json",
              },
        ),
      );
      return response;
    } on DioException catch (dioException) {
      throw AppException.fromDioError(dioException);
    } catch (e) {
      throw AppException.otherException(e);
    }
  }

  static Future<Response> patch(
    String path, {
    Map<String, dynamic>? headers,
    Map<String, dynamic> queryParameters = const {},
    dynamic body,
  }) async {
    try {
      final response = await _dio.patch(
        path,
        data: body,
        queryParameters: queryParameters,
        options: Options(
          headers:
              headers ??
              {
                HttpHeaders.contentTypeHeader: "application/json",
                HttpHeaders.acceptHeader: "application/json",
              },
        ),
      );
      Log.debug(response);
      return response;
    } on DioException catch (dioException) {
      Log.error(dioException.response);
      throw AppException.fromDioError(dioException);
    } catch (e) {
      Log.error(e.toString());
      throw AppException.otherException(e);
    }
  }
}
