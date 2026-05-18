class CategoryModel {
  final String id;
  final String name;
  final String image;
  final bool isFeatured;
  final bool isActive;
  final DateTime updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    this.image = '',
    this.isFeatured = false,
    this.isActive = true,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  factory CategoryModel.fromMap(Map<String, dynamic> map, String id) =>
      CategoryModel(
        id: id,
        name: map['name'] ?? '',
        image: map['image'] ?? '',
        isFeatured: map['isFeatured'] ?? false,
        isActive: map['isActive'] ?? true,
        updatedAt: map['updatedAt']?.toDate() ?? DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
    'name': name,
    'image': image,
    'isFeatured': isFeatured,
    'isActive': isActive,
    'updatedAt': updatedAt,
  };
}