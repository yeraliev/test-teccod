import '../entities/order.dart';

abstract class OrderRepository {
  Future<Order> createOrder({required int userId, required int serviceId});
}
