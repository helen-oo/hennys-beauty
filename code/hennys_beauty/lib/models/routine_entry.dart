
// Represents a single product entry saved in the user's skincare routine

class RoutineEntry {
  // The unique identifier for the product
  final String productId;

  // The name of the product
  final String productName;

  // The brand of the product
  final String productBrand;

  // The URL of the product image
  final String productImageUrl;

  // The category of the product
  final String productCategory;


  // Creates a RoutineEntry with all product details.
  // Parameters:
  //  - productId: unique identifier of the product
  //  - productName: display name of the product
  //  - productBrand: brand name of the product
  //  - productImageUrl: link to the product image
  //  - productCategory: product type
  const RoutineEntry({
    required this.productId,
    required this.productName,
    required this.productBrand,
    required this.productImageUrl,
    required this.productCategory,
  });


  // Creates a RoutineEntry from a JSON map loaded from SharedPreferences.
  // Parameters:
  //  - json: a map of key-value pairs previously saved by toJson()
  // Returns:
  //  - a RoutineEntry reconstructed from the stored data
  factory RoutineEntry.fromJson(Map<String, dynamic> json) {
    return RoutineEntry(
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      productBrand: json['productBrand'] ?? '',
      productImageUrl: json['productImageUrl'] ?? '',
      productCategory: json['productCategory'] ?? '',
    );
  }


  // Converts this RoutineEntry to a JSON map for SharedPreferences storage.
  // Returns:
  //  - a map of key-value pairs representing this entry
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'productBrand': productBrand,
      'productImageUrl': productImageUrl,
      'productCategory': productCategory,
    };
  }
}