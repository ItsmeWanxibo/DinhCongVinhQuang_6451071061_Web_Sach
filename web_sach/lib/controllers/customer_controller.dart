import 'package:get/get.dart';
import '../data/models/customer_model.dart';
import '../data/models/order_model.dart';
import '../data/services/customer_service.dart';

class CustomerController extends GetxController {
  final CustomerService _service = CustomerService();
  final RxList<CustomerModel> customers = <CustomerModel>[].obs;
  final RxList<OrderModel> customerOrders = <OrderModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString search = ''.obs;
  final Rx<CustomerModel?> selectedCustomer = Rx<CustomerModel?>(null);

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    customers.value = await _service.getAll(search: search.value);
    isLoading.value = false;
  }

  Future<void> loadCustomerOrders(String uid) async {
    customerOrders.value = await _service.getCustomerOrders(uid);
  }

  Future<void> delete(String id) async {
    await _service.delete(id);
    await load();
  }
}