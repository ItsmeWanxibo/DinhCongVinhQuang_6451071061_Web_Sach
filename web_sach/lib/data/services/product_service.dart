import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class ProductService {
  final _col = FirebaseFirestore.instance.collection('products');

  Future<List<ProductModel>> getAll({String? search}) async {
    final snap = await _col.orderBy('updatedAt', descending: true).get();
    List<ProductModel> list =
    snap.docs.map((d) => ProductModel.fromMap(d.data(), d.id)).toList();
    if (search != null && search.isNotEmpty) {
      final q = search.toLowerCase();
      list = list
          .where((p) =>
      p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q))
          .toList();
    }
    return list;
  }

  Future<void> add(ProductModel p) => _col.add(p.toMap());
  Future<void> update(String id, ProductModel p) =>
      _col.doc(id).update(p.toMap());
  Future<void> delete(String id) => _col.doc(id).delete();

  Future<Map<String, dynamic>> getDashboardStats() async {
    final products = await _col.get();
    double totalRevenue = 0;
    int totalOrders = 0;

    final orders =
    await FirebaseFirestore.instance.collection('orders').get();
    totalOrders = orders.docs.length;

    int delivered = 0;
    for (final o in orders.docs) {
      final data = o.data();
      if (data['status'] == 'delivered') {
        delivered++;
        totalRevenue += (data['totalAmount'] ?? 0).toDouble();
      }
    }

    return {
      'totalRevenue': totalRevenue,
      'avgValue': totalOrders > 0 ? totalRevenue / totalOrders : 0,
      'totalOrders': totalOrders,
      'delivered': delivered,
    };
  }
}