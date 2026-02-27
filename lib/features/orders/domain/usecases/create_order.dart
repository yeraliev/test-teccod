import '../entities/order.dart';
import '../repositories/order_repository.dart';

class CreateOrder {
  final OrderRepository repository;

  const CreateOrder(this.repository);

  Future<Order> call({required int userId, required int serviceId}) {
    return repository.createOrder(userId: userId, serviceId: serviceId);
  }
}
