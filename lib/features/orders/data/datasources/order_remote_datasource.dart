import 'package:dio/dio.dart';

import '../../../../core/error/api_exception.dart';
import '../models/order_model.dart';

abstract class OrderRemoteDatasource {
  Future<OrderModel> createOrder({required int userId, required int serviceId});
}

class OrderRemoteDatasourceImpl implements OrderRemoteDatasource {
  final Dio _dio;

  const OrderRemoteDatasourceImpl(this._dio);

  @override
  Future<OrderModel> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    try {
      final response = await _dio.post(
        '/api/orders',
        data: {'userId': userId, 'serviceId': serviceId},
      );

      return OrderModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  ApiException _mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(message: 'Превышено время ожидания запроса');
      case DioExceptionType.connectionError:
        return const ApiException(message: 'Нет подключения к интернету');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode ?? 0;
        if (statusCode >= 400) {
          final data = e.response?.data;
          final message = (data is Map && data['message'] != null)
              ? data['message'] as String
              : 'Ошибка сервера';
          return ApiException(message: message, statusCode: statusCode);
        }
        return ApiException(
          message: e.message ?? 'Неизвестная ошибка',
          statusCode: statusCode,
        );
      default:
        return ApiException(message: e.message ?? 'Неизвестная ошибка');
    }
  }
}
