class ProductModel {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String description;
  final int stock;
  final DateTime createdAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.stock,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    "name": name,
    "price": price,
    "imageUrl": imageUrl,
    "description": description,
    "stock": stock,
  };

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['_id'],
      name: map['name'],
      price: map['price'].toDouble(),
      imageUrl: map['imageUrl'],
      description: map['description'],
      stock: map['stock'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
