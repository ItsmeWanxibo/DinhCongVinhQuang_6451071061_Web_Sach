import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final current = Get.currentRoute;

    return Container(
      width: 220,
      color: const Color(0xFF1E293B),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.menu_book,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: 10),
                const Text(
                  'BOOK ADMIN',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),

          const Divider(color: Color(0xFF334155), height: 1),
          const SizedBox(height: 8),

          const _SidebarLabel('MAIN MENU'),
          _SidebarItem(
            icon: Icons.dashboard_outlined,
            label: 'Bảng điều khiển',
            route: AppRoutes.dashboard,
            current: current,
          ),
          _SidebarItem(
            icon: Icons.category_outlined,
            label: 'Danh mục sản phẩm',
            route: AppRoutes.categories,
            current: current,
          ),
          _SidebarItem(
            icon: Icons.tune_outlined,
            label: 'Danh mục thuộc tính',
            route: AppRoutes.attributes,
            current: current,
          ),
          _SidebarItem(
            icon: Icons.branding_watermark_outlined,
            label: 'Danh mục thương hiệu',
            route: AppRoutes.brands,
            current: current,
          ),
          _SidebarItem(
            icon: Icons.discount_outlined,
            label: 'Danh mục mã giảm giá',
            route: AppRoutes.coupons,
            current: current,
          ),
          _SidebarItem(
            icon: Icons.inventory_2_outlined,
            label: 'Sản phẩm',
            route: AppRoutes.products,
            current: current,
          ),
          _SidebarItem(
            icon: Icons.star_outline,
            label: 'Đánh giá',
            route: AppRoutes.reviews,
            current: current,
          ),

          const SizedBox(height: 8),
          const _SidebarLabel('SALES'),
          _SidebarItem(
            icon: Icons.receipt_long_outlined,
            label: 'Đơn hàng',
            route: AppRoutes.orders,
            current: current,
          ),
          _SidebarItem(
            icon: Icons.people_outline,
            label: 'Khách hàng',
            route: AppRoutes.customers,
            current: current,
          ),

          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('v1.0.0',
                style: TextStyle(color: Color(0xFF64748B), fontSize: 11)),
          ),
        ],
      ),
    );
  }
}

class _SidebarLabel extends StatelessWidget {
  final String text;
  const _SidebarLabel(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
    child: Text(
      text,
      style: const TextStyle(
        color: Color(0xFF64748B),
        fontSize: 10,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    ),
  );
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String route;
  final String current;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.route,
    required this.current,
  });

  bool get isActive => current == route;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.offAllNamed(route),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFF2563EB)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon,
                size: 18,
                color:
                isActive ? Colors.white : const Color(0xFF94A3B8)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: isActive
                      ? Colors.white
                      : const Color(0xFF94A3B8),
                  fontSize: 13,
                  fontWeight: isActive
                      ? FontWeight.w600
                      : FontWeight.normal,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}