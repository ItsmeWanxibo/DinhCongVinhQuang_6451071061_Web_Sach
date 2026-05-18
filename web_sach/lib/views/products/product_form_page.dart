import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/category_controller.dart';
import '../../controllers/brand_controller.dart';
import '../../data/models/product_model.dart';

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _ctrl = Get.find<ProductController>();
  final _catCtrl = Get.put(CategoryController());
  final _brandCtrl = Get.put(BrandController());

  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _origPriceCtrl = TextEditingController();
  final _authorCtrl = TextEditingController();
  final _stockCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String _category = '';
  String _brand = '';
  String _type = 'simple';
  String _status = 'Published';
  bool _isVisible = true;

  ProductModel? get _editing => _ctrl.editingProduct.value;

  @override
  void initState() {
    super.initState();
    if (_editing != null) {
      _nameCtrl.text = _editing!.name;
      _priceCtrl.text = _editing!.price.toString();
      _origPriceCtrl.text = _editing!.originalPrice.toString();
      _authorCtrl.text = _editing!.author;
      _stockCtrl.text = _editing!.stock.toString();
      _descCtrl.text = _editing!.description;
      _category = _editing!.category;
      _brand = _editing!.brand;
      _type = _editing!.type;
      _status = _editing!.status;
      _isVisible = _editing!.isVisible;
    }
  }

  Future<void> _save() async {
    if (_nameCtrl.text.trim().isEmpty) {
      Get.snackbar('Lỗi', 'Vui lòng nhập tên sản phẩm');
      return;
    }
    final model = ProductModel(
      id: _editing?.id ?? '',
      name: _nameCtrl.text.trim(),
      price: double.tryParse(_priceCtrl.text) ?? 0,
      originalPrice: double.tryParse(_origPriceCtrl.text) ?? 0,
      author: _authorCtrl.text.trim(),
      stock: int.tryParse(_stockCtrl.text) ?? 0,
      description: _descCtrl.text.trim(),
      category: _category,
      brand: _brand,
      type: _type,
      status: _status,
      isVisible: _isVisible,
    );
    if (_editing == null) {
      await _ctrl.add(model);
    } else {
      await _ctrl.update2(_editing!.id, model);
    }
    Get.back();
    Get.snackbar('Thành công',
        _editing == null ? 'Đã thêm sản phẩm' : 'Đã cập nhật sản phẩm');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_editing == null ? 'Thêm sản phẩm' : 'Sửa sản phẩm',
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left column
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Thông tin sản phẩm',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 16),
                      _field(_nameCtrl, 'Tên sản phẩm *'),
                      const SizedBox(height: 12),
                      _field(_authorCtrl, 'Tác giả / Thương hiệu'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                              child: _field(_priceCtrl, 'Giá bán *',
                                  type: TextInputType.number)),
                          const SizedBox(width: 12),
                          Expanded(
                              child: _field(
                                  _origPriceCtrl, 'Giá gốc',
                                  type: TextInputType.number)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _field(_stockCtrl, 'Tồn kho',
                          type: TextInputType.number),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _descCtrl,
                        maxLines: 5,
                        decoration: InputDecoration(
                          labelText: 'Mô tả',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Right column
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Phân loại',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),

                          // Category
                          Obx(() => DropdownButtonFormField<String>(
                            value: _category.isNotEmpty ? _category : null,
                            hint: const Text('Chọn danh mục'),
                            decoration: const InputDecoration(
                              labelText: 'Danh mục',
                              border: OutlineInputBorder(),
                            ),
                            items: _catCtrl.categories
                                .map((c) => DropdownMenuItem(
                              value: c.name,
                              child: Text(c.name),
                            ))
                                .toList(),
                            onChanged: (v) =>
                                setState(() => _category = v ?? ''),
                          )),
                          const SizedBox(height: 12),

                          // Brand
                          Obx(() => DropdownButtonFormField<String>(
                            value: _brand.isNotEmpty ? _brand : null,
                            hint: const Text('Chọn thương hiệu'),
                            decoration: const InputDecoration(
                              labelText: 'Thương hiệu',
                              border: OutlineInputBorder(),
                            ),
                            items: _brandCtrl.brands
                                .map((b) => DropdownMenuItem(
                              value: b.name,
                              child: Text(b.name),
                            ))
                                .toList(),
                            onChanged: (v) =>
                                setState(() => _brand = v ?? ''),
                          )),
                          const SizedBox(height: 12),

                          // Type
                          DropdownButtonFormField<String>(
                            value: _type,
                            decoration: const InputDecoration(
                              labelText: 'Loại',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(
                                  value: 'simple', child: Text('Simple')),
                              DropdownMenuItem(
                                  value: 'variable',
                                  child: Text('Variable')),
                            ],
                            onChanged: (v) =>
                                setState(() => _type = v ?? 'simple'),
                          ),
                          const SizedBox(height: 12),

                          // Status
                          DropdownButtonFormField<String>(
                            value: _status,
                            decoration: const InputDecoration(
                              labelText: 'Trạng thái',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(
                                  value: 'Published',
                                  child: Text('Published')),
                              DropdownMenuItem(
                                  value: 'Draft', child: Text('Draft')),
                            ],
                            onChanged: (v) =>
                                setState(() => _status = v ?? 'Published'),
                          ),
                          const SizedBox(height: 8),

                          SwitchListTile(
                            title: const Text('Hiển thị',
                                style: TextStyle(fontSize: 13)),
                            value: _isVisible,
                            onChanged: (v) =>
                                setState(() => _isVisible = v),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Get.back(),
                            child: const Text('Hủy'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _save,
                            style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2563EB)),
                            child: const Text('Lưu',
                                style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _field(TextEditingController ctrl, String label,
      {TextInputType type = TextInputType.text}) =>
      TextField(
        controller: ctrl,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
}