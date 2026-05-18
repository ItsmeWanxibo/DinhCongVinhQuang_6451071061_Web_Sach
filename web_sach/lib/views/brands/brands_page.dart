import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/brand_controller.dart';
import '../../controllers/category_controller.dart';
import '../../data/models/brand_model.dart';

class BrandsPage extends StatelessWidget {
  const BrandsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(BrandController());
    final catCtrl = Get.put(CategoryController());

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Brand Management',
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  OutlinedButton(onPressed: ctrl.seed, child: const Text('Seed')),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: () =>
                        _showDialog(context, ctrl, catCtrl),
                    icon: const Icon(Icons.add, size: 16, color: Colors.white),
                    label: const Text('ADD NEW BRAND',
                        style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB)),
                  ),
                ],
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
                        SizedBox(width: 60, child: Text('SEQ', style: _h)),
                        Expanded(flex: 2, child: Text('BRAND', style: _h)),
                        Expanded(flex: 3, child: Text('CATEGORIES', style: _h)),
                        Expanded(flex: 1, child: Text('FEATURED', style: _h)),
                        Expanded(flex: 1, child: Text('STATUS', style: _h)),
                        Expanded(flex: 1, child: Text('UPDATED', style: _h)),
                        SizedBox(width: 80, child: Text('ACTION', style: _h)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemCount: ctrl.brands.length,
                      separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (ctx, i) {
                        final brand = ctrl.brands[i];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 60,
                                child: Text('${i + 1}',
                                    style: const TextStyle(
                                        color: Color(0xFF64748B),
                                        fontSize: 13)),
                              ),
                              Expanded(
                                flex: 2,
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 16,
                                      backgroundColor:
                                      const Color(0xFF2563EB)
                                          .withOpacity(0.1),
                                      child: Text(
                                          brand.name[0].toUpperCase(),
                                          style: const TextStyle(
                                              color: Color(0xFF2563EB),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12)),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(brand.name,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13)),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: Wrap(
                                  spacing: 4,
                                  children: brand.categories
                                      .map((c) => Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFEFF6FF),
                                      borderRadius:
                                      BorderRadius.circular(4),
                                    ),
                                    child: Text(c,
                                        style: const TextStyle(
                                            fontSize: 11,
                                            color:
                                            Color(0xFF2563EB))),
                                  ))
                                      .toList(),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Icon(
                                  brand.isFeatured
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: const Color(0xFFF59E0B),
                                  size: 18,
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
                                  child: const Text('Active',
                                      style: TextStyle(
                                          color: Color(0xFF10B981),
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Text(
                                    DateFormat('dd/M/yyyy')
                                        .format(brand.updatedAt),
                                    style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF64748B))),
                              ),
                              SizedBox(
                                width: 80,
                                child: Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined,
                                          size: 16,
                                          color: Color(0xFF2563EB)),
                                      onPressed: () => _showDialog(
                                          context, ctrl, catCtrl, brand),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline,
                                          size: 16,
                                          color: Color(0xFFEF4444)),
                                      onPressed: () =>
                                          ctrl.delete(brand.id),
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

  void _showDialog(BuildContext context, BrandController ctrl,
      CategoryController catCtrl,
      [BrandModel? brand]) {
    final nameCtrl = TextEditingController(text: brand?.name ?? '');
    List<String> selectedCats = List.from(brand?.categories ?? []);
    bool isFeatured = brand?.isFeatured ?? false;

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(brand == null ? 'Thêm thương hiệu' : 'Sửa thương hiệu'),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Tên thương hiệu',
                      border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                const Text('Danh mục:',
                    style: TextStyle(fontWeight: FontWeight.w500)),
                ...catCtrl.categories.map((c) => CheckboxListTile(
                  title: Text(c.name),
                  value: selectedCats.contains(c.name),
                  onChanged: (v) {
                    setState(() {
                      if (v == true) {
                        selectedCats.add(c.name);
                      } else {
                        selectedCats.remove(c.name);
                      }
                    });
                  },
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                )),
                CheckboxListTile(
                  title: const Text('Nổi bật'),
                  value: isFeatured,
                  onChanged: (v) =>
                      setState(() => isFeatured = v ?? false),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: const Text('Hủy')),
            ElevatedButton(
              onPressed: () {
                final model = BrandModel(
                  id: brand?.id ?? '',
                  name: nameCtrl.text.trim(),
                  categories: selectedCats,
                  isFeatured: isFeatured,
                );
                if (brand == null) ctrl.add(model);
                else ctrl.updateBrand(brand.id, model);  // ← mới
                Get.back();
              },
              child: const Text('Lưu'),
            ),
          ],
        ),
      ),
    );
  }
}

const _h = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.bold,
    color: Color(0xFF64748B),
    letterSpacing: 0.5);