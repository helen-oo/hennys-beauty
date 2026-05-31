import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:hennys_beauty/models/user_profile.dart';
import 'package:hennys_beauty/models/wishlist_entry.dart';
import 'package:hennys_beauty/models/journal_entry.dart';

// Handles all local data persistence by reading and writing JSON files
// on the device.

class StorageService {
  // File names for each data type stored on device
  static const String _profileFile = 'user_profile.json';
  static const String _routineFile = 'wishlist.json';
  static const String _journalFile = 'journal_entries.json';


  // Returns the device's local documents directory path.
  // Uses path_provider to find the correct folder on any device.
  // Returns:
  //  - the path to the app's documents directory as a String
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }


  // Returns a File reference for the given filename in the documents directory.
  // Parameters:
  //  - filename: the name of the file to reference
  // Returns:
  //  - a File object pointing to that file on device
  Future<File> _localFile(String filename) async {
    final path = await _localPath;
    return File('$path/$filename');
  }


  // Saves the user's profile to a JSON file on device.
  // Parameters:
  //  - profile: the UserProfile to save
  Future<void> saveProfile(UserProfile profile) async {
    final file = await _localFile(_profileFile);
    await file.writeAsString(jsonEncode(profile.toJson()));
  }


  // Loads the user's profile from its JSON file.
  // Returns null if no profile file exists yet (first launch).
  // Returns:
  //  - the saved UserProfile, or null if none exists
  Future<UserProfile?> loadProfile() async {
    try {
      final file = await _localFile(_profileFile);
      final jsonString = await file.readAsString();
      return UserProfile.fromJson(jsonDecode(jsonString));
    } catch (e) {
      return null;
    }
  }


  // Saves the user's wishlist to a JSON file on device.
  // Parameters:
  //  - entries: the list of WishlistEntry objects to save
  Future<void> saveWishlist(List<WishlistEntry> entries) async {
    final file = await _localFile(_routineFile);
    final jsonList = entries.map((e) => e.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }


  // Loads the user's wishlist from its JSON file.
  // Returns an empty list if no wishlist file exists yet.
  // Returns:
  //  - the saved list of WishlistEntry objects, or an empty list
  Future<List<WishlistEntry>> loadWishlist() async {
    try {
      final file = await _localFile(_routineFile);
      final jsonString = await file.readAsString();
      final jsonList = jsonDecode(jsonString) as List<dynamic>;
      return jsonList.map((e) => WishlistEntry.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }


  // Saves the user's journal entries to a JSON file on device.
  // Parameters:
  //  - entries: the list of JournalEntry objects to save
  Future<void> saveJournalEntries(List<JournalEntry> entries) async {
    final file = await _localFile(_journalFile);
    final jsonList = entries.map((e) => e.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }


  // Loads the user's journal entries from their JSON file.
  // Returns an empty list if no journal file exists yet.
  // Returns:
  //  - the saved list of JournalEntry objects, or an empty list
  Future<List<JournalEntry>> loadJournalEntries() async {
    try {
      final file = await _localFile(_journalFile);
      final jsonString = await file.readAsString();
      final jsonList = jsonDecode(jsonString) as List<dynamic>;
      return jsonList.map((e) => JournalEntry.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }
}