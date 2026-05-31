import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';
import 'package:hennys_beauty/models/wishlist_entry.dart';
import 'package:hennys_beauty/providers/product_provider.dart';
import 'package:hennys_beauty/providers/wishlist_provider.dart';
import 'package:hennys_beauty/providers/user_provider.dart';
import 'package:hennys_beauty/widgets/product_card.dart';

// Shows makeup products one at a time as swipeable cards.
// Swipe right to save a product to the wishlist, swipe left to skip it.
class DiscoverView extends StatefulWidget {
  const DiscoverView({super.key});

  @override
  State<DiscoverView> createState() => _DiscoverViewState();
}

class _DiscoverViewState extends State<DiscoverView> {
  // Tracks which product card is currently showing.
  int _currentIndex = 0;

  // Used to detect when the profile changes so products are re-fetched.
  String _profileKey = '';


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final profile = Provider.of<UserProvider>(context).profile;
    final newKey =
        '${profile?.makeupCategories.join(",")}_${profile?.preferences.join(",")}';
    if (newKey != _profileKey) {
      _profileKey = newKey;
      // defer until after build so setState inside _loadProducts is safe
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadProducts();
      });
    }
  }


  // Reads the user's quiz answers and fetches matching products from the API.
  // makeupCategories from the quiz → product_type filter
  // preferences from the quiz → tag filters
  void _loadProducts() {
    // Reset to first card when loading new products.
    setState(() => _currentIndex = 0);

    final profile = context.read<UserProvider>().profile;

    const categoryMap = {
      'Foundation': 'foundation',
      'Blush': 'blush',
      'Bronzer': 'bronzer',
      'Eyeshadow': 'eyeshadow',
      'Eyeliner': 'eyeliner',
      'Eyebrow': 'eyebrow',
      'Mascara': 'mascara',
      'Lipstick': 'lipstick',
      'Lip Liner': 'lip_liner',
      'Nail Polish': 'nail_polish',
    };

    final categories = profile?.makeupCategories ?? [];
    // Map every selected category to its API product_type, dropping any blanks.
    final productTypes = categories
        .map((c) => categoryMap[c] ?? '')
        .where((t) => t.isNotEmpty)
        .toList();

    context.read<ProductProvider>().fetchProducts(
      productTypes: productTypes,
      tags: profile?.preferences ?? [],
    );
  }


  // Called when the user swipes right or taps the save button.
  // Converts the current Product into a WishlistEntry and saves it.
  void _saveProduct() {
    final products = context.read<ProductProvider>().products;

    // Make sure there is still a product to save.
    if (_currentIndex >= products.length) return;

    final product = products[_currentIndex];

    // Convert Product to WishlistEntry and add to the wishlist.
    context.read<WishlistProvider>().addEntry(
      WishlistEntry(
        productId: product.id,
        productName: product.name,
        productBrand: product.brand,
        productImageUrl: product.imageUrl,
        productCategory: product.category,
        tags: product.tags,
      ),
    );

    // Move to the next card.
    setState(() => _currentIndex++);
  }


  // Called when the user swipes left or taps the skip button.
  // Just moves to the next card without saving.
  void _skipProduct() {
    setState(() => _currentIndex++);
  }


  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navDiscover),
        backgroundColor: const Color(0xFF7F77DD),
        foregroundColor: Colors.white,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {

          // Show spinner while products are loading from the API.
          if (productProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Show error message if the API call failed.
          if (productProvider.error != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.grey),
                  const SizedBox(height: 8),
                  Text(
                    l10n.discoverError,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  // Retry button reruns the fetch.
                  ElevatedButton(
                    onPressed: _loadProducts,
                    child: Text(l10n.discoverRetry),
                  ),
                ],
              ),
            );
          }

          // Show a done message when the user has swiped through all products.
          if (productProvider.products.isEmpty ||
              _currentIndex >= productProvider.products.length) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    size: 64,
                    color: Color(0xFF7F77DD),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.discoverAllSeenTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.discoverAllSeenSubtitle,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // Show the current product card and save/skip buttons.
          return Column(
            children: [
              // Shows how many products are left to swipe.
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  l10n.discoverProductsLeft(productProvider.products.length - _currentIndex),
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),

              // The swipeable product card.
              // ValueKey makes Flutter treat each product as a separate widget
              // so the card animation resets properly when moving to the next.
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ProductCard(
                    key: ValueKey(productProvider.products[_currentIndex].id),
                    product: productProvider.products[_currentIndex],
                    onSave: _saveProduct,
                    onSkip: _skipProduct,
                  ),
                ),
              ),

              // Save and skip buttons at the bottom.
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Skip button
                    Semantics(
                      label: l10n.discoverSkipSemantics,
                      button: true,
                      child: FloatingActionButton(
                        heroTag: 'skip',
                        onPressed: _skipProduct,
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.red,
                        child: const Icon(Icons.close),
                      ),
                    ),
                    // Save button
                    Semantics(
                      label: l10n.discoverSaveSemantics,
                      button: true,
                      child: FloatingActionButton(
                        heroTag: 'save',
                        onPressed: _saveProduct,
                        backgroundColor: const Color(0xFF7F77DD),
                        foregroundColor: Colors.white,
                        child: const Icon(Icons.favorite),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}