import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Создание заказа')),
      body: BlocBuilder<OrderBloc, OrderState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state is OrderSuccess) _SuccessCard(state),
                if (state is OrderError) _ErrorCard(state),
                if (state is OrderLoading) ...[
                  const Center(child: CircularProgressIndicator()),
                  const SizedBox(height: 24),
                ],
                _OrderButton(isLoading: state is OrderLoading),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _OrderButton extends StatelessWidget {
  final bool isLoading;

  const _OrderButton({required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading
          ? null
          : () => context.read<OrderBloc>().add(
                const SubmitOrderEvent(userId: 1, serviceId: 42),
              ),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
      child: const Text('Создать заказ', style: TextStyle(fontSize: 16)),
    );
  }
}

class _SuccessCard extends StatelessWidget {
  final OrderSuccess state;

  const _SuccessCard(this.state);

  @override
  Widget build(BuildContext context) {
    final order = state.order;
    return Card(
      color: Colors.green.shade50,
      margin: const EdgeInsets.only(bottom: 24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Заказ номер: ${order.orderId}',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('Статус: ${order.status}'),
            if (order.paymentUrl != null) ...[
              const SizedBox(height: 8),
              Text('Ссылка: ${order.paymentUrl}',
                  style: const TextStyle(color: Colors.blue)),
            ],
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final OrderError state;

  const _ErrorCard(this.state);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.red.shade50,
      margin: const EdgeInsets.only(bottom: 24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.red),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
