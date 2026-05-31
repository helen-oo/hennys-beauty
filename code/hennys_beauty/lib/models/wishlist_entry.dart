import 'package:json_annotation/json_annotation.dart';

part 'wishlist_entry.g.dart';

// Represents a single product entry saved in the user's makeup wishlist.
@JsonSerializable()
class WishlistEntry {
  // The unique identifier for the product
  @JsonKey(defaultValue: '')
  final String productId;

  // The name of the product
  @JsonKey(defaultValue: '')
  final String productName;

  // The brand of the product
  @JsonKey(defaultValue: '')
  final String productBrand;

  // The URL of the product image
  @JsonKey(defaultValue: '')
  final String productImageUrl;

  // The category of the product
  @JsonKey(defaultValue: '')
  final String productCategory;

  // Whether the user owns this product
  @JsonKey(defaultValue: false)
  final bool owned;

  // Preference tags from the API
  @JsonKey(defaultValue: <String>[])
  final List<String> tags;

  // Creates a WishlistEntry with all product details.
  // Parameters:
  //  - productId: unique identifier of the product
  //  - productName: display name of the product
  //  - productBrand: brand name of the product
  //  - productImageUrl: link to the product image
  //  - productCategory: product type
  //  - owned: whether the user owns this product
  //  - tags: preference tags from the API
  WishlistEntry({
    required this.productId,
    required this.productName,
    required this.productBrand,
    required this.productImageUrl,
    required this.productCategory,
    this.owned = false,
    this.tags = const [],
  });

  factory WishlistEntry.fromJson(Map<String, dynamic> json) =>
      _$WishlistEntryFromJson(json);

  Map<String, dynamic> toJson() => _$WishlistEntryToJson(this);
}