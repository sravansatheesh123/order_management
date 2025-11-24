import 'package:get/get.dart';

import '../models/orders.dart';
import '../service/order_api_service.dart';


class OrderController extends GetxController {
  final OrderApiService _api = OrderApiService();

  final RxBool isLoading = false.obs;
  final RxList<Order> orders = <Order>[].obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  Future<void> loadOrders() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final data = await _api.fetchOrders();
      orders.assignAll(data);
    } catch (e) {
      errorMessage.value = 'Failed to load orders: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addOrder({
    required String customerName,
    required double amount,
    required OrderStatus status,
  }) async {
    try {
      isLoading.value = true;
      final newOrder = await _api.createOrder(
        customerName: customerName,
        amount: amount,
        status: status,
      );
      orders.insert(0, newOrder);
    } finally {
      isLoading.value = false;
    }
  }



  Future<void> changeStatus({
    required int id,
    required OrderStatus status,
  }) async {
    try {
      isLoading.value = true;
      final updated = await _api.updateOrderStatus(id: id, status: status);
      final index = orders.indexWhere((o) => o.id == id);
      if (index != -1) {
        orders[index] = updated;
      }
      Get.snackbar('Updated', 'Order status updated to ${status.name}');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update status: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteOrder(int id) async {
    try {
      isLoading.value = true;
      await _api.deleteOrder(id);
      orders.removeWhere((o) => o.id == id);
      Get.snackbar('Deleted', 'Order deleted successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete order: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
