
// Represents a single skincare product returned from the API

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


  // Creates a Product with all of its identifying details.
  // Parameters:
  //  - id: unique identifier
  //  - name: display name of the product
  //  - brand: the brand name
  //  - imageUrl: link to the product image
  //  - category: product type
  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.category,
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
    );
  }


  // Converts this Product to a JSON map for SharedPreferences storage.
  // Returns:
  //  - a map of key-value pairs representing this product
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'imageUrl': imageUrl,
      'category': category,
    };
  }
}