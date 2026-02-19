import 'package:dio/dio.dart';
import 'failures.dart';

class ExceptionHandler {
  static Failure handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return NetworkFailure('Network timeout');
        case DioExceptionType.badResponse:
          return ServerFailure('Bad response: ${error.response?.statusCode}');
        case DioExceptionType.cancel:
          return NetworkFailure('Request cancelled');
        case DioExceptionType.connectionError:
          return NetworkFailure('Connection error');
        default:
          return ServerFailure(error.message);
      }
    }
    return UnexpectedFailure(error.toString());
  }
}
