import 'package:get/get.dart';
import '../data/models/category_model.dart';
import '../data/services/category_service.dart';

class CategoryController extends GetxController {
  final CategoryService _service = CategoryService();
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString search = ''.obs;

  List<CategoryModel> get filtered => search.value.isEmpty
      ? categories
      : categories
      .where((c) =>
      c.name.toLowerCase().contains(search.value.toLowerCase()))
      .toList();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    categories.value = await _service.getAll();
    isLoading.value = false;
  }

  Future<void> add(CategoryModel c) async {
    await _service.add(c);
    await load();
    Get.snackbar('Thành công', 'Đã thêm danh mục "${c.name}"');
  }

  // ← đổi tên thành updateCategory
  Future<void> updateCategory(String id, CategoryModel c) async {
    await _service.update(id, c);
    await load();
    Get.snackbar('Thành công', 'Đã cập nhật danh mục');
  }

  Future<void> delete(String id) async {
    await _service.delete(id);
    await load();
    Get.snackbar('Đã xóa', 'Danh mục đã được xóa');
  }

  Future<void> seed() async {
    await _service.seedData();
    await load();
    Get.snackbar('Thành công', 'Đã thêm dữ liệu mẫu');
  }
}