import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer_model.dart';
import '../models/order_model.dart';

class CustomerService {
  final _col = FirebaseFirestore.instance.collection('users');
  final _orders = FirebaseFirestore.instance.collection('orders');

  Future<List<CustomerModel>> getAll({String? search}) async {
    final snap = await _col.get();
    List<CustomerModel> list =
    snap.docs.map((d) => CustomerModel.fromMap(d.data(), d.id)).toList();
    if (search != null && search.isNotEmpty) {
      final q = search.toLowerCase();
      list = list
          .where((c) =>
      c.name.toLowerCase().contains(q) ||
          c.email.toLowerCase().contains(q) ||
          c.phone.contains(q))
          .toList();
    }
    return list;
  }

  Future<List<OrderModel>> getCustomerOrders(String uid) async {
    final snap = await _orders.where('userId', isEqualTo: uid).get();
    final list = snap.docs
        .map((d) => OrderModel.fromMap(d.data(), d.id))
        .toList();
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  Future<void> delete(String id) => _col.doc(id).delete();
}