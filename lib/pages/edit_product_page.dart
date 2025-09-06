// lib/pages/edit_product_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

class EditProductPage extends StatefulWidget {
  final Product product;

  EditProductPage({required this.product});

  @override
  _EditProductPageState createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  late String _selectedCategory;

  final List<String> _categories = [
    'Electronics',
    'Clothing',
    'Books',
    'Furniture',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    // Pre-fill the text fields with the product's current data
    _titleController.text = widget.product.title;
    _descriptionController.text = widget.product.description;
    _priceController.text = widget.product.price.toString();
    _selectedCategory = widget.product.category;
  }

  void _updateListing() {
    final updatedProduct = Product(
      id: widget.product.id,
      title: _titleController.text,
      description: _descriptionController.text,
      category: _selectedCategory,
      price: double.tryParse(_priceController.text) ?? 0.0,
      imageUrl: widget.product.imageUrl, // Keep the same image placeholder
    );

    // Call the update method from ProductService
    Provider.of<ProductService>(
      context,
      listen: false,
    ).updateProduct(updatedProduct);

    // Navigate back to the My Listings page
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Product')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(labelText: 'Product Title'),
              ),
              TextField(
                controller: _descriptionController,
                decoration: InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              TextField(
                controller: _priceController,
                decoration: InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: InputDecoration(labelText: 'Category'),
                items: _categories.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedCategory = newValue!;
                  });
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _updateListing,
                child: Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
