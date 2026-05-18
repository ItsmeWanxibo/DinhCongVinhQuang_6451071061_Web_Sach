import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/customer_controller.dart';
import '../../routes/app_routes.dart';

class CustomersPage extends StatelessWidget {
  const CustomersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(CustomerController());
    final dateFmt = DateFormat('d/M/yyyy');

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Customer Management',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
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
                hintText: 'Search by name, email or phone...',
                prefixIcon:
                Icon(Icons.search, size: 18, color: Color(0xFF94A3B8)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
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
                        SizedBox(width: 50, child: Text('SEQ', style: _h)),
                        Expanded(flex: 2, child: Text('CUSTOMER', style: _h)),
                        Expanded(flex: 2, child: Text('EMAIL', style: _h)),
                        Expanded(flex: 1, child: Text('PHONE', style: _h)),
                        Expanded(flex: 1, child: Text('ORDERS', style: _h)),
                        Expanded(flex: 1, child: Text('REGISTER DATE', style: _h)),
                        SizedBox(width: 80, child: Text('ACTION', style: _h)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemCount: ctrl.customers.length,
                      separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (ctx, i) {
                        final c = ctrl.customers[i];
                        final colors = [
                          Colors.blue, Colors.purple, Colors.green,
                          Colors.orange, Colors.pink
                        ];
                        final color = colors[i % colors.length];

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          child: Row(
                            children: [
                              SizedBox(
                                  width: 50,
                                  child: Text('${i + 1}',
                                      style: const TextStyle(
                                          color: Color(0xFF64748B),
                                          fontSize: 13))),
                              Expanded(
                                flex: 2,
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 16,
                                      backgroundColor:
                                      color.withOpacity(0.2),
                                      child: Text(c.initial,
                                          style: TextStyle(
                                              color: color,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13)),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(c.name,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                  flex: 2,
                                  child: Text(c.email,
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF64748B)),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis)),
                              Expanded(
                                  flex: 1,
                                  child: Text(c.phone,
                                      style: const TextStyle(
                                          fontSize: 12))),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: c.orderCount > 0
                                        ? const Color(0xFF2563EB)
                                        .withOpacity(0.1)
                                        : Colors.grey.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text('${c.orderCount}',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: c.orderCount > 0
                                                ? const Color(0xFF2563EB)
                                                : Colors.grey)),
                                  ),
                                ),
                              ),
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                      dateFmt.format(c.registerDate),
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
                                        ctrl.selectedCustomer.value = c;
                                        Get.toNamed(
                                            AppRoutes.customerDetail,
                                            arguments: c.id);
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline,
                                          size: 16,
                                          color: Color(0xFFEF4444)),
                                      onPressed: () =>
                                          ctrl.delete(c.id),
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