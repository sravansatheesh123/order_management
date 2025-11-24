import 'package:flutter/material.dart';
import '../models/orders.dart';

class OrderTile extends StatelessWidget {
  final Order order;
  final VoidCallback onDelete;
  final ValueChanged<OrderStatus> onStatusChange;

  const OrderTile({
    super.key,
    required this.order,
    required this.onDelete,
    required this.onStatusChange,
  });

  Color _statusColor(OrderStatus status, BuildContext context) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.processing:
        return Colors.blue;
      case OrderStatus.shipped:
        return Colors.purple;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        title: Text(
          order.customerName,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Amount: ₹${order.amount.toStringAsFixed(2)}'),
            Text('Created: ${order.formattedDate}'),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color:
                    _statusColor(order.status, context).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    order.status.name.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: _statusColor(order.status, context),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'delete') {
              onDelete();
            } else {
              final status = OrderStatus.values.firstWhere(
                    (s) => s.name == value,
                orElse: () => OrderStatus.pending,
              );
              onStatusChange(status);
            }
          },
          itemBuilder: (context) {
            return <PopupMenuEntry<String>>[
              const PopupMenuItem(
                value: 'pending',
                child: Text('Mark as Pending'),
              ),
              const PopupMenuItem(
                value: 'processing',
                child: Text('Mark as Processing'),
              ),
              const PopupMenuItem(
                value: 'shipped',
                child: Text('Mark as Shipped'),
              ),
              const PopupMenuItem(
                value: 'delivered',
                child: Text('Mark as Delivered'),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'cancelled',
                child: Text('Mark as Cancelled'),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete Order',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ];
          },
        ),
      ),
    );
  }
}
