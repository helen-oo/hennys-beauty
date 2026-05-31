import 'package:flutter/material.dart';
import 'package:hennys_beauty/models/user_profile.dart';
import 'package:hennys_beauty/services/storage_service.dart';

// Manages the user's profile and preferred locale for the whole app.

class UserProvider extends ChangeNotifier {
  // The user's makeup profile
  UserProfile? _profile;

  // The current app language and defaults to English
  Locale _locale = const Locale('en');

  // The storage service used to save and load the profile
  final StorageService _storage = StorageService();

  // Whether the profile is still being loaded from the file
  bool isLoading = true;

  // Returns the current user profile
  UserProfile? get profile => _profile;

  // Returns the current locale
  Locale get locale => _locale;

  // Loads the user's profile from local storage when the app starts.
  Future<void> loadProfile() async {
    _profile = await _storage.loadProfile();
    if (_profile != null) {
      _locale = Locale(_profile!.locale);
    }
    isLoading = false;
    notifyListeners();
  }


  // Saves a new profile and updates the provider state.
  // Parameters:
  //  - profile: the UserProfile to save
  Future<void> saveProfile(UserProfile profile) async {
    await _storage.saveProfile(profile);
    _profile = profile;
    _locale = Locale(profile.locale);
    notifyListeners();
  }


  // Updates the app locale and saves the updated profile to storage.
  // Parameters:
  //  - languageCode: the string that represents the language for this app
  Future<void> setLocale(String languageCode) async {
    if (_profile == null) return;
    _locale = Locale(languageCode);
    _profile = UserProfile(
      makeupCategories: _profile!.makeupCategories,
      preferences: _profile!.preferences,
      locale: languageCode,
    );
    await _storage.saveProfile(_profile!);
    notifyListeners();
  }
}