import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_review_model.dart';

class ProductReviewService {
  final _col = FirebaseFirestore.instance.collection('reviews');

  Future<List<ProductReviewModel>> getAll() async {
    final snap = await _col.get();
    final list = snap.docs
        .map((d) => ProductReviewModel.fromMap(d.data(), d.id))
        .toList();
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  Future<void> delete(String id) => _col.doc(id).delete();
}