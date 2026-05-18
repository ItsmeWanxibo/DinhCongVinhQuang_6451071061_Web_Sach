import 'package:get/get.dart';
import '../data/models/attribute_model.dart';
import '../data/services/attribute_service.dart';

class AttributeController extends GetxController {
  final AttributeService _service = AttributeService();
  final RxList<AttributeModel> attributes = <AttributeModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString search = ''.obs;

  List<AttributeModel> get filtered => search.value.isEmpty
      ? attributes
      : attributes
      .where((a) =>
      a.name.toLowerCase().contains(search.value.toLowerCase()))
      .toList();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    attributes.value = await _service.getAll();
    isLoading.value = false;
  }

  Future<void> add(AttributeModel a) async {
    await _service.add(a);
    await load();
  }

  // ← đổi tên
  Future<void> updateAttribute(String id, AttributeModel a) async {
    await _service.update(id, a);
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