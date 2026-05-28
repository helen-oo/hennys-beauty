
// Represents the user's skin profile collected during the quiz
// and stored in a local JSON file on device

class UserProfile {
  // The user's skin type
  final String skinType;

  // The list of concerns the user have
  final List<String> concerns;

  // The language code that user prefer
  final String locale;


  // Creates a UserProfile with the user's skin type, concerns, and language code.
  // Parameters:
  //  - skinType: the user's skin type from the quiz
  //  - concerns: the list of skin concerns the user selected
  //  - locale: the user's preferred language code (defaults to English)
  const UserProfile({
    required this.skinType,
    required this.concerns,
    this.locale ='en',
  });


  // Creates a UserProfile from a JSON map loaded from SharedPreferences.
  // Parameters:
  //  - json: a map of key-value pairs previously saved by toJson()
  // Returns:
  //  - a UserProfile reconstructed from the stored data
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      skinType: json['skinType'] ?? '',
      concerns: (json['concerns'] as List<dynamic>).cast<String>(),
      locale: json['locale'] ?? 'en',
    );
  }


  // Converts this UserProfile to a JSON map for local file storage.
  // Returns:
  //  - a map of key-value pairs representing this profile
  Map<String, dynamic> toJson() {
    return {
      'skinType': skinType,
      'concerns': concerns,
      'locale': locale,
    };
  }
}