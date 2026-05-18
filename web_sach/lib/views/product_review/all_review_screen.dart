import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/product_review_controller.dart';

class AllReviewScreen extends StatelessWidget {
  const AllReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(ProductReviewController());
    final dateFmt = DateFormat('dd/MM/yyyy HH:mm');

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tất cả đánh giá',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: ctrl.load,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Obx(() => ctrl.isLoading.value
                ? const Center(child: CircularProgressIndicator())
                : ctrl.reviews.isEmpty
                ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star_border, size: 60, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('Chưa có đánh giá nào'),
                ],
              ),
            )
                : ListView.separated(
              itemCount: ctrl.reviews.length,
              separatorBuilder: (_, __) =>
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              itemBuilder: (_, i) {
                final r = ctrl.reviews[i];
                return Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor:
                        const Color(0xFF2563EB).withOpacity(0.1),
                        child: Text(
                          r.userName.isNotEmpty
                              ? r.userName[0].toUpperCase()
                              : 'U',
                          style: const TextStyle(
                              color: Color(0xFF2563EB),
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(r.userName,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14)),
                                const Spacer(),
                                Text(dateFmt.format(r.createdAt),
                                    style: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF94A3B8))),
                              ],
                            ),
                            if (r.productName.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text('Sản phẩm: ${r.productName}',
                                  style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF2563EB))),
                            ],
                            const SizedBox(height: 6),
                            Row(
                              children: List.generate(
                                5,
                                    (si) => Icon(
                                  si < r.rating.round()
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: const Color(0xFFF59E0B),
                                  size: 16,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(r.comment,
                                style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF374151))),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline,
                            size: 18, color: Color(0xFFEF4444)),
                        onPressed: () => ctrl.delete(r.id),
                      ),
                    ],
                  ),
                );
              },
            )),
          ),
        ],
      ),
    );
  }
}