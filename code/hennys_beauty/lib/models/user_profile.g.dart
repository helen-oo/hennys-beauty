// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => UserProfile(
  makeupCategories: (json['makeupCategories'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  preferences: (json['preferences'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  locale: json['locale'] as String? ?? 'en',
);

Map<String, dynamic> _$UserProfileToJson(UserProfile instance) =>
    <String, dynamic>{
      'makeupCategories': instance.makeupCategories,
      'preferences': instance.preferences,
      'locale': instance.locale,
    };
