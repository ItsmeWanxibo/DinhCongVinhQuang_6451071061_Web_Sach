import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/category_controller.dart';
import '../../data/models/category_model.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(CategoryController());

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Product Categories',
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B))),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: ctrl.seed,
                    icon: const Icon(Icons.add_circle_outline, size: 16),
                    label: const Text('Seed Data'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: () => _showDialog(context, ctrl),
                    icon: const Icon(Icons.add, size: 16, color: Colors.white),
                    label: const Text('+ ADD CATEGORY',
                        style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Search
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
                hintText: 'Search cagetories by name...',
                hintStyle: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
                prefixIcon: Icon(Icons.search, size: 18,
                    color: Color(0xFF94A3B8)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Table
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Table header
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
                        SizedBox(width: 40, child: Text('')),
                        SizedBox(
                            width: 60,
                            child: Text('SEQ',
                                style: _headerStyle)),
                        Expanded(
                            flex: 3,
                            child: Text('CATEGORY',
                                style: _headerStyle)),
                        Expanded(
                            flex: 1,
                            child: Text('FEATURED',
                                style: _headerStyle)),
                        Expanded(
                            flex: 1,
                            child: Text('STATUS',
                                style: _headerStyle)),
                        Expanded(
                            flex: 1,
                            child: Text('UPDATED',
                                style: _headerStyle)),
                        SizedBox(
                            width: 80,
                            child: Text('ACTIONS',
                                style: _headerStyle)),
                      ],
                    ),
                  ),

                  // Rows
                  Expanded(
                    child: Obx(() => ctrl.isLoading.value
                        ? const Center(
                        child: CircularProgressIndicator())
                        : ListView.separated(
                      itemCount: ctrl.filtered.length,
                      separatorBuilder: (_, __) => const Divider(
                          height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (_, i) {
                        final cat = ctrl.filtered[i];
                        return _CategoryRow(
                          seq: i + 1,
                          category: cat,
                          onEdit: () =>
                              _showDialog(context, ctrl, cat),
                          onDelete: () => ctrl.delete(cat.id),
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

  void _showDialog(BuildContext context, CategoryController ctrl,
      [CategoryModel? cat]) {
    final nameCtrl = TextEditingController(text: cat?.name ?? '');
    bool isFeatured = cat?.isFeatured ?? false;
    bool isActive = cat?.isActive ?? true;

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(cat == null ? 'Thêm danh mục' : 'Sửa danh mục'),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Tên danh mục',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                CheckboxListTile(
                  title: const Text('Nổi bật'),
                  value: isFeatured,
                  onChanged: (v) =>
                      setState(() => isFeatured = v ?? false),
                  contentPadding: EdgeInsets.zero,
                ),
                CheckboxListTile(
                  title: const Text('Đang hoạt động'),
                  value: isActive,
                  onChanged: (v) =>
                      setState(() => isActive = v ?? true),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameCtrl.text.trim().isEmpty) return;
                final model = CategoryModel(
                  id: cat?.id ?? '',
                  name: nameCtrl.text.trim(),
                  isFeatured: isFeatured,
                  isActive: isActive,
                );
                if (cat == null) {
                  ctrl.add(model);
                } else {
                  ctrl.updateCategory(cat.id, model);  // ← mới
                }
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

const _headerStyle = TextStyle(
  fontSize: 11,
  fontWeight: FontWeight.bold,
  color: Color(0xFF64748B),
  letterSpacing: 0.5,
);

class _CategoryRow extends StatelessWidget {
  final int seq;
  final CategoryModel category;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _CategoryRow({
    required this.seq,
    required this.category,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Checkbox(value: false, onChanged: (_) {}),
          ),
          SizedBox(
            width: 60,
            child: Text('$seq',
                style: const TextStyle(color: Color(0xFF64748B),
                    fontSize: 13)),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: const Color(0xFF2563EB).withOpacity(0.1),
                  child: Text(category.name[0].toUpperCase(),
                      style: const TextStyle(
                          color: Color(0xFF2563EB),
                          fontWeight: FontWeight.bold,
                          fontSize: 13)),
                ),
                const SizedBox(width: 10),
                Text(category.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500, fontSize: 13)),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Icon(
              category.isFeatured ? Icons.star : Icons.star_border,
              color: category.isFeatured
                  ? const Color(0xFFF59E0B)
                  : Colors.grey,
              size: 18,
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: category.isActive
                    ? const Color(0xFF10B981).withOpacity(0.1)
                    : Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                category.isActive ? 'Active' : 'Inactive',
                style: TextStyle(
                  color: category.isActive
                      ? const Color(0xFF10B981)
                      : Colors.grey,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              DateFormat('dd/MM/yyyy').format(category.updatedAt),
              style: const TextStyle(
                  fontSize: 12, color: Color(0xFF64748B)),
            ),
          ),
          SizedBox(
            width: 80,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.edit_outlined,
                      size: 16, color: Color(0xFF2563EB)),
                  onPressed: onEdit,
                  tooltip: 'Sửa',
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline,
                      size: 16, color: Color(0xFFEF4444)),
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Xác nhận xóa'),
                      content: Text(
                          'Xóa danh mục "${category.name}"?'),
                      actions: [
                        TextButton(
                          onPressed: () => Get.back(),
                          child: const Text('Hủy'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Get.back();
                            onDelete();
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red),
                          child: const Text('Xóa',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                  tooltip: 'Xóa',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}