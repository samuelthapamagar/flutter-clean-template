import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/constants/environment_config.dart';
import 'package:flutter_clean_template/core/database/database_service.dart';
import 'package:flutter_clean_template/core/utils/app_imports.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../database/database_service.dart';

@lazySingleton
class ApiHelper {
  static late final Dio _dio;
  static late String _baseUrl;
  static bool _isRefreshing = false;
  static final List<Function> _pendingRequests = [];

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
      // dio.interceptors.add(
      //   LogInterceptor(
      //     requestBody: true,
      //     responseBody: true,
      //     logPrint: (obj) => Log.debug(obj),
      //   ),
      // );
    }

    // Add interceptor for token refresh
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add token to every request
          final token = await DatabaseService().getAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          // Check if error is 401 (Unauthorized)
          if (error.response?.statusCode == 401) {
            // Try to refresh token
            try {
              if (_isRefreshing) {
                // If already refreshing, queue this request
                await Future.delayed(const Duration(milliseconds: 100));
                // Retry after refresh completes
                final token = await DatabaseService().getAccessToken();
                error.requestOptions.headers[HttpHeaders.authorizationHeader] =
                    'Bearer $token';
                final response = await dio.fetch(error.requestOptions);
                return handler.resolve(response);
              }

              _isRefreshing = true;

              // Refresh the token
              final newAccessToken = await _refreshToken();

              if (newAccessToken != null) {
                // Save new token
                await DatabaseService().saveAccessToken(newAccessToken);

                // Retry the failed request with new token
                error.requestOptions.headers[HttpHeaders.authorizationHeader] =
                    'Bearer $newAccessToken';

                final response = await dio.fetch(error.requestOptions);
                _isRefreshing = false;

                // Execute pending requests
                for (var callback in _pendingRequests) {
                  callback();
                }
                _pendingRequests.clear();

                return handler.resolve(response);
              } else {
                // Refresh failed, clear tokens and throw error
                _isRefreshing = false;
                await _handleRefreshFailure();
                return handler.reject(error);
              }
            } catch (e) {
              _isRefreshing = false;
              await _handleRefreshFailure();
              return handler.reject(error);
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
      final refreshToken = await DatabaseService().getRefreshToken();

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
          await DatabaseService().saveRefreshToken(newRefreshToken);
        }

        return newAccessToken;
      }

      return null;
    } catch (e) {
      print('Token refresh error: $e');
      return null;
    }
  }

  static Future<void> _handleRefreshFailure() async {
    // Clear tokens
    await DatabaseService().removeAccessToken();
    await DatabaseService().deleteRefreshToken();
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
      // print(response.requestOptions.queryParameters);
      // print(response);
      return response;
    } on DioException catch (dioException) {
      print(dioException.requestOptions);
      print(dioException.response);
      throw AppException.fromDioError(dioException);
    } catch (e) {
      print(e);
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
      print(response);
      return response;
    } on DioException catch (dioException) {
      print('error');
      print(dioException.response);
      throw AppException.fromDioError(dioException);
    } catch (e) {
      print('error');
      print(e.toString());
      throw AppException.otherException(e);
    }
  }
}
