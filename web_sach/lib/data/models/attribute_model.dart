class AttributeModel {
  final String id;
  final String name;
  final List<String> values;
  final bool isActive;
  final DateTime updatedAt;

  AttributeModel({
    required this.id,
    required this.name,
    this.values = const [],
    this.isActive = true,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  factory AttributeModel.fromMap(Map<String, dynamic> map, String id) =>
      AttributeModel(
        id: id,
        name: map['name'] ?? '',
        values: List<String>.from(map['values'] ?? []),
        isActive: map['isActive'] ?? true,
        updatedAt: map['updatedAt']?.toDate() ?? DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
    'name': name,
    'values': values,
    'isActive': isActive,
    'updatedAt': updatedAt,
  };
}