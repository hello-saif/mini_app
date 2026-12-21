import 'package:dio/dio.dart';
import 'package:mini_app/network/exception_handler/data_source.dart';

bool isNoInternet(dynamic error) =>
    error is DioException &&
    (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout);

String apiErrorMessage(dynamic error) {
  if (isNoInternet(error)) return 'No internet connection';
  if (error is Failure) return error.message;
  if (error is DioException) {
    final data = error.response?.data;
    if (data is Map && data['message'] is String) return data['message'] as String;
  }
  return 'Something went wrong';
}
