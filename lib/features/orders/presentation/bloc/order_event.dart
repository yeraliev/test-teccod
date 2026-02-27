abstract class OrderEvent {
  const OrderEvent();
}

class SubmitOrderEvent extends OrderEvent {
  final int userId;
  final int serviceId;

  const SubmitOrderEvent({required this.userId, required this.serviceId});
}
