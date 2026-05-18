import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order_model.dart';

class OrderService {
  final _col = FirebaseFirestore.instance.collection('orders');

  Future<List<OrderModel>> getAll({String? search}) async {
    final snap = await _col.get();
    List<OrderModel> list =
    snap.docs.map((d) => OrderModel.fromMap(d.data(), d.id)).toList();
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    if (search != null && search.isNotEmpty) {
      final q = search.toLowerCase();
      list = list
          .where((o) =>
      o.id.toLowerCase().contains(q) ||
          o.customerName.toLowerCase().contains(q))
          .toList();
    }
    return list;
  }

  Future<OrderModel?> getById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return OrderModel.fromMap(doc.data()!, doc.id);
  }

  Future<void> updateStatus(String id, String status) =>
      _col.doc(id).update({'status': status});

  Future<void> updatePaymentStatus(String id, String status) =>
      _col.doc(id).update({'paymentStatus': status});

  Future<void> delete(String id) => _col.doc(id).delete();
}