class ProductReviewModel {
  final String id;
  final String userId;
  final String userName;
  final String productId;
  final String productName;
  final double rating;
  final String comment;
  final DateTime createdAt;

  ProductReviewModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.productId,
    this.productName = '',
    required this.rating,
    required this.comment,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ProductReviewModel.fromMap(Map<String, dynamic> map, String id) =>
      ProductReviewModel(
        id: id,
        userId: map['userId'] ?? '',
        userName: map['userName'] ?? '',
        productId: map['productId'] ?? '',
        productName: map['productName'] ?? '',
        rating: (map['rating'] ?? 0).toDouble(),
        comment: map['comment'] ?? '',
        createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
      );
}