import 'package:get/get.dart';
import '../data/models/product_model.dart';
import '../data/services/product_service.dart';

class ProductController extends GetxController {
  final ProductService _service = ProductService();
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString search = ''.obs;
  final Rx<ProductModel?> editingProduct = Rx<ProductModel?>(null);
  Map<String, dynamic> dashboardStats = {};

  @override
  void onInit() {
    super.onInit();
    load();
    loadStats();
  }

  Future<void> load() async {
    isLoading.value = true;
    products.value = await _service.getAll(search: search.value);
    isLoading.value = false;
  }

  Future<void> loadStats() async {
    dashboardStats = await _service.getDashboardStats();
    update();
  }

  Future<void> add(ProductModel p) async {
    await _service.add(p);
    await load();
  }

  Future<void> update2(String id, ProductModel p) async {
    await _service.update(id, p);
    await load();
  }

  Future<void> delete(String id) async {
    await _service.delete(id);
    await load();
  }
}