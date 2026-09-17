import 'package:dio/dio.dart';

/// Base failure type surfaced to the domain/presentation layers.
abstract class AppException implements Exception {
  const AppException(this.message);
  final String message;

  @override
  String toString() => message;
}

class NoInternetException extends AppException {
  const NoInternetException([super.message = 'No internet connection. Please check your network.']);
}

class TimeoutExceptionApp extends AppException {
  const TimeoutExceptionApp([super.message = 'The request timed out. Please try again.']);
}

class ServerException extends AppException {
  const ServerException([super.message = 'Something went wrong on the server. Please try again.']);
}

class UnknownException extends AppException {
  const UnknownException([super.message = 'An unexpected error occurred.']);
}

class NetworkExceptionMapper {
  NetworkExceptionMapper._();

  static AppException fromDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutExceptionApp();
      case DioExceptionType.connectionError:
        return const NoInternetException();
      case DioExceptionType.badResponse:
        return ServerException(
          'Server error (${e.response?.statusCode ?? 'unknown'}). Please try again.',
        );
      case DioExceptionType.cancel:
        return const UnknownException('Request was cancelled.');
      default:
        return const UnknownException();
    }
  }
}
