import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/customer_controller.dart';
import '../../controllers/order_controller.dart';

class CustomerDetailPage extends StatefulWidget {
  const CustomerDetailPage({super.key});

  @override
  State<CustomerDetailPage> createState() => _CustomerDetailPageState();
}

class _CustomerDetailPageState extends State<CustomerDetailPage> {
  final _ctrl = Get.find<CustomerController>();
  final _orderCtrl = Get.find<OrderController>();

  @override
  void initState() {
    super.initState();
    final id = Get.arguments as String?;
    if (id != null) _ctrl.loadCustomerOrders(id);
  }

  @override
  Widget build(BuildContext context) {
    final customer = _ctrl.selectedCustomer.value;
    if (customer == null) return const Center(child: Text('Không có dữ liệu'));

    final fmt = NumberFormat('#,###');
    final dateFmt = DateFormat('dd/MM/yyyy');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
              ),
              const Text('Chi tiết khách hàng',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile card
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor:
                        const Color(0xFF2563EB).withOpacity(0.1),
                        child: Text(customer.initial,
                            style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2563EB))),
                      ),
                      const SizedBox(height: 12),
                      Text(customer.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(customer.email,
                          style: const TextStyle(
                              color: Color(0xFF64748B), fontSize: 13)),
                      if (customer.phone.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(customer.phone,
                            style: const TextStyle(
                                color: Color(0xFF64748B), fontSize: 13)),
                      ],
                      const SizedBox(height: 12),
                      const Divider(),
                      _infoRow('Ngày đăng ký:',
                          dateFmt.format(customer.registerDate)),
                      _infoRow('Tổng đơn hàng:', '${customer.orderCount}'),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Orders
              Expanded(
                flex: 2,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Lịch sử đơn hàng',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Obx(() => _ctrl.customerOrders.isEmpty
                          ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Chưa có đơn hàng'),
                      )
                          : ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _ctrl.customerOrders.length,
                        separatorBuilder: (_, __) =>
                        const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final o = _ctrl.customerOrders[i];
                          return ListTile(
                            leading: const Icon(
                                Icons.receipt_outlined,
                                color: Color(0xFF2563EB)),
                            title: Text(
                                '#${o.id.substring(0, 8).toUpperCase()}'),
                            subtitle: Text(
                                '${dateFmt.format(o.createdAt)} · ${o.items.length} sản phẩm'),
                            trailing: Text(
                                '${fmt.format(o.totalAmount)}đ',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2563EB))),
                          );
                        },
                      )),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12, color: Color(0xFF64748B))),
        Text(value,
            style: const TextStyle(
                fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    ),
  );
}