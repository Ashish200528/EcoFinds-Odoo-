// In lib/models/user_model.dart

class User {
  final String username;
  final String email;
  // Add other user properties as needed

  User({required this.username, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(username: json['username'], email: json['email']);
  }
}

// In lib/models/product_model.dart

class Product {
  final String title;
  final String description;
  final String category;
  final double price;
  // You'll likely need an image placeholder field as well.

  Product({
    required this.title,
    required this.description,
    required this.category,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      title: json['title'],
      description: json['description'],
      category: json['category'],
      price: json['price'].toDouble(),
    );
  }
}
