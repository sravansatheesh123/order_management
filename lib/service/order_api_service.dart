import 'dart:async';

import '../models/orders.dart';

class OrderApiService {
  OrderApiService._internal() {
    _orders = [
      Order(
        id: _idCounter++,
        customerName: 'John Doe',
        amount: 1200.50,
        status: OrderStatus.pending,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Order(
        id: _idCounter++,
        customerName: 'Jane Smith',
        amount: 845.00,
        status: OrderStatus.processing,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Order(
        id: _idCounter++,
        customerName: 'ACME Corp',
        amount: 9999.99,
        status: OrderStatus.shipped,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];
  }

  static final OrderApiService _instance = OrderApiService._internal();

  factory OrderApiService() => _instance;

  late List<Order> _orders;
  int _idCounter = 4;

  Future<List<Order>> fetchOrders() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return List<Order>.from(_orders);
  }

  Future<Order> createOrder({
    required String customerName,
    required double amount,
    required OrderStatus status,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newOrder = Order(
      id: _idCounter++,
      customerName: customerName,
      amount: amount,
      status: status,
      createdAt: DateTime.now(),
    );
    _orders.insert(0, newOrder);
    return newOrder;
  }

  Future<Order> updateOrderStatus({
    required int id,
    required OrderStatus status,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _orders.indexWhere((o) => o.id == id);
    if (index == -1) throw Exception('Order not found');

    final updated = _orders[index].copyWith(status: status);

    _orders[index] = updated;

    return updated;
  }

  Future<void> deleteOrder(int id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _orders.removeWhere((o) => o.id == id);
  }
}
