import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hennys_beauty/models/product.dart';

// ignore_for_file: avoid_print

// Fetches makeup products from the Makeup API (makeup-api.herokuapp.com).
// Filters results by product type and preference tags based on the user's
// quiz answers stored in UserProfile.

class ApiService {
  // The base URL for the Makeup API
  static const String _baseUrl =
      'https://makeup-api.herokuapp.com/api/v1/products.json';


  // Fetches a list of products from the Makeup API, filtered by product type and tags.
  // Parameters:
  // - productTypes: the makeup categories to fetch
  // - tags: the preference tags to filter by
  // Returns:
  // - a list of Products matching the selected categories and tags, or an empty list if the fetch failed
  Future<List<Product>> fetchProducts({
    List<String> productTypes = const [],
    List<String> tags = const [],
  }) async {
    // A shared Client is reused across per type requests for better performance
    final client = http.Client();
    try {
      final List<dynamic> combined = [];

      if (productTypes.isEmpty) {
        // No category filters, so fetch all products in one request
        final res = await client.get(Uri.parse(_baseUrl));
        combined.addAll(jsonDecode(res.body) as List<dynamic>);
      } else {
        // API only accepts one product_type per request,
        // so each selected category is fetched separately and combined
        final res = await Future.wait(
          productTypes.map(
            (type) => client.get(
                Uri.parse('$_baseUrl?product_type=$type'),
            )),
        );
        for (final r in res) {
          combined.addAll(jsonDecode(r.body) as List<dynamic>);
        }
      }
      // Filter by the user's tag preferences
      final filtered = _filterByTags(combined, tags);
      // Parse each map into a Product and remove any with a missing name or image
      return filtered
          .map((json) => Product.fromJson(json))
          .where((p) => p.name.isNotEmpty && p.imageUrl.isNotEmpty)
          .toList();
    } catch (e) {
      print('Failed to fetch products: $e');
      return [];
    } finally {
      client.close();
    }
  }


  // Filters a raw JSON product list by the user's selected tag preferences.
  // If no tags were selected, returns the full list unchanged.
  // Parameters:
  // - rawProducts: the list of product maps returned by the API before parsing
  // - tags: the user's selected preference tags to filter by
  // Returns:
  // - only the products that match at least one of the selected tags
  List<dynamic> _filterByTags(List<dynamic> rawProducts, List<String> tags) {
    if (tags.isEmpty) return rawProducts;

    return rawProducts.where((json) {
      // Get this product's tags from the raw JSON
      final rawTags = json['tag_list'] as List<dynamic>? ?? [];

      // Convert to lowercase strings for case-insensitive comparison
      final productTags =
          rawTags.map((t) => t.toString().toLowerCase()).toList();

      // Keep this product if any of the user's tags match
      return tags.any((tag) => productTags.contains(tag.toLowerCase()));
    }).toList();
  }
}
