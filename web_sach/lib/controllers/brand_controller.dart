import 'package:get/get.dart';
import '../data/models/brand_model.dart';
import '../data/services/brand_service.dart';

class BrandController extends GetxController {
  final BrandService _service = BrandService();
  final RxList<BrandModel> brands = <BrandModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    brands.value = await _service.getAll();
    isLoading.value = false;
  }

  Future<void> add(BrandModel b) async {
    await _service.add(b);
    await load();
  }

  // ← đổi tên
  Future<void> updateBrand(String id, BrandModel b) async {
    await _service.update(id, b);
    await load();
  }

  Future<void> delete(String id) async {
    await _service.delete(id);
    await load();
  }

  Future<void> seed() async {
    await _service.seedData();
    await load();
  }
}