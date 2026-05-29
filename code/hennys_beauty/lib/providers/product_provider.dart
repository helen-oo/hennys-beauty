import 'package:flutter/material.dart';
import 'package:hennys_beauty/models/product.dart';

// Manages the list of skincare products fetched from the API.

class ProductProvider extends ChangeNotifier {
  // The list of products fetched from the API
  List<Product> _products = [];

  // Whether the products are still being fetched
  bool isLoading = false;

  // Error message if the API call fails
  String? error;

  // Returns a copy of the current products list
  List<Product> get products => List.from(_products);


  // Fetches skincare products from the API.
  Future<void> fetchProducts() async {
    isLoading = true;
    error = null;
    notifyListeners();

    // Placeholder — Jenny will replace this with the actual API call
    _products = [];
    isLoading = false;
    notifyListeners();
  }
}