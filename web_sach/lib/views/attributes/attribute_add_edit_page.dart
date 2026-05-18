import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/attribute_controller.dart';
import '../../data/models/attribute_model.dart';

class AttributeAddEditPage extends StatefulWidget {
  const AttributeAddEditPage({super.key});

  @override
  State<AttributeAddEditPage> createState() => _AttributeAddEditPageState();
}

class _AttributeAddEditPageState extends State<AttributeAddEditPage> {
  final _nameCtrl = TextEditingController();
  final _valueCtrl = TextEditingController();
  List<String> _values = [];
  AttributeModel? _editing;
  final _ctrl = Get.find<AttributeController>();

  @override
  void initState() {
    super.initState();
    _editing = Get.arguments as AttributeModel?;
    if (_editing != null) {
      _nameCtrl.text = _editing!.name;
      _values = List.from(_editing!.values);
    }
  }

  void _addValue() {
    final v = _valueCtrl.text.trim();
    if (v.isNotEmpty && !_values.contains(v)) {
      setState(() => _values.add(v));
      _valueCtrl.clear();
    }
  }

  Future<void> _save() async {
    if (_nameCtrl.text.trim().isEmpty) return;
    final model = AttributeModel(
      id: _editing?.id ?? '',
      name: _nameCtrl.text.trim(),
      values: _values,
    );
    if (_editing == null) {
      await _ctrl.add(model);
    } else {
      await _ctrl.updateAttribute(_editing!.id, model);  // ← mới
    }
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_editing == null ? 'Thêm thuộc tính' : 'Sửa thuộc tính',
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Tên thuộc tính',
                    style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                TextField(
                  controller: _nameCtrl,
                  decoration: InputDecoration(
                    hintText: 'Ví dụ: Bìa sách, Màu sắc...',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Giá trị',
                    style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _valueCtrl,
                        onSubmitted: (_) => _addValue(),
                        decoration: InputDecoration(
                          hintText: 'Nhập giá trị và nhấn Enter',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _addValue,
                      child: const Text('Thêm'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _values
                      .map((v) => Chip(
                    label: Text(v),
                    onDeleted: () =>
                        setState(() => _values.remove(v)),
                  ))
                      .toList(),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: () => Get.back(),
                      child: const Text('Hủy'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2563EB)),
                      child: const Text('Lưu',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}