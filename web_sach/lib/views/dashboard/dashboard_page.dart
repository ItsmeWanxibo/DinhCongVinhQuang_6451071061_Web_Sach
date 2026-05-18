import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/order_controller.dart';
import 'package:intl/intl.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final productCtrl = Get.put(ProductController());
    final orderCtrl = Get.put(OrderController());

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Hệ Thống Quản Lý',
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B))),
          const SizedBox(height: 20),

          // Stats cards
          GetBuilder<ProductController>(
            builder: (ctrl) {
              final stats = ctrl.dashboardStats;
              final fmt = NumberFormat('#,###');
              return Row(
                children: [
                  _StatCard(
                    title: 'Tổng Doanh Thu',
                    value: fmt.format(stats['totalRevenue'] ?? 0),
                    icon: Icons.attach_money,
                    color: const Color(0xFF2563EB),
                  ),
                  const SizedBox(width: 16),
                  _StatCard(
                    title: 'Giá Trị TB',
                    value: fmt.format(stats['avgValue'] ?? 0),
                    icon: Icons.trending_up,
                    color: const Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 16),
                  _StatCard(
                    title: 'Tổng Đơn',
                    value: '${stats['totalOrders'] ?? 0}',
                    icon: Icons.receipt_long,
                    color: const Color(0xFF10B981),
                  ),
                  const SizedBox(width: 16),
                  _StatCard(
                    title: 'Đã Bán',
                    value: '${stats['delivered'] ?? 0}',
                    icon: Icons.done_all,
                    color: const Color(0xFF8B5CF6),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 24),

          // Charts
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Line chart
              Expanded(
                flex: 3,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Phân Tích Doanh Thu Theo Tuần',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 220,
                        child: LineChart(
                          LineChartData(
                            gridData: FlGridData(
                              show: true,
                              drawVerticalLine: false,
                              getDrawingHorizontalLine: (v) => FlLine(
                                color: const Color(0xFFE2E8F0),
                                strokeWidth: 1,
                              ),
                            ),
                            titlesData: FlTitlesData(
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  getTitlesWidget: (v, _) {
                                    const days = ['T2','T3','T4','T5','T6','T7','CN'];
                                    if (v.toInt() < days.length) {
                                      return Text(days[v.toInt()],
                                          style: const TextStyle(
                                              fontSize: 11,
                                              color: Color(0xFF94A3B8)));
                                    }
                                    return const Text('');
                                  },
                                  reservedSize: 28,
                                ),
                              ),
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 48,
                                  getTitlesWidget: (v, _) => Text(
                                    '${(v / 1000).toStringAsFixed(0)}K',
                                    style: const TextStyle(
                                        fontSize: 10,
                                        color: Color(0xFF94A3B8)),
                                  ),
                                ),
                              ),
                              rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false)),
                              topTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false)),
                            ),
                            borderData: FlBorderData(show: false),
                            lineBarsData: [
                              LineChartBarData(
                                spots: const [
                                  FlSpot(0, 120000),
                                  FlSpot(1, 180000),
                                  FlSpot(2, 250000),
                                  FlSpot(3, 330000),
                                  FlSpot(4, 200000),
                                  FlSpot(5, 280000),
                                  FlSpot(6, 80000),
                                ],
                                isCurved: true,
                                color: const Color(0xFF2563EB),
                                barWidth: 3,
                                dotData: const FlDotData(show: false),
                                belowBarData: BarAreaData(
                                  show: true,
                                  color: const Color(0xFF2563EB).withOpacity(0.08),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 16),

              // Pie chart
              Expanded(
                flex: 2,
                child: Obx(() {
                  final orders = orderCtrl.orders;
                  final delivered = orders.where((o) => o.status == 'delivered').length;
                  final shipping = orders.where((o) => o.status == 'shipping').length;
                  final cancelled = orders.where((o) => o.status == 'cancelled').length;
                  final pending = orders.length - delivered - shipping - cancelled;
                  final total = orders.length;

                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Thống Kê Trạng Thái',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 180,
                          child: total == 0
                              ? const Center(child: Text('Chưa có đơn hàng'))
                              : PieChart(PieChartData(
                            sectionsSpace: 2,
                            centerSpaceRadius: 40,
                            sections: [
                              PieChartSectionData(
                                value: delivered.toDouble(),
                                color: const Color(0xFF10B981),
                                title: delivered > 0
                                    ? '${(delivered / total * 100).round()}%'
                                    : '',
                                radius: 50,
                                titleStyle: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                              PieChartSectionData(
                                value: shipping.toDouble(),
                                color: const Color(0xFF8B5CF6),
                                title: shipping > 0
                                    ? '${(shipping / total * 100).round()}%'
                                    : '',
                                radius: 50,
                                titleStyle: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                              PieChartSectionData(
                                value: cancelled.toDouble(),
                                color: const Color(0xFFEF4444),
                                title: cancelled > 0
                                    ? '${(cancelled / total * 100).round()}%'
                                    : '',
                                radius: 50,
                                titleStyle: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                              PieChartSectionData(
                                value: pending.toDouble(),
                                color: const Color(0xFFF59E0B),
                                title: pending > 0
                                    ? '${(pending / total * 100).round()}%'
                                    : '',
                                radius: 50,
                                titleStyle: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                            ],
                          )),
                        ),
                        const SizedBox(height: 12),
                        _Legend(color: const Color(0xFF10B981), label: 'Delivered'),
                        _Legend(color: const Color(0xFF8B5CF6), label: 'Shipping'),
                        _Legend(color: const Color(0xFFEF4444), label: 'Cancelled'),
                        _Legend(color: const Color(0xFFF59E0B), label: 'Pending'),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Recent orders table
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('Đơn Hàng Gần Đây',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14)),
                ),
                Obx(() {
                  final recent = orderCtrl.orders.take(5).toList();
                  if (recent.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('Chưa có đơn hàng'),
                    );
                  }
                  return Table(
                    columnWidths: const {
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(2),
                      2: FlexColumnWidth(1),
                      3: FlexColumnWidth(1.5),
                      4: FlexColumnWidth(1.5),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(
                            color: Color(0xFFF8FAFC)),
                        children: [
                          _TableHeader('Order ID'),
                          _TableHeader('Khách hàng'),
                          _TableHeader('Số SP'),
                          _TableHeader('Trạng thái'),
                          _TableHeader('Tổng tiền'),
                        ],
                      ),
                      ...recent.map((o) => TableRow(
                        decoration: const BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    color: Color(0xFFF1F5F9)))),
                        children: [
                          _TableCell(
                              '#${o.id.substring(0, 8).toUpperCase()}',
                              color: const Color(0xFF2563EB)),
                          _TableCell(o.customerName.isNotEmpty
                              ? o.customerName
                              : o.customerEmail),
                          _TableCell('${o.items.length} sp'),
                          _TableCell(o.statusDisplay,
                              isStatus: true,
                              status: o.status),
                          _TableCell(
                              NumberFormat('#,###').format(o.totalAmount) +
                                  'đ'),
                        ],
                      )),
                    ],
                  );
                }),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 12)),
                Icon(icon, color: Colors.white54, size: 24),
              ],
            ),
            const SizedBox(height: 12),
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(
      children: [
        Container(
            width: 10,
            height: 10,
            decoration:
            BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label,
            style: const TextStyle(
                fontSize: 11, color: Color(0xFF64748B))),
      ],
    ),
  );
}

class _TableHeader extends StatelessWidget {
  final String text;
  const _TableHeader(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    child: Text(text,
        style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Color(0xFF64748B))),
  );
}

class _TableCell extends StatelessWidget {
  final String text;
  final Color? color;
  final bool isStatus;
  final String? status;
  const _TableCell(this.text,
      {this.color, this.isStatus = false, this.status});

  Color _statusColor() {
    switch (status) {
      case 'delivered': return const Color(0xFF10B981);
      case 'shipping': return const Color(0xFF8B5CF6);
      case 'cancelled': return const Color(0xFFEF4444);
      case 'confirmed': return const Color(0xFF2563EB);
      default: return const Color(0xFFF59E0B);
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: isStatus
        ? Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: _statusColor().withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text,
          style: TextStyle(
              color: _statusColor(),
              fontSize: 11,
              fontWeight: FontWeight.bold)),
    )
        : Text(text,
        style: TextStyle(
            fontSize: 13,
            color: color ?? const Color(0xFF374151))),
  );
}