// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WishlistEntry _$WishlistEntryFromJson(Map<String, dynamic> json) =>
    WishlistEntry(
      productId: json['productId'] as String? ?? '',
      productName: json['productName'] as String? ?? '',
      productBrand: json['productBrand'] as String? ?? '',
      productImageUrl: json['productImageUrl'] as String? ?? '',
      productCategory: json['productCategory'] as String? ?? '',
      owned: json['owned'] as bool? ?? false,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          [],
    );

Map<String, dynamic> _$WishlistEntryToJson(WishlistEntry instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'productBrand': instance.productBrand,
      'productImageUrl': instance.productImageUrl,
      'productCategory': instance.productCategory,
      'owned': instance.owned,
      'tags': instance.tags,
    };
