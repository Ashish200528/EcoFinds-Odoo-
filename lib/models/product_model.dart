// lib/models/product_model.dart

class Product {
  final String id;
  final String title;
  final String description;
  final String category;
  final double price;
  final String imageUrl; // Added for the placeholder image

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      price: json['price'].toDouble(),
      imageUrl: json['imageUrl'],
    );
  }
}
