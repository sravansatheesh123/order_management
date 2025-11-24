import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';
import '../controller/order_controller.dart';
import '../widgets/order_tile.dart';

class OrderListPage extends GetView<OrderController> {
  const OrderListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    final width = MediaQuery.of(context).size.width;
    final bool wide = width > 600;

    return Scaffold(
      backgroundColor: const Color(0xFF05A090),

      appBar: AppBar(
        backgroundColor: const Color(0xFF05A090),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Orders',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: controller.loadOrders,
            tooltip: 'Reload',
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              authController.logout();
              Get.offAllNamed('/login');
            },
          ),
        ],
      ),

      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value && controller.orders.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          if (controller.errorMessage.isNotEmpty) {
            return Center(
              child: Text(
                controller.errorMessage.value,
                style: const TextStyle(color: Colors.white),
              ),
            );
          }

          if (controller.orders.isEmpty) {
            return const Center(
              child: Text(
                'No orders yet. Tap + to add a new order.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.symmetric(
              vertical: 8,
              horizontal: wide ? width * 0.15 : 10,
            ),
            itemCount: controller.orders.length,
            itemBuilder: (context, index) {
              final order = controller.orders[index];

              return OrderTile(
                order: order,
                onDelete: () => controller.deleteOrder(order.id),
                onStatusChange: (status) {
                  controller.changeStatus(id: order.id, status: status);
                },
              );
            },
          );
        }),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF05A090),
        onPressed: () => Get.toNamed('/order-form'),
        icon: const Icon(Icons.add),
        label: const Text('New Order'),
      ),
    );
  }
}
