import 'package:flutter/material.dart';
import 'package:hennys_beauty/models/journal_entry.dart';
import 'package:hennys_beauty/services/storage_service.dart';

// Manages the list of journal entries for the skin journal view.

class JournalProvider extends ChangeNotifier {
  // The list of journal entries
  List<JournalEntry> _entries = [];

  // Whether the entries are still being loaded from the file
  bool dataLoading = true;

  // The storage service used to save and load entries
  final StorageService _storage = StorageService();

  // Returns a copy of the current entries list, or empty while loading
  List<JournalEntry> get entries => dataLoading ? [] : List.from(_entries);


  // Loads journal entries from local storage when the app starts.
  Future<void> loadEntries() async {
    _entries = await _storage.loadJournalEntries();
    dataLoading = false;
    notifyListeners();
  }


  // Adds a new journal entry and saves to local storage.
  // Parameters:
  //  - entry: the JournalEntry to add
  Future<void> addEntry(JournalEntry entry) async {
    dataLoading = true;
    notifyListeners();
    _entries.add(entry);
    await _storage.saveJournalEntries(_entries);
    dataLoading = false;
    notifyListeners();
  }
}