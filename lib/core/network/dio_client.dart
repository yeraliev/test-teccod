import 'package:dio/dio.dart';

class DioClient {
  static const String _baseUrl = 'https://teccod.com';
  static const Duration _timeout = Duration(seconds: 10);

  Dio createDio() {
    return Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: _timeout,
        sendTimeout: _timeout,
        receiveTimeout: _timeout,
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }
}
