import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/order_controller.dart';
import '../../routes/app_routes.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  Color _statusColor(String status) {
    switch (status) {
      case 'delivered': return const Color(0xFF10B981);
      case 'shipping': return const Color(0xFF8B5CF6);
      case 'cancelled': return const Color(0xFFEF4444);
      case 'refunded': return const Color(0xFFF59E0B);
      case 'confirmed': return const Color(0xFF2563EB);
      default: return Colors.grey;
    }
  }

  Color _paymentColor(String status) =>
      status == 'paid' ? const Color(0xFF10B981) : Colors.grey;

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(OrderController());
    final fmt = NumberFormat('#,###');
    final dateFmt = DateFormat('dd/MM/yyyy');

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Management',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: TextField(
                    onChanged: (v) {
                      ctrl.search.value = v;
                      ctrl.load();
                    },
                    decoration: const InputDecoration(
                      hintText: 'Tìm mã đơn, tên khách...',
                      prefixIcon: Icon(Icons.search,
                          size: 18, color: Color(0xFF94A3B8)),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: ctrl.load,
                icon: const Icon(Icons.refresh, size: 16),
                label: const Text('Làm mới'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.04), blurRadius: 8)
                ],
              ),
              child: Obx(() => ctrl.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(12)),
                    ),
                    child: const Row(
                      children: [
                        SizedBox(width: 40, child: Text('Seq', style: _h)),
                        Expanded(flex: 2, child: Text('Order ID', style: _h)),
                        Expanded(flex: 2, child: Text('Customer', style: _h)),
                        Expanded(flex: 1, child: Text('Item', style: _h)),
                        Expanded(flex: 1, child: Text('Order Status', style: _h)),
                        Expanded(flex: 1, child: Text('Payment', style: _h)),
                        Expanded(flex: 1, child: Text('Amount', style: _h)),
                        Expanded(flex: 1, child: Text('Date', style: _h)),
                        SizedBox(width: 80, child: Text('Action', style: _h)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemCount: ctrl.orders.length,
                      separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (ctx, i) {
                        final o = ctrl.orders[i];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              SizedBox(
                                  width: 40,
                                  child: Text('${i + 1}',
                                      style: const TextStyle(
                                          color: Color(0xFF64748B),
                                          fontSize: 13))),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  '#${o.id.substring(0, 10)}',
                                  style: const TextStyle(
                                      color: Color(0xFF2563EB),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 14,
                                      backgroundColor:
                                      Colors.primaries[i % Colors.primaries.length]
                                          .withOpacity(0.2),
                                      child: Text(
                                        o.customerName.isNotEmpty
                                            ? o.customerName[0].toUpperCase()
                                            : 'K',
                                        style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        o.customerName.isNotEmpty
                                            ? o.customerName
                                            : o.customerEmail,
                                        style: const TextStyle(
                                            fontSize: 12),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                  flex: 1,
                                  child: Text('${o.items.length} sp',
                                      style: const TextStyle(
                                          fontSize: 12))),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: _statusColor(o.status)
                                        .withOpacity(0.1),
                                    borderRadius:
                                    BorderRadius.circular(20),
                                  ),
                                  child: Text(o.statusDisplay,
                                      style: TextStyle(
                                          color: _statusColor(o.status),
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: _paymentColor(o.paymentStatus)
                                        .withOpacity(0.1),
                                    borderRadius:
                                    BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                      o.paymentStatus.toUpperCase(),
                                      style: TextStyle(
                                          color: _paymentColor(
                                              o.paymentStatus),
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                      '\$${fmt.format(o.totalAmount)}',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold))),
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                      dateFmt.format(o.createdAt),
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFF64748B)))),
                              SizedBox(
                                width: 80,
                                child: Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove_red_eye_outlined,
                                          size: 16,
                                          color: Color(0xFF2563EB)),
                                      onPressed: () {
                                        ctrl.selectedOrder.value = o;
                                        Get.toNamed(AppRoutes.orderDetail,
                                            arguments: o.id);
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline,
                                          size: 16,
                                          color: Color(0xFFEF4444)),
                                      onPressed: () =>
                                          ctrl.delete(o.id),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              )),
            ),
          ),
        ],
      ),
    );
  }
}

const _h = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.bold,
    color: Color(0xFF64748B),
    letterSpacing: 0.5);