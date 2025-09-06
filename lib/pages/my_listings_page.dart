// lib/pages/my_listings_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';
import 'edit_product_page.dart';

class MyListingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // We use a Consumer to listen for changes in the ProductService
    return Scaffold(
      appBar: AppBar(title: Text('My Listings')),
      body: Consumer<ProductService>(
        builder: (context, productService, child) {
          // A placeholder for fetching only the user's products
          // In a real app, this would be a backend call.
          final userListings =
              productService.products; // For now, we'll show all products

          if (userListings.isEmpty) {
            return Center(child: Text('You have no listings.'));
          }

          return ListView.builder(
            itemCount: userListings.length,
            itemBuilder: (context, index) {
              final product = userListings[index];
              return Card(
                elevation: 2,
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: Image.network(
                    product.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(product.title),
                  subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          // Navigate to the edit page with the product's data
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  EditProductPage(product: product),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          // Call the delete method from ProductService
                          productService.deleteProduct(product.id);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
