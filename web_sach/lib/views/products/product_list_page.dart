import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/product_controller.dart';
import '../../routes/app_routes.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(ProductController());
    final fmt = NumberFormat('#,###');

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Product Inventory',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ElevatedButton.icon(
                onPressed: () {
                  ctrl.editingProduct.value = null;
                  Get.toNamed(AppRoutes.productForm);
                },
                icon: const Icon(Icons.add, size: 16, color: Colors.white),
                label: const Text('+ ADD PRODUCT',
                    style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB)),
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
              onChanged: (v) {
                ctrl.search.value = v;
                ctrl.load();
              },
              decoration: const InputDecoration(
                hintText: 'Search products...',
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
                        Expanded(flex: 3, child: Text('PRODUCT', style: _h)),
                        Expanded(flex: 1, child: Text('PRICE', style: _h)),
                        Expanded(flex: 1, child: Text('TYPE', style: _h)),
                        Expanded(flex: 1, child: Text('STOCK', style: _h)),
                        Expanded(flex: 1, child: Text('CÒN HÀNG', style: _h)),
                        Expanded(flex: 1, child: Text('VISIBLE', style: _h)),
                        Expanded(flex: 1, child: Text('STATUS', style: _h)),
                        SizedBox(width: 80, child: Text('ACTION', style: _h)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemCount: ctrl.products.length,
                      separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (ctx, i) {
                        final p = ctrl.products[i];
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
                                flex: 3,
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40, height: 50,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF1F5F9),
                                        borderRadius:
                                        BorderRadius.circular(6),
                                      ),
                                      child: const Icon(Icons.book,
                                          color: Color(0xFF94A3B8),
                                          size: 20),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(p.name,
                                              style: const TextStyle(
                                                  fontWeight:
                                                  FontWeight.w500,
                                                  fontSize: 13),
                                              maxLines: 2,
                                              overflow:
                                              TextOverflow.ellipsis),
                                          if (p.author.isNotEmpty)
                                            Text(p.author,
                                                style: const TextStyle(
                                                    fontSize: 11,
                                                    color:
                                                    Color(0xFF94A3B8))),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                      '\$${fmt.format(p.price)}',
                                      style: const TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFF2563EB),
                                          fontWeight: FontWeight.bold))),
                              Expanded(
                                  flex: 1,
                                  child: Text(p.type,
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF64748B)))),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: p.stock > 0
                                        ? const Color(0xFF10B981)
                                        .withOpacity(0.1)
                                        : const Color(0xFFEF4444)
                                        .withOpacity(0.1),
                                    borderRadius:
                                    BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    '${p.stock} In Stock',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: p.stock > 0
                                          ? const Color(0xFF10B981)
                                          : const Color(0xFFEF4444),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                  flex: 1,
                                  child: Icon(Icons.check_circle,
                                      color: const Color(0xFF10B981),
                                      size: 18)),
                              Expanded(
                                  flex: 1,
                                  child: Icon(
                                      p.isVisible
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      color: p.isVisible
                                          ? const Color(0xFF10B981)
                                          : Colors.grey,
                                      size: 18)),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: p.status == 'Published'
                                        ? const Color(0xFF10B981)
                                        .withOpacity(0.1)
                                        : Colors.grey.withOpacity(0.1),
                                    borderRadius:
                                    BorderRadius.circular(20),
                                  ),
                                  child: Text(p.status,
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: p.status == 'Published'
                                              ? const Color(0xFF10B981)
                                              : Colors.grey,
                                          fontWeight: FontWeight.bold)),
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
                                      onPressed: () {
                                        ctrl.editingProduct.value = p;
                                        Get.toNamed(AppRoutes.productForm);
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline,
                                          size: 16,
                                          color: Color(0xFFEF4444)),
                                      onPressed: () =>
                                          ctrl.delete(p.id),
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