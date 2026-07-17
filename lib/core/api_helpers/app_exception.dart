import 'dart:io';

import 'package:dio/dio.dart';

class AppException implements Exception {
  String message = '';

  AppException.emptyResponse() {
    message = "Empty response received !";
  }

  AppException.otherException(dynamic e) {
    message = e.toString();
  }

  AppException.fromDioError(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.cancel:
        message = "Request to server was cancelled";
        break;
      case DioExceptionType.connectionTimeout:
        message = "Timed out while waiting for data!";
        break;
      case DioExceptionType.sendTimeout:
        message = "Request sending timed out";
        break;
      case DioExceptionType.receiveTimeout:
        message = "Response receiving timed out";
        break;
      case DioExceptionType.badCertificate:
        message = "SSL certificate error occurred";
        break;
      case DioExceptionType.badResponse:
        message = "Server returned an invalid response";
        _handleResponseError(dioException);
        break;
      case DioExceptionType.connectionError:
        message = "Connection to server failed";
        break;
      case DioExceptionType.unknown:
        message = "An unexpected error occurred";
        if (dioException.error is SocketException) {
          message = "Please check your internet connection!";
        }
        break;
    }
  }
  void _handleResponseError(DioException exception) {
    // print(exception.response);
    if (exception.response?.statusCode != null) {
      switch (exception.response!.statusCode) {
        case 400:
          message = _getResponseMessage(exception) ?? "Bad request";
          break;
        case 401:
          message = _getResponseMessage(exception) ?? "Unauthorized access";
          break;
        case 403:
          message = _getResponseMessage(exception) ?? "Access forbidden";
          break;
        case 404:
          message = _getResponseMessage(exception) ?? "Resource not found";
          break;
        case 500:
          message = _getResponseMessage(exception) ?? "Internal server error";
          break;
        case 502:
          message = _getResponseMessage(exception) ?? "Bad gateway";
          break;
        case 503:
          message = _getResponseMessage(exception) ?? "Service unavailable";
          break;
        default:
          message = _getResponseMessage(exception) ?? "Server error";
      }
    } else {
      message = "Server returned an invalid response";
    }
  }

  String? _getResponseMessage(DioException exception) {
    final response = exception.response;
    if (response != null && response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;

      final errorMessage = data['message'] ?? data['error'] ?? data['detail'];

      if (errorMessage != null) {
        return errorMessage.toString();
      }
    }
    return null;
  }
}
