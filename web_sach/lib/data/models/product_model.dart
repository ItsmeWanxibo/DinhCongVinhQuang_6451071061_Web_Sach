class ProductModel {
  final String id;
  final String name;
  final double price;
  final double originalPrice;
  final String category;
  final String brand;
  final String author;
  final List<String> images;
  final String description;
  final int stock;
  final bool isVisible;
  final String status; // 'Published' | 'Draft'
  final String type; // 'simple' | 'variable'
  final double rating;
  final int reviewCount;
  final DateTime updatedAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.originalPrice = 0,
    this.category = '',
    this.brand = '',
    this.author = '',
    this.images = const [],
    this.description = '',
    this.stock = 0,
    this.isVisible = true,
    this.status = 'Published',
    this.type = 'simple',
    this.rating = 0,
    this.reviewCount = 0,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  factory ProductModel.fromMap(Map<String, dynamic> map, String id) =>
      ProductModel(
        id: id,
        name: map['name'] ?? '',
        price: (map['price'] ?? 0).toDouble(),
        originalPrice: (map['originalPrice'] ?? 0).toDouble(),
        category: map['category'] ?? '',
        brand: map['brand'] ?? '',
        author: map['author'] ?? '',
        images: List<String>.from(map['images'] ?? []),
        description: map['description'] ?? '',
        stock: map['stock'] ?? 0,
        isVisible: map['isVisible'] ?? true,
        status: map['status'] ?? 'Published',
        type: map['type'] ?? 'simple',
        rating: (map['rating'] ?? 0).toDouble(),
        reviewCount: map['reviewCount'] ?? 0,
        updatedAt: map['updatedAt']?.toDate() ?? DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
    'name': name,
    'price': price,
    'originalPrice': originalPrice,
    'category': category,
    'brand': brand,
    'author': author,
    'images': images,
    'description': description,
    'stock': stock,
    'isVisible': isVisible,
    'status': status,
    'type': type,
    'rating': rating,
    'reviewCount': reviewCount,
    'updatedAt': updatedAt,
  };

  String get firstImage => images.isNotEmpty ? images.first : '';
  bool get hasDiscount => originalPrice > price && originalPrice > 0;
}