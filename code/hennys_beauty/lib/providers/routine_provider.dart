import 'package:flutter/material.dart';
import 'package:hennys_beauty/models/routine_entry.dart';
import 'package:hennys_beauty/services/storage_service.dart';

// Manages the user's skincare routine and undo/redo history.

class RoutineProvider extends ChangeNotifier{
  // The current list of routine entries
  List<RoutineEntry> _routine = [];

  // History of routine for undo/redo
  final List<List<RoutineEntry>> _history = [];

  // The current position
  int _index = -1;

  // The storage service used to save and load the routine
  final StorageService _storage = StorageService();

  // Returns a copy of the current routine list
  List<RoutineEntry> get routine => List.from(_routine);

  // Returns true if undo is available
  bool get canUndo => _index > 0;

   // Returns true if redo is available
  bool get canRedo => _index < _history.length - 1;


  // Loads the routine from local storage when the app starts.
  Future<void> loadRoutine() async {
    _routine = await _storage.loadRoutine();
    _saveSnapshot();
    notifyListeners();
  }


  // Saves a snapshot of the current routine to the history list.
  void _saveSnapshot() {
    if (_index < _history.length - 1) {
      _history.removeRange(_index + 1, _history.length);
    }
    _history.add(List.from(_routine));
    _index = _history.length - 1;
  }


  // Adds a new product to the routine and saves a snapshot.
  // Parameters:
  //  - entry: the RoutineEntry to add
  Future<void> addEntry(RoutineEntry entry) async {
    _routine.add(entry);
    _saveSnapshot();
    await _storage.saveRoutine(_routine);
    notifyListeners();
  }


  // Removes a product from the routine at the given index and saves a snapshot.
  // Parameters:
  //  - index: the position of the entry to remove
  Future<void> removeEntry(int index) async {
    _routine.removeAt(index);
    _saveSnapshot();
    await _storage.saveRoutine(_routine);
    notifyListeners();
  }


  // Reorders a product in the routine from old to new index position.
  // Parameters:
  //  - oldIndex: the current position of the entry
  //  - newIndex: the target position of the entry
  Future<void> reorder(int oldIndex, int newIndex) async {
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final entry = _routine.removeAt(oldIndex);
    _routine.insert(newIndex, entry);
    _saveSnapshot();
    await _storage.saveRoutine(_routine);
    notifyListeners();
  }


  // Steps back to the previous routine snapshot
  Future<void> undo() async {
    if (!canUndo) return;
    _index --;
    _routine = List.from(_history[_index]);
    await _storage.saveRoutine(_routine);
    notifyListeners();
  }


  // Steps forward to the next routine snapshot
  Future<void> redo() async {
    if (!canRedo) return;
    _index ++;
    _routine = List.from(_history[_index]);
    await _storage.saveRoutine(_routine);
    notifyListeners();
  }
}