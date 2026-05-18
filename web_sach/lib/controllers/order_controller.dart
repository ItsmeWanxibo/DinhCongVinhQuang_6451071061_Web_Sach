import 'package:get/get.dart';
import '../data/models/order_model.dart';
import '../data/services/order_service.dart';

class OrderController extends GetxController {
  final OrderService _service = OrderService();
  final RxList<OrderModel> orders = <OrderModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString search = ''.obs;
  final Rx<OrderModel?> selectedOrder = Rx<OrderModel?>(null);

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    orders.value = await _service.getAll(search: search.value);
    isLoading.value = false;
  }

  Future<void> loadById(String id) async {
    isLoading.value = true;
    selectedOrder.value = await _service.getById(id);
    isLoading.value = false;
  }

  // ← đổi tên
  Future<void> updateOrderStatus(String id, String status) async {
    await _service.updateStatus(id, status);
    await load();
    if (selectedOrder.value?.id == id) await loadById(id);
  }

  Future<void> updatePayment(String id, String status) async {
    await _service.updatePaymentStatus(id, status);
    await load();
  }

  Future<void> delete(String id) async {
    await _service.delete(id);
    await load();
  }
}