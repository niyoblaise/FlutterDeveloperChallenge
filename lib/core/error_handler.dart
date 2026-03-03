import 'package:dio/dio.dart';

class ErrorHandler {
  static String getMessage(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'Connection timed out. Please check your internet.';
        case DioExceptionType.connectionError:
          return 'No internet connection. Please connect and try again.';
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          if (statusCode == 404) {
            return 'Requested resource not found.';
          } else if (statusCode != null && statusCode >= 500) {
            return 'Server error. Please try again later.';
          }
          return 'Something went wrong on the server.';
        case DioExceptionType.cancel:
          return 'Request was cancelled.';
        default:
          if (error.message?.contains('SocketException') ?? false) {
            return 'No internet connection. Please check your network settings.';
          }
          return 'An unexpected network error occurred.';
      }
    }
    return 'An unexpected error occurred. Please try again.';
  }
}
