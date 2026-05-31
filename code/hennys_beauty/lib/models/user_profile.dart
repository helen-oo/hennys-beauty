import 'package:json_annotation/json_annotation.dart';

part 'user_profile.g.dart';

// Represents the user's makeup profile collected during the quiz.
@JsonSerializable()
class UserProfile {
  // The makeup categories the user picked
  final List<String> makeupCategories;

  // The product preferences the user picked
  final List<String> preferences;

  // The language code the user prefers
  final String locale;

  // Creates a UserProfile with the user's makeup categories, preferences,
  // and language code.
  // Parameters:
  //  - makeupCategories: the makeup types the user selected in the quiz
  //  - preferences: the product preferences the user selected in the quiz
  //  - locale: the user's preferred language code (defaults to English)
  UserProfile({
    required this.makeupCategories,
    required this.preferences,
    this.locale = 'en',
  });

  // Creates a UserProfile from a JSON map loaded from local file storage.
  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  // Converts this UserProfile to a JSON map for local file storage.
  Map<String, dynamic> toJson() => _$UserProfileToJson(this);
}