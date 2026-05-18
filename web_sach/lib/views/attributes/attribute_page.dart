import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/attribute_controller.dart';
import '../../data/models/attribute_model.dart';
import '../../routes/app_routes.dart';

class AttributePage extends StatelessWidget {
  const AttributePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AttributeController());

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Product Attributes',
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: ctrl.seed,
                    child: const Text('Seed Data'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: () => Get.toNamed(AppRoutes.attributeAddEdit),
                    icon: const Icon(Icons.add, size: 16, color: Colors.white),
                    label: const Text('+ NEW ATTRIBUTE',
                        style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: TextField(
              onChanged: (v) => ctrl.search.value = v,
              decoration: const InputDecoration(
                hintText: 'Search by name or value...',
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
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8)
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF8FAFC),
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                    child: const Row(
                      children: [
                        SizedBox(width: 40),
                        SizedBox(width: 60, child: Text('SEQ', style: _h)),
                        Expanded(flex: 2, child: Text('ATTRIBUTE', style: _h)),
                        Expanded(flex: 3, child: Text('VALUES', style: _h)),
                        Expanded(flex: 1, child: Text('STATUS', style: _h)),
                        Expanded(flex: 1, child: Text('UPDATED', style: _h)),
                        SizedBox(width: 80, child: Text('ACTIONS', style: _h)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Obx(() => ctrl.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.separated(
                      itemCount: ctrl.filtered.length,
                      separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (ctx, i) {
                        final attr = ctrl.filtered[i];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              SizedBox(
                                  width: 40,
                                  child: Checkbox(
                                      value: false, onChanged: (_) {})),
                              SizedBox(
                                width: 60,
                                child: Text('#${i + 1}',
                                    style: const TextStyle(
                                        color: Color(0xFF64748B),
                                        fontSize: 13)),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(attr.name,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13)),
                              ),
                              Expanded(
                                flex: 3,
                                child: Wrap(
                                  spacing: 4,
                                  children: attr.values
                                      .map((v) => Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF1F5F9),
                                      borderRadius:
                                      BorderRadius.circular(4),
                                    ),
                                    child: Text(v,
                                        style: const TextStyle(
                                            fontSize: 11)),
                                  ))
                                      .toList(),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981)
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text('• Active',
                                      style: TextStyle(
                                          color: Color(0xFF10B981),
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Text(
                                  DateFormat('yyyy-MM-dd')
                                      .format(attr.updatedAt),
                                  style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF64748B)),
                                ),
                              ),
                              SizedBox(
                                width: 80,
                                child: Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined,
                                          size: 16,
                                          color: Color(0xFF2563EB)),
                                      onPressed: () => Get.toNamed(
                                        AppRoutes.attributeAddEdit,
                                        arguments: attr,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline,
                                          size: 16,
                                          color: Color(0xFFEF4444)),
                                      onPressed: () =>
                                          ctrl.delete(attr.id),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    )),
                  ),
                ],
              ),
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