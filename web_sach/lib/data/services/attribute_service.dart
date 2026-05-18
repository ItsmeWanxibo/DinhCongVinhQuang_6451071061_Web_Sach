import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/attribute_model.dart';

class AttributeService {
  final _col = FirebaseFirestore.instance.collection('attributes');

  Future<List<AttributeModel>> getAll() async {
    final snap = await _col.get();
    return snap.docs
        .map((d) => AttributeModel.fromMap(d.data(), d.id))
        .toList();
  }

  Future<void> add(AttributeModel a) => _col.add(a.toMap());
  Future<void> update(String id, AttributeModel a) =>
      _col.doc(id).update(a.toMap());
  Future<void> delete(String id) => _col.doc(id).delete();

  Future<void> seedData() async {
    final attrs = [
      {'name': 'Bìa sách', 'values': ['Bìa mềm', 'Bìa cứng'], 'isActive': true},
      {'name': 'Màu sắc', 'values': ['Đỏ', 'Xanh', 'Đen', 'Trắng'], 'isActive': true},
      {'name': 'Kích cỡ', 'values': ['A4', 'A5', 'B5'], 'isActive': true},
    ];
    for (final a in attrs) {
      await _col.add({...a, 'updatedAt': DateTime.now()});
    }
  }
}