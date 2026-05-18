class OrderItemModel {
  final String productId;
  final String name;
  final double price;
  final int quantity;
  final String image;

  OrderItemModel({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    this.image = '',
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> map) => OrderItemModel(
    productId: map['productId'] ?? '',
    name: map['name'] ?? '',
    price: (map['price'] ?? 0).toDouble(),
    quantity: map['quantity'] ?? 1,
    image: map['image'] ?? '',
  );

  Map<String, dynamic> toMap() => {
    'productId': productId,
    'name': name,
    'price': price,
    'quantity': quantity,
    'image': image,
  };

  double get subtotal => price * quantity;
}

class OrderModel {
  final String id;
  final String userId;
  final String customerName;
  final String customerEmail;
  String status; // pending|confirmed|shipping|delivered|cancelled|refunded
  String paymentStatus; // pending|paid
  final List<OrderItemModel> items;
  final String shippingAddress;
  final double totalAmount;
  final double discount;
  final double shippingFee;
  final double tax;
  final String paymentMethod;
  final String couponCode;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.userId,
    this.customerName = '',
    this.customerEmail = '',
    this.status = 'pending',
    this.paymentStatus = 'pending',
    this.items = const [],
    this.shippingAddress = '',
    this.totalAmount = 0,
    this.discount = 0,
    this.shippingFee = 0,
    this.tax = 0,
    this.paymentMethod = 'cash',
    this.couponCode = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory OrderModel.fromMap(Map<String, dynamic> map, String id) =>
      OrderModel(
        id: id,
        userId: map['userId'] ?? '',
        customerName: map['customerName'] ?? '',
        customerEmail: map['customerEmail'] ?? '',
        status: map['status'] ?? 'pending',
        paymentStatus: map['paymentStatus'] ?? 'pending',
        items: (map['items'] as List? ?? [])
            .map((i) => OrderItemModel.fromMap(i))
            .toList(),
        shippingAddress: map['shippingAddress'] ?? '',
        totalAmount: (map['totalAmount'] ?? 0).toDouble(),
        discount: (map['discount'] ?? 0).toDouble(),
        shippingFee: (map['shippingFee'] ?? 0).toDouble(),
        tax: (map['tax'] ?? 0).toDouble(),
        paymentMethod: map['paymentMethod'] ?? 'cash',
        couponCode: map['couponCode'] ?? '',
        createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'customerName': customerName,
    'customerEmail': customerEmail,
    'status': status,
    'paymentStatus': paymentStatus,
    'items': items.map((i) => i.toMap()).toList(),
    'shippingAddress': shippingAddress,
    'totalAmount': totalAmount,
    'discount': discount,
    'shippingFee': shippingFee,
    'tax': tax,
    'paymentMethod': paymentMethod,
    'couponCode': couponCode,
    'createdAt': createdAt,
  };

  String get statusDisplay {
    switch (status) {
      case 'pending': return 'PENDING';
      case 'confirmed': return 'CONFIRMED';
      case 'shipping': return 'SHIPPING';
      case 'delivered': return 'DELIVERED';
      case 'cancelled': return 'CANCELLED';
      case 'refunded': return 'REFUNDED';
      default: return status.toUpperCase();
    }
  }
}