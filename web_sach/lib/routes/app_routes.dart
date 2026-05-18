import 'package:get/get.dart';
import '../views/auth/login_page.dart';
import '../views/dashboard/dashboard_page.dart';
import '../views/cagetories/category_page.dart';
import '../views/attributes/attribute_page.dart';
import '../views/attributes/attribute_add_edit_page.dart';
import '../views/brands/brands_page.dart';
import '../views/coupons/coupons_page.dart';
import '../views/products/product_list_page.dart';
import '../views/products/product_form_page.dart';
import '../views/orders/orders_page.dart';
import '../views/orders/order_detail_page.dart';
import '../views/customers/customers_page.dart';
import '../views/customers/customer_detail_page.dart';
import '../views/product_review/all_review_screen.dart';
import '../views/layout/admin_layout.dart';

class AppRoutes {
  static const login = '/login';
  static const dashboard = '/dashboard';
  static const categories = '/cagetories';
  static const attributes = '/attributes';
  static const attributeAddEdit = '/attributes/add-edit';
  static const brands = '/brands';
  static const coupons = '/coupons';
  static const products = '/products';
  static const productForm = '/products/form';
  static const orders = '/orders';
  static const orderDetail = '/orders/detail';
  static const customers = '/customers';
  static const customerDetail = '/customers/detail';
  static const reviews = '/reviews';

  static final pages = [
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(
      name: dashboard,
      page: () => const AdminLayout(child: DashboardPage()),
    ),
    GetPage(
      name: categories,
      page: () => const AdminLayout(child: CategoryPage()),
    ),
    GetPage(
      name: attributes,
      page: () => const AdminLayout(child: AttributePage()),
    ),
    GetPage(
      name: attributeAddEdit,
      page: () => const AdminLayout(child: AttributeAddEditPage()),
    ),
    GetPage(
      name: brands,
      page: () => const AdminLayout(child: BrandsPage()),
    ),
    GetPage(
      name: coupons,
      page: () => const AdminLayout(child: CouponsPage()),
    ),
    GetPage(
      name: products,
      page: () => const AdminLayout(child: ProductListPage()),
    ),
    GetPage(
      name: productForm,
      page: () => const AdminLayout(child: ProductFormPage()),
    ),
    GetPage(
      name: orders,
      page: () => const AdminLayout(child: OrdersPage()),
    ),
    GetPage(
      name: orderDetail,
      page: () => const AdminLayout(child: OrderDetailPage()),
    ),
    GetPage(
      name: customers,
      page: () => const AdminLayout(child: CustomersPage()),
    ),
    GetPage(
      name: customerDetail,
      page: () => const AdminLayout(child: CustomerDetailPage()),
    ),
    GetPage(
      name: reviews,
      page: () => const AdminLayout(child: AllReviewScreen()),
    ),
  ];
}