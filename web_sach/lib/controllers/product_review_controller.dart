import 'package:get/get.dart';
import '../data/models/product_review_model.dart';
import '../data/services/product_review_service.dart';

class ProductReviewController extends GetxController {
  final ProductReviewService _service = ProductReviewService();
  final RxList<ProductReviewModel> reviews = <ProductReviewModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    reviews.value = await _service.getAll();
    isLoading.value = false;
  }

  Future<void> delete(String id) async {
    await _service.delete(id);
    await load();
  }
}