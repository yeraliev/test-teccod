import '../../domain/entities/order.dart';

abstract class OrderState {
  const OrderState();
}

class OrderInitial extends OrderState {
  const OrderInitial();
}

class OrderLoading extends OrderState {
  const OrderLoading();
}

class OrderSuccess extends OrderState {
  final Order order;
  const OrderSuccess(this.order);
}

class OrderError extends OrderState {
  final String message;
  const OrderError(this.message);
}
