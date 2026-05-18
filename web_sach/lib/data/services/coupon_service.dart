import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/coupon_model.dart';

class CouponService {
  final _col = FirebaseFirestore.instance.collection('coupons');

  Future<List<CouponModel>> getAll() async {
    final snap = await _col.get();
    return snap.docs
        .map((d) => CouponModel.fromMap(d.data(), d.id))
        .toList();
  }

  Future<void> add(CouponModel c) => _col.add(c.toMap());
  Future<void> update(String id, CouponModel c) =>
      _col.doc(id).update(c.toMap());
  Future<void> delete(String id) => _col.doc(id).delete();
}