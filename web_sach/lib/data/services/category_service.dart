import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category_model.dart';

class CategoryService {
  final _col = FirebaseFirestore.instance.collection('cagetories');

  Future<List<CategoryModel>> getAll() async {
    final snap = await _col.orderBy('name').get();
    return snap.docs.map((d) => CategoryModel.fromMap(d.data(), d.id)).toList();
  }

  Future<void> add(CategoryModel c) => _col.add(c.toMap());

  Future<void> update(String id, CategoryModel c) =>
      _col.doc(id).update(c.toMap());

  Future<void> delete(String id) => _col.doc(id).delete();

  Future<void> seedData() async {
    final cats = [
      {'name': 'Kỹ năng sống', 'isFeatured': true, 'isActive': true},
      {'name': 'Tiểu thuyết', 'isFeatured': true, 'isActive': true},
      {'name': 'Giáo trình', 'isFeatured': false, 'isActive': true},
      {'name': 'Khoa học', 'isFeatured': true, 'isActive': true},
      {'name': 'Văn phòng phẩm', 'isFeatured': false, 'isActive': true},
    ];
    for (final c in cats) {
      await _col.add({...c, 'image': '', 'updatedAt': DateTime.now()});
    }
  }
}