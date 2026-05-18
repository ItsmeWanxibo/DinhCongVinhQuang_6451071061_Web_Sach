import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/coupon_controller.dart';
import '../../data/models/coupon_model.dart';

class CouponsPage extends StatelessWidget {
  const CouponsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(CouponController());

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Coupon Management',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ElevatedButton.icon(
                onPressed: () => _showDialog(context, ctrl),
                icon: const Icon(Icons.add, size: 16, color: Colors.white),
                label: const Text('+ ADD COUPON',
                    style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB)),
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
                        SizedBox(width: 50, child: Text('SEQ', style: _h)),
                        Expanded(flex: 1, child: Text('COUPON', style: _h)),
                        Expanded(flex: 1, child: Text('DISCOUNT VALUE', style: _h)),
                        Expanded(flex: 1, child: Text('TYPE', style: _h)),
                        Expanded(flex: 2, child: Text('DESCRIPTION', style: _h)),
                        Expanded(flex: 1, child: Text('IS ACTIVE', style: _h)),
                        Expanded(flex: 1, child: Text('START DATE', style: _h)),
                        Expanded(flex: 1, child: Text('END DATE', style: _h)),
                        SizedBox(width: 80, child: Text('ACTION', style: _h)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemCount: ctrl.coupons.length,
                      separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (ctx, i) {
                        final c = ctrl.coupons[i];
                        final fmt = DateFormat('d/M/yyyy');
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
                                  flex: 1,
                                  child: Text(c.code,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13))),
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                      c.type == 'Percentage'
                                          ? '${c.discountValue.toInt()}%'
                                          : '${NumberFormat('#,###').format(c.discountValue)}đ',
                                      style: const TextStyle(fontSize: 13))),
                              Expanded(
                                  flex: 1,
                                  child: Text(c.type,
                                      style: const TextStyle(fontSize: 13))),
                              Expanded(
                                  flex: 2,
                                  child: Text(c.description,
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF64748B)),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis)),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: (c.isActive
                                        ? const Color(0xFF10B981)
                                        : Colors.grey)
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    c.isActive ? 'Active' : 'Inactive',
                                    style: TextStyle(
                                      color: c.isActive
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
                                  child: Text(fmt.format(c.startDate),
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF64748B)))),
                              Expanded(
                                  flex: 1,
                                  child: Text(fmt.format(c.endDate),
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF64748B)))),
                              SizedBox(
                                width: 80,
                                child: Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined,
                                          size: 16,
                                          color: Color(0xFF2563EB)),
                                      onPressed: () =>
                                          _showDialog(context, ctrl, c),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline,
                                          size: 16,
                                          color: Color(0xFFEF4444)),
                                      onPressed: () => ctrl.delete(c.id),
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

  void _showDialog(BuildContext context, CouponController ctrl,
      [CouponModel? coupon]) {
    final codeCtrl = TextEditingController(text: coupon?.code ?? '');
    final valueCtrl = TextEditingController(
        text: coupon?.discountValue.toString() ?? '');
    final descCtrl = TextEditingController(text: coupon?.description ?? '');
    String type = coupon?.type ?? 'Percentage';
    bool isActive = coupon?.isActive ?? true;

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(coupon == null ? 'Thêm mã giảm giá' : 'Sửa mã giảm giá'),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: codeCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Mã coupon', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: valueCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                            labelText: 'Giá trị',
                            border: OutlineInputBorder()),
                      ),
                    ),
                    const SizedBox(width: 8),
                    DropdownButton<String>(
                      value: type,
                      items: const [
                        DropdownMenuItem(
                            value: 'Percentage',
                            child: Text('Phần trăm')),
                        DropdownMenuItem(
                            value: 'Flat', child: Text('Cố định')),
                      ],
                      onChanged: (v) =>
                          setState(() => type = v ?? type),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Mô tả', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  title: const Text('Đang kích hoạt'),
                  value: isActive,
                  onChanged: (v) => setState(() => isActive = v ?? true),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: const Text('Hủy')),
            ElevatedButton(
              onPressed: () {
                if (codeCtrl.text.trim().isEmpty) return;
                final model = CouponModel(
                  id: coupon?.id ?? '',
                  code: codeCtrl.text.trim().toUpperCase(),
                  discountValue:
                  double.tryParse(valueCtrl.text) ?? 0,
                  type: type,
                  description: descCtrl.text.trim(),
                  isActive: isActive,
                );
                if (coupon == null) ctrl.add(model);
                else ctrl.updateCoupon(coupon.id, model);  // ← mới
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