// lib/services/product_service.dart

import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductService extends ChangeNotifier {
  final List<Product> _products = [];
  bool _isLoading = false;
  bool _hasError = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;

  // Add the fetchProducts method
  void fetchProducts() {
    // This is a temporary placeholder. In a real app, you would make an
    // API call here to get products from your backend.
    _isLoading = true;
    notifyListeners();

    // Simulate a network delay
    Future.delayed(Duration(seconds: 2), () {
      // Temporary dummy products
      final dummyProducts = [
        Product(
          id: '1',
          title: 'Vintage Camera',
          description: 'A classic film camera in great condition.',
          category: 'Electronics',
          price: 150.0,
          imageUrl: 'https://via.placeholder.com/150',
        ),
        Product(
          id: '2',
          title: 'Designer Jeans',
          description: 'Barely worn, size 32.',
          category: 'Clothing',
          price: 45.0,
          imageUrl: 'https://via.placeholder.com/150',
        ),
      ];
      _products.clear();
      _products.addAll(dummyProducts);
      _isLoading = false;
      notifyListeners();
    });
  }

  // Add the addProduct method
  void addProduct(Product newProduct) {
    _products.add(newProduct);
    notifyListeners();
  }

  void updateProduct(Product updatedProduct) {
    final index = _products.indexWhere((p) => p.id == updatedProduct.id);
    if (index != -1) {
      _products[index] = updatedProduct;
      notifyListeners();
    }
  }

  void deleteProduct(String productId) {
    _products.removeWhere((p) => p.id == productId);
    notifyListeners();
  }
}
