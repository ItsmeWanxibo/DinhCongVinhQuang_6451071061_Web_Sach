class CouponModel {
  final String id;
  final String code;
  final double discountValue;
  final String type; // 'Percentage' | 'Flat'
  final String description;
  final bool isActive;
  final DateTime startDate;
  final DateTime endDate;

  CouponModel({
    required this.id,
    required this.code,
    required this.discountValue,
    this.type = 'Percentage',
    this.description = '',
    this.isActive = true,
    DateTime? startDate,
    DateTime? endDate,
  })  : startDate = startDate ?? DateTime.now(),
        endDate = endDate ?? DateTime.now().add(const Duration(days: 30));

  factory CouponModel.fromMap(Map<String, dynamic> map, String id) =>
      CouponModel(
        id: id,
        code: map['code'] ?? '',
        discountValue: (map['discountValue'] ?? 0).toDouble(),
        type: map['type'] ?? 'Percentage',
        description: map['description'] ?? '',
        isActive: map['isActive'] ?? true,
        startDate: map['startDate']?.toDate() ?? DateTime.now(),
        endDate: map['endDate']?.toDate() ??
            DateTime.now().add(const Duration(days: 30)),
      );

  Map<String, dynamic> toMap() => {
    'code': code,
    'discountValue': discountValue,
    'type': type,
    'description': description,
    'isActive': isActive,
    'startDate': startDate,
    'endDate': endDate,
  };
}