import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/api_exception.dart';
import '../../domain/usecases/create_order.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final CreateOrder _createOrder;

  OrderBloc(this._createOrder) : super(const OrderInitial()) {
    on<SubmitOrderEvent>(_onSubmitOrder);
  }

  Future<void> _onSubmitOrder(
    SubmitOrderEvent event,
    Emitter<OrderState> emit,
  ) async {
    emit(const OrderLoading());
    try {
      final order = await _createOrder(
        userId: event.userId,
        serviceId: event.serviceId,
      );
      emit(OrderSuccess(order));
    } on ApiException catch (e) {
      emit(OrderError(e.message));
    }
  }
}
