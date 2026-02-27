import '../../domain/entities/order.dart';

class OrderModel extends Order {
  const OrderModel({
    required super.orderId,
    required super.status,
    super.paymentUrl,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['order_id'] as int,
      status: json['status'] as String,
      paymentUrl: json['payment_url'] as String?,
    );
  }
}
