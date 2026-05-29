
// Represents the user's makeup profile collected during the quiz

class UserProfile {
  // The makeup categories the user picked
  final List<String> makeupCategories;

  // The product preferences the user picked
  final List<String> preferences;

  // The language code that user prefer
  final String locale;


  // Creates a UserProfile with the user's makeup categories, preferences, and language code.
  // Parameters:
  //  - makeupCategories: the makeup types the user selected in the quiz
  //  - preferences: the product preferences the user selected in the quiz
  //  - locale: the user's preferred language code (defaults to English)
  UserProfile({
    required this.makeupCategories,
    required this.preferences,
    this.locale ='en',
  });


  // Creates a UserProfile from a JSON map loaded from local file storage.
  // Parameters:
  //  - json: a map of key-value pairs previously saved by toJson()
  // Returns:
  //  - a UserProfile reconstructed from the stored data
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      makeupCategories: (json['makeupCategories'] as List<dynamic>).cast<String>(),
      preferences: (json['preferences'] as List<dynamic>).cast<String>(),
      locale: json['locale'] ?? 'en',
    );
  }


  // Converts this UserProfile to a JSON map for local file storage.
  // Returns:
  //  - a map of key-value pairs representing this profile
  Map<String, dynamic> toJson() {
    return {
      'makeupCategories': makeupCategories,
      'preferences': preferences,
      'locale': locale,
    };
  }
}