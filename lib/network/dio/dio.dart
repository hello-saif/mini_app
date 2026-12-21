import 'package:dio/dio.dart';

final Dio _dio = Dio(
  BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    sendTimeout: const Duration(seconds: 15),
    headers: {'Accept': 'application/json'},
  ),
);

Future<Response> getHttp(String url) => _dio.get(url);
Future<Response> postHttp(String url, {Map<String, dynamic>? data}) => _dio.post(url, data: data);
Future<Response> putHttp(String url, {Map<String, dynamic>? data}) => _dio.put(url, data: data);
Future<Response> deleteHttp(String url) => _dio.delete(url);
Future<Response> patchHttp(String url, {Map<String, dynamic>? data}) => _dio.patch(url, data: data);
Future<Response> headHttp(String url) => _dio.head(url);

