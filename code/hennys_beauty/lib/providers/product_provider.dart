import 'package:flutter/material.dart';
import 'package:hennys_beauty/models/product.dart';
import 'package:hennys_beauty/services/api_service.dart';

// Manages the list of makeup products fetched from the Makeup API.

class ProductProvider extends ChangeNotifier {
  // The service used to fetch products from the Makeup API
  final ApiService _apiService = ApiService();

  // The list of products fetched from the API
  List<Product> _products = [];

  // Whether the products are still being fetched
  bool isLoading = false;

  // Error message if the API call fails
  String? error;

  // Returns a copy of the current products list
  List<Product> get products => List.from(_products);


  // Fetches makeup products from the API filtered by the user's quiz answers.
  // Parameters:
  //  - productTypes: the makeup categories the user picked in the quiz
  //  - tags: the preferences the user picked in the quiz
  Future<void> fetchProducts({
    List<String> productTypes = const [],
    List<String> tags = const [],
  }) async {
    isLoading = true;
    error = null;
    notifyListeners();

    _products = await _apiService.fetchProducts(
      productTypes: productTypes,
      tags: tags,
    );

    if (_products.isEmpty) {
      error = 'No products found. Try different preferences.';
    }

    isLoading = false;
    notifyListeners();
  }
}