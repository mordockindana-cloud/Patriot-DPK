library;

import 'package:dio/dio.dart';

class ApiClient {
  ApiClient({required this.baseUrl, Duration? timeout})
      : timeout = timeout ?? const Duration(seconds: 10) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: this.timeout,
        receiveTimeout: this.timeout,
      ),
    );
  }

  final String baseUrl;
  final Duration timeout;
  late final Dio _dio;

  Future<Map<String, dynamic>> getJson(String path) async {
    final response = await _dio.get<Map<String, dynamic>>(path);
    return response.data ?? <String, dynamic>{};
  }
}
