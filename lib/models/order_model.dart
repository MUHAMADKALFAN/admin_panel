class OrderModel {
  final String id;

  final String customerName;
  final String mobile;
  final String address;
  final String pincode;
  final String location;

  final String status;
  final double totalAmount;

  final List<dynamic> products;

  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.customerName,
    required this.mobile,
    required this.address,
    required this.pincode,
    required this.location,
    required this.status,
    required this.totalAmount,
    required this.products,
    required this.createdAt,
  });

  OrderModel copyWith({
    String? id,
    String? customerName,
    String? mobile,
    String? address,
    String? pincode,
    String? location,
    String? status,
    double? totalAmount,
    List<dynamic>? products,
    DateTime? createdAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      mobile: mobile ?? this.mobile,
      address: address ?? this.address,
      pincode: pincode ?? this.pincode,
      location: location ?? this.location,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      products: products ?? this.products,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "products": products,
      "totalAmount": totalAmount,
      "customerName": customerName,
      "mobile": mobile,
      "address": address,
      "pincode": pincode,
      "location": location,
      "status": status,
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> m) {
    return OrderModel(
      id: m['_id'] ?? "",
      customerName: m['customerName'] ?? "",
      mobile: m['mobile'] ?? "",
      address: m['address'] ?? "",
      pincode: m['pincode'] ?? "",
      location: m['location'] ?? "",
      status: m['status'] ?? "pending",
      totalAmount: (m['totalAmount'] ?? 0).toDouble(),
      products: m['products'] ?? [],
      createdAt: m['createdAt'] != null
          ? DateTime.parse(m['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => toMap();

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      OrderModel.fromMap(json);
}
