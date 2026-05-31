import 'package:flutter/material.dart';
import 'package:hennys_beauty/models/wishlist_entry.dart';
import 'package:hennys_beauty/services/storage_service.dart';

// Manages the user's makeup wishlist and undo/redo history.
// Also handles undo/redo functionality by keeping a history of wishlist snapshots.

class WishlistProvider extends ChangeNotifier{
  // The current list of wishlist entries
  List<WishlistEntry> _wishlist = [];

  // History of wishlist for undo/redo
  final List<List<WishlistEntry>> _history = [];

  // The current position
  int _index = -1;

  // The storage service used to save and load the wishlist
  final StorageService _storage = StorageService();

  // Whether the wishlist is still being loaded from storage on app start.
  bool isLoading = true;

  // Returns a copy of the current wishlist list
  List<WishlistEntry> get wishlist => List.from(_wishlist);

  // Returns only the entries the user has not yet marked as owned
  List<WishlistEntry> get notOwned =>
      _wishlist.where((e) => !e.owned).toList();

  // Returns only the entries the user has marked as owned
  List<WishlistEntry> get myMakeup =>
      _wishlist.where((e) => e.owned).toList();

  // Returns true if undo is available
  bool get canUndo => _index > 0;

   // Returns true if redo is available
  bool get canRedo => _index < _history.length - 1;


  // Loads the wishlist from local storage when the app starts.
  Future<void> loadWishlist() async {
    _wishlist = await _storage.loadWishlist();
    _saveSnapshot();
    isLoading = false;
    notifyListeners();
  }


  // Saves a snapshot of the current wishlist to the history list.
  void _saveSnapshot() {
    if (_index < _history.length - 1) {
      _history.removeRange(_index + 1, _history.length);
    }
    _history.add(List.from(_wishlist));
    _index = _history.length - 1;
  }


  // Adds a new product to the wishlist and saves a snapshot.
  // Parameters:
  //  - entry: the WishlistEntry to add
  Future<void> addEntry(WishlistEntry entry) async {
    if (_wishlist.any((e) => e.productId == entry.productId)) return;
    _wishlist.add(entry);
    _saveSnapshot();
    await _storage.saveWishlist(_wishlist);
    notifyListeners();
  }


  // Removes a product from the wishlist at the given index and saves a snapshot.
  // Parameters:
  //  - index: the position of the entry to remove
  Future<void> removeEntry(int index) async {
    _wishlist.removeAt(index);
    _saveSnapshot();
    await _storage.saveWishlist(_wishlist);
    notifyListeners();
  }


  // Removes a product from the wishlist by its product ID.
  // Parameters:
  //  - productId: the unique identifier of the product to remove
  Future<void> removeByProductId(String productId) async {
    _wishlist.removeWhere((e) => e.productId == productId);
    _saveSnapshot();
    await _storage.saveWishlist(_wishlist);
    notifyListeners();
  }


  // Marks a wishlist product as owned by flipping its owned flag to true.
  // Creates a new WishlistEntry with the same fields but owned set to true.
  // Parameters:
  //  - productId: the unique identifier of the product to mark as owned
  Future<void> markOwned(String productId) async {
    final owned = _wishlist.indexWhere((e) => e.productId == productId);
    if (owned == -1) return;
    // Already owned, do nothing
    if (_wishlist[owned].owned) return;

    final old = _wishlist[owned];
    _wishlist[owned] = WishlistEntry(
      productId: old.productId,
      productName: old.productName,
      productBrand: old.productBrand,
      productImageUrl: old.productImageUrl,
      productCategory: old.productCategory,
      tags: old.tags,
      owned: true,
    );
    _saveSnapshot();
    await _storage.saveWishlist(_wishlist);
    notifyListeners();
  }


  // Reorders a product in the wishlist from old to new index position.
  // Parameters:
  //  - oldIndex: the current position of the entry
  //  - newIndex: the target position of the entry
  Future<void> reorder(int oldIndex, int newIndex) async {
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final entry = _wishlist.removeAt(oldIndex);
    _wishlist.insert(newIndex, entry);
    _saveSnapshot();
    await _storage.saveWishlist(_wishlist);
    notifyListeners();
  }


  // Steps back to the previous wishlist snapshot
  Future<void> undo() async {
    if (!canUndo) return;
    _index --;
    _wishlist = List.from(_history[_index]);
    await _storage.saveWishlist(_wishlist);
    notifyListeners();
  }


  // Steps forward to the next wishlist snapshot
  Future<void> redo() async {
    if (!canRedo) return;
    _index ++;
    _wishlist = List.from(_history[_index]);
    await _storage.saveWishlist(_wishlist);
    notifyListeners();
  }
}