import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';
import 'package:hennys_beauty/models/wishlist_entry.dart';
import 'package:hennys_beauty/providers/product_provider.dart';
import 'package:hennys_beauty/providers/wishlist_provider.dart';
import 'package:hennys_beauty/providers/user_provider.dart';
import 'package:hennys_beauty/widgets/product_card.dart';
import 'package:hennys_beauty/theme.dart';

// Shows makeup products one at a time as swipeable cards.
// Swipe right to save a product to the wishlist, swipe left to skip it.
class DiscoverView extends StatefulWidget {
  const DiscoverView({super.key});

  @override
  State<DiscoverView> createState() => _DiscoverViewState();
}

class _DiscoverViewState extends State<DiscoverView> {
  int _currentIndex = 0;
  String _profileKey = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final profile = Provider.of<UserProvider>(context).profile;
    final newKey =
        '${profile?.makeupCategories.join(",")}_${profile?.preferences.join(",")}';
    if (newKey != _profileKey) {
      _profileKey = newKey;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadProducts();
      });
    }
  }

  void _loadProducts() {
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
    final productTypes = categories
        .map((c) => categoryMap[c] ?? '')
        .where((t) => t.isNotEmpty)
        .toList();

    context.read<ProductProvider>().fetchProducts(
          productTypes: productTypes,
          tags: profile?.preferences ?? [],
        );
  }

  void _saveProduct() {
    final products = context.read<ProductProvider>().products;
    if (_currentIndex >= products.length) return;
    final product = products[_currentIndex];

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

    setState(() => _currentIndex++);
  }

  void _skipProduct() {
    setState(() => _currentIndex++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.ivory,
      appBar: AppBar(
        title: Text(l10n.navDiscover),
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          if (productProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (productProvider.error != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.mutedInk,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.discoverError,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.mutedInk,
                        ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadProducts,
                    child: Text(l10n.discoverRetry),
                  ),
                ],
              ),
            );
          }

          if (productProvider.products.isEmpty ||
              _currentIndex >= productProvider.products.length) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    size: 64,
                    color: AppColors.plum,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.discoverAllSeenTitle,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.discoverAllSeenSubtitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.mutedInk,
                        ),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    l10n.discoverProductsLeft(
                      productProvider.products.length - _currentIndex,
                    ),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.mutedInk,
                        ),
                  ),
                ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ProductCard(
                      key: ValueKey(
                        productProvider.products[_currentIndex].id,
                      ),
                      product: productProvider.products[_currentIndex],
                      onSave: _saveProduct,
                      onSkip: _skipProduct,
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Semantics(
                        label: l10n.discoverSkipSemantics,
                        button: true,
                        child: FloatingActionButton(
                          heroTag: 'skip',
                          onPressed: _skipProduct,
                          backgroundColor: AppColors.surface,
                          foregroundColor: AppColors.rose,
                          elevation: 0,
                          child: const Icon(Icons.close),
                        ),
                      ),
                      Semantics(
                        label: l10n.discoverSaveSemantics,
                        button: true,
                        child: FloatingActionButton(
                          heroTag: 'save',
                          onPressed: _saveProduct,
                          backgroundColor: AppColors.plum,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          child: const Icon(Icons.favorite),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}