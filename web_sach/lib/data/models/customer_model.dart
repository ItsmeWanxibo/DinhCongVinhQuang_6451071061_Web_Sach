class CustomerModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String avatar;
  final int orderCount;
  final DateTime registerDate;

  CustomerModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone = '',
    this.avatar = '',
    this.orderCount = 0,
    DateTime? registerDate,
  }) : registerDate = registerDate ?? DateTime.now();

  factory CustomerModel.fromMap(Map<String, dynamic> map, String id) =>
      CustomerModel(
        id: id,
        name: map['fullName'] ?? map['name'] ?? '',
        email: map['email'] ?? '',
        phone: map['phone'] ?? '',
        avatar: map['avatar'] ?? '',
        orderCount: map['orderCount'] ?? 0,
        registerDate: map['createdAt']?.toDate() ?? DateTime.now(),
      );

  String get initial =>
      name.isNotEmpty ? name[0].toUpperCase() : email[0].toUpperCase();
}