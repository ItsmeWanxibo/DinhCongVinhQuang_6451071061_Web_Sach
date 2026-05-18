import 'package:get/get.dart';
import '../data/models/coupon_model.dart';
import '../data/services/coupon_service.dart';

class CouponController extends GetxController {
  final CouponService _service = CouponService();
  final RxList<CouponModel> coupons = <CouponModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    coupons.value = await _service.getAll();
    isLoading.value = false;
  }

  Future<void> add(CouponModel c) async {
    await _service.add(c);
    await load();
  }

  // ← đổi tên
  Future<void> updateCoupon(String id, CouponModel c) async {
    await _service.update(id, c);
    await load();
  }

  Future<void> delete(String id) async {
    await _service.delete(id);
    await load();
  }
}