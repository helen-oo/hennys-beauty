
// Represents a single makeup product returned from the API

class Product {
  // The unique identifier for this product
  final String id;

  // The name of the product
  final String name;

  // The brand of the product
  final String brand;

  // The URL of the product image
  final String imageUrl;

  // The category of the product
  final String category;

  // Preference tags from the API
  final List<String> tags;


  // Creates a Product with all of its identifying details.
  // Parameters:
  //  - id: unique identifier
  //  - name: display name of the product
  //  - brand: the brand name
  //  - imageUrl: link to the product image
  //  - category: product type
  //  - tags: preference tags from the API
  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.category,
    this.tags = const [],
  });


  // Creates a Product from a JSON map returned by the API.
  // Parameters:
  //  - json: a map of key-value pairs from the API response
  // Returns:
  //  - a Product with fields mapped from the API's field names
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      brand: json['brand'] ?? '',
      imageUrl: json['image_link'] ?? '',
      category: json['product_type'] ?? '',
      tags: (json['tag_list'] as List<dynamic>?)
        ?.map((t) => t.toString())
        .toList() ??
        [],
    );
  }
}