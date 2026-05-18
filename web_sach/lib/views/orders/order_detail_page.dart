import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/order_controller.dart';
import '../../data/services/order_service.dart';
import '../../data/models/order_model.dart';

class OrderDetailPage extends StatefulWidget {
  const OrderDetailPage({super.key});

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  final _ctrl = Get.find<OrderController>();
  final _service = OrderService();
  OrderModel? _order;
  bool _loading = true;

  final List<String> _statuses = [
    'pending', 'confirmed', 'shipping', 'delivered', 'cancelled', 'refunded'
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final id = Get.arguments as String?;
    if (id == null) { setState(() => _loading = false); return; }
    final o = await _service.getById(id);
    setState(() { _order = o; _loading = false; });
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'delivered': return const Color(0xFF10B981);
      case 'shipping': return const Color(0xFF8B5CF6);
      case 'cancelled': return const Color(0xFFEF4444);
      case 'refunded': return const Color(0xFFF59E0B);
      case 'confirmed': return const Color(0xFF2563EB);
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_order == null) return const Center(child: Text('Không tìm thấy'));

    final o = _order!;
    final fmt = NumberFormat('#,###');
    final dateFmt = DateFormat('dd/MM/yyyy HH:mm');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
              ),
              Text('Chi tiết đơn hàng #${o.id.substring(0, 8).toUpperCase()}',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    // Order info
                    _card(
                      title: 'ĐƠN HÀNG: #${o.id.substring(0, 8).toUpperCase()}',
                      color: const Color(0xFF2563EB),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _row('Ngày đặt:', dateFmt.format(o.createdAt)),
                          _row('Số lượng:', '${o.items.length} sản phẩm'),
                          _row('Tổng thanh toán:',
                              '${fmt.format(o.totalAmount)}đ',
                              bold: true),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Products
                    _card(
                      title: 'Sản phẩm đã mua',
                      child: Column(
                        children: [
                          // Header
                          const Row(
                            children: [
                              Expanded(flex: 3, child: Text('SẢN PHẨM', style: _h2)),
                              Expanded(flex: 1, child: Text('ĐƠN GIÁ', style: _h2)),
                              Expanded(flex: 1, child: Text('SL', style: _h2)),
                              Expanded(flex: 1, child: Text('TỔNG', style: _h2)),
                            ],
                          ),
                          const Divider(),
                          ...o.items.map((item) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 36, height: 46,
                                        color: const Color(0xFFF1F5F9),
                                        child: const Icon(Icons.book,
                                            size: 20,
                                            color: Color(0xFF94A3B8)),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(item.name,
                                            style: const TextStyle(
                                                fontSize: 13)),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                    flex: 1,
                                    child: Text(
                                        '${fmt.format(item.price)}đ',
                                        style: const TextStyle(
                                            fontSize: 12))),
                                Expanded(
                                    flex: 1,
                                    child: Text('x${item.quantity}',
                                        style: const TextStyle(
                                            fontSize: 12))),
                                Expanded(
                                    flex: 1,
                                    child: Text(
                                        '${fmt.format(item.subtotal)}đ',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12))),
                              ],
                            ),
                          )),
                          const Divider(),
                          _summaryRow('Tạm tính',
                              '${fmt.format(o.totalAmount + o.discount)}đ'),
                          if (o.discount > 0)
                            _summaryRow('Giảm giá Coupon',
                                '-${fmt.format(o.discount)}đ',
                                color: Colors.red),
                          _summaryRow('Phí vận chuyển',
                              o.shippingFee > 0
                                  ? '${fmt.format(o.shippingFee)}đ'
                                  : 'Miễn phí',
                              color: Colors.green),
                          _summaryRow('Thuế',
                              '${fmt.format(o.tax)}đ'),
                          const Divider(),
                          _summaryRow('Tổng cộng',
                              '${fmt.format(o.totalAmount)}đ',
                              bold: true, large: true),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Payment info
                    _card(
                      title: 'Giao dịch (${o.paymentMethod})',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text('Trạng thái: '),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: o.paymentStatus == 'paid'
                                      ? Colors.green.withOpacity(0.1)
                                      : Colors.orange.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  o.paymentStatus.toUpperCase(),
                                  style: TextStyle(
                                    color: o.paymentStatus == 'paid'
                                        ? Colors.green
                                        : Colors.orange,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          OutlinedButton(
                            onPressed: () async {
                              await _ctrl.updatePayment(
                                o.id,
                                o.paymentStatus == 'paid' ? 'pending' : 'paid',
                              );
                              await _load();
                            },
                            child: Text(o.paymentStatus == 'paid'
                                ? 'Đánh dấu chưa thanh toán'
                                : 'Cập nhật giao dịch'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),

              // Right
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    // Update status
                    _card(
                      title: 'Cập nhật đơn hàng',
                      child: Column(
                        children: [
                          DropdownButtonFormField<String>(
                            value: o.status,
                            decoration: const InputDecoration(
                                border: OutlineInputBorder()),
                            items: _statuses
                                .map((s) => DropdownMenuItem(
                              value: s,
                              child: Text(s.toUpperCase()),
                            ))
                                .toList(),
                            onChanged: (v) async {
                              if (v != null) {
                                await _ctrl.updateOrderStatus(o.id, v);  // ← mới
                                await _load();
                              }
                            },
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () async {
                                await _ctrl.updateOrderStatus(o.id, o.status);  // ← mới
                                Get.snackbar('Thành công', 'Đã cập nhật trạng thái');
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2563EB)),
                              child: const Text('Cập nhật trạng thái',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Customer info
                    _card(
                      title: 'Khách hàng',
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor:
                            const Color(0xFF2563EB).withOpacity(0.1),
                            child: Text(
                              o.customerName.isNotEmpty
                                  ? o.customerName[0].toUpperCase()
                                  : 'K',
                              style: const TextStyle(
                                  color: Color(0xFF2563EB),
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(o.customerName,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13)),
                                Text(o.customerEmail,
                                    style: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF64748B))),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Shipping
                    _card(
                      title: 'Địa chỉ giao hàng',
                      child: Row(
                        children: [
                          const Icon(Icons.location_on,
                              color: Colors.red, size: 16),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              o.shippingAddress.isNotEmpty
                                  ? o.shippingAddress
                                  : 'Chưa có địa chỉ',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Timeline
                    _card(
                      title: 'Lịch sử hoạt động',
                      child: Column(
                        children: [
                          _timelineItem(
                            '● Đơn hàng được khởi tạo',
                            'Khách hàng đã đặt Đơn thành công',
                            dateFmt.format(o.createdAt),
                            const Color(0xFF10B981),
                          ),
                          if (o.status != 'pending')
                            _timelineItem(
                              '● Trạng thái: ${o.statusDisplay}',
                              'Cập nhật bởi hệ thống',
                              dateFmt.format(DateTime.now()),
                              _statusColor(o.status),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _card({required String title, required Widget child, Color? color}) =>
      Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color ?? const Color(0xFFF8FAFC),
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12)),
              ),
              child: Row(
                children: [
                  if (color != null)
                    const Icon(Icons.receipt_long,
                        color: Colors.white, size: 16),
                  if (color != null) const SizedBox(width: 8),
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: color != null ? Colors.white : const Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
            ),
            Padding(padding: const EdgeInsets.all(16), child: child),
          ],
        ),
      );

  Widget _row(String label, String value, {bool bold = false}) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.white70)),
        const SizedBox(width: 8),
        Text(value,
            style: TextStyle(
                fontSize: 12,
                color: Colors.white,
                fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
      ],
    ),
  );

  Widget _summaryRow(String label, String value,
      {bool bold = false, bool large = false, Color? color}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight:
                    bold ? FontWeight.bold : FontWeight.normal)),
            Text(value,
                style: TextStyle(
                    fontSize: large ? 16 : 12,
                    fontWeight:
                    bold ? FontWeight.bold : FontWeight.normal,
                    color: color ?? const Color(0xFF1E293B))),
          ],
        ),
      );

  Widget _timelineItem(
      String title, String sub, String time, Color color) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 8, height: 8,
              margin: const EdgeInsets.only(top: 4, right: 8),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 12)),
                  Text(sub,
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xFF64748B))),
                  Text(time,
                      style: const TextStyle(
                          fontSize: 10, color: Color(0xFF94A3B8))),
                ],
              ),
            ),
          ],
        ),
      );
}

const _h2 = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.bold,
    color: Color(0xFF64748B),
    letterSpacing: 0.5);