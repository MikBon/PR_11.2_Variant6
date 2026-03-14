import 'package:dio/dio.dart';

class ErrorInterceptor extends Interceptor {

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {

    String message = _mapError(err);

    print("Network error: $message");

    handler.next(err);
  }

  String _mapError(DioException err) {

    switch (err.type) {

      case DioExceptionType.connectionTimeout:
        return "Connection timeout";

      case DioExceptionType.sendTimeout:
        return "Send timeout";

      case DioExceptionType.receiveTimeout:
        return "Receive timeout";

      case DioExceptionType.badResponse:
        return "Server error";

      case DioExceptionType.cancel:
        return "Request cancelled";

      case DioExceptionType.connectionError:
        return "Connection error";

      default:
        return "Unknown error";
    }
  }
}