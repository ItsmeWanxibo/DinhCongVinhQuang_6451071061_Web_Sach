class BrandModel {
  final String id;
  final String name;
  final String logo;
  final List<String> categories;
  final bool isFeatured;
  final bool isActive;
  final DateTime updatedAt;

  BrandModel({
    required this.id,
    required this.name,
    this.logo = '',
    this.categories = const [],
    this.isFeatured = false,
    this.isActive = true,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  factory BrandModel.fromMap(Map<String, dynamic> map, String id) =>
      BrandModel(
        id: id,
        name: map['name'] ?? '',
        logo: map['logo'] ?? '',
        categories: List<String>.from(map['cagetories'] ?? []),
        isFeatured: map['isFeatured'] ?? false,
        isActive: map['isActive'] ?? true,
        updatedAt: map['updatedAt']?.toDate() ?? DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
    'name': name,
    'logo': logo,
    'cagetories': categories,
    'isFeatured': isFeatured,
    'isActive': isActive,
    'updatedAt': updatedAt,
  };
}