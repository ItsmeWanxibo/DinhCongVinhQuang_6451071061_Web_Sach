import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/brand_model.dart';

class BrandService {
  final _col = FirebaseFirestore.instance.collection('brands');

  Future<List<BrandModel>> getAll() async {
    final snap = await _col.get();
    return snap.docs.map((d) => BrandModel.fromMap(d.data(), d.id)).toList();
  }

  Future<void> add(BrandModel b) => _col.add(b.toMap());
  Future<void> update(String id, BrandModel b) =>
      _col.doc(id).update(b.toMap());
  Future<void> delete(String id) => _col.doc(id).delete();

  Future<void> seedData() async {
    final brands = [
      {'name': 'NXB Kim Đồng', 'cagetories': ['Tiểu thuyết', 'Kỹ năng sống'], 'isFeatured': true, 'isActive': true},
      {'name': 'NXB Trẻ', 'cagetories': ['Giáo trình', 'Khoa học'], 'isFeatured': true, 'isActive': true},
      {'name': 'Thiên Long', 'cagetories': ['Văn phòng phẩm'], 'isFeatured': false, 'isActive': true},
      {'name': 'Hồng Hà', 'cagetories': ['Văn phòng phẩm'], 'isFeatured': false, 'isActive': true},
    ];
    for (final b in brands) {
      await _col.add({...b, 'logo': '', 'updatedAt': DateTime.now()});
    }
  }
}