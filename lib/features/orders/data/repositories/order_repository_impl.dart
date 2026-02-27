import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/order_remote_datasource.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDatasource _datasource;

  const OrderRepositoryImpl(this._datasource);

  @override
  Future<Order> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    return _datasource.createOrder(userId: userId, serviceId: serviceId);
  }
}
