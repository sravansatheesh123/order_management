import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/order_controller.dart';
import '../models/orders.dart';

class OrderFormPage extends StatefulWidget {
  const OrderFormPage({super.key});

  @override
  State<OrderFormPage> createState() => _OrderFormPageState();
}

class _OrderFormPageState extends State<OrderFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _customerCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();

  OrderStatus _selectedStatus = OrderStatus.pending;

  final OrderController _orderController = Get.find<OrderController>();

  @override
  void dispose() {
    _customerCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    await _orderController.addOrder(
      customerName: _customerCtrl.text.trim(),
      amount: double.parse(_amountCtrl.text.trim()),
      status: _selectedStatus,
    );

    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF05A090),
      appBar: AppBar(
        title: const Text('Create Order'),
        backgroundColor: const Color(0xFF05A090),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Form(
              key: _formKey,
              child: Column(
                children: [

                  const Text(
                    "New Order",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextFormField(
                    controller: _customerCtrl,
                    decoration: const InputDecoration(
                      labelText: "Customer Name",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => v == null || v.isEmpty ? "Required" : null,
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _amountCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Amount",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => v == null || v.isEmpty ? "Required" : null,
                  ),

                  const SizedBox(height: 16),

                  DropdownButtonFormField<OrderStatus>(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Status",
                    ),
                    value: _selectedStatus,
                    items: OrderStatus.values.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e.name.toUpperCase()),
                      );
                    }).toList(),
                    onChanged: (v) {
                      setState(() {
                        _selectedStatus = v!;
                      });
                    },
                  ),

                  const SizedBox(height: 24),

                  Obx(() {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 48),
                      ),
                      onPressed:
                      _orderController.isLoading.value ? null : _submit,
                      child: _orderController.isLoading.value
                          ? const CircularProgressIndicator()
                          : const Text("Save Order"),
                    );
                  })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
