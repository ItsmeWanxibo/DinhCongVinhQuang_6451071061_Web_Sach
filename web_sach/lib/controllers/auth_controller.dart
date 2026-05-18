import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/services/auth_service.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthService _service = AuthService();
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  bool get isLoggedIn => _service.currentUser != null;
  String get userEmail => _service.currentUser?.email ?? '';
  String get userName =>
      _service.currentUser?.displayName ?? userEmail.split('@').first;

  @override
  void onInit() {
    super.onInit();
    _service.authStateChanges.listen((user) {
      if (user != null) {
        Get.offAllNamed(AppRoutes.dashboard);
      } else {
        Get.offAllNamed(AppRoutes.login);
      }
    });
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      error.value = '';
      await _service.login(email, password);
    } on FirebaseAuthException catch (e) {
      error.value = _parseError(e.code);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async => _service.logout();

  String _parseError(String code) {
    switch (code) {
      case 'user-not-found': return 'Tài khoản không tồn tại';
      case 'wrong-password': return 'Mật khẩu không đúng';
      case 'invalid-email': return 'Email không hợp lệ';
      default: return 'Đăng nhập thất bại';
    }
  }
}