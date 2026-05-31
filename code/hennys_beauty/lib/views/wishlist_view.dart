import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/models/wishlist_entry.dart';
import 'package:hennys_beauty/providers/wishlist_provider.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';

// Displays the user's makeup wishlist as a reorderable list.

class WishlistView extends StatelessWidget {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Consumer<WishlistProvider>(
      builder: (context, wishlistProvider, _) {
        if (wishlistProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        final wishlist = wishlistProvider.wishlist;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Header: title + undo/redo buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
              child: Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.routineTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),

                  // Undo Button — disabled (greyed out) when canUndo is false
                  IconButton(
                    icon: const Icon(Icons.undo),
                    tooltip: l10n.wishlistUndoTooltip,
                    onPressed: wishlistProvider.canUndo
                        ? wishlistProvider.undo
                        : null,
                  ),

                  // Redo Button — disabled (greyed out) when canRedo is false
                  IconButton(
                    icon: const Icon(Icons.redo),
                    tooltip: l10n.wishlistRedoTooltip,
                    onPressed: wishlistProvider.canRedo
                        ? wishlistProvider.redo
                        : null,
                  ),
                ],
              ),
            ),

            // Wishlist
            Expanded(
              child: wishlist.isEmpty
                  ? const _EmptyWishlist()
                  : ReorderableListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      onReorder: wishlistProvider.reorder,
                      buildDefaultDragHandles: false,
                      itemCount: wishlist.length,
                      itemBuilder: (context, index) {
                        final entry = wishlist[index];
                        return _WishlistEntryTile(
                          key: ValueKey(entry.productId),
                          index: index,
                          entry: entry,
                          onHaveIt: () {
                            wishlistProvider.markOwned(entry.productId);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  l10n.wishlistAddedToMakeup(entry.productName),
                                ),
                              ),
                            );
                          },
                          onRemove: () => wishlistProvider.removeByProductId(entry.productId),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}


// Empty state — shown when the wishlist has no entries
class _EmptyWishlist extends StatelessWidget {
  const _EmptyWishlist();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.spa_outlined, size: 64, color: Colors.grey),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context)!.routineEmpty,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 6),
          Text(
            AppLocalizations.of(context)!.routineEmptySubtitle,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}


// A single row in the wishlist
class _WishlistEntryTile extends StatelessWidget {
  const _WishlistEntryTile({
    super.key,
    required this.index,
    required this.entry,
    required this.onHaveIt,
    required this.onRemove,
  });

  final int index;
  final WishlistEntry entry;
  final VoidCallback onHaveIt;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7F77DD);
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Product info row: image + name/brand/category/tags + delete button
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: entry.productImageUrl.isNotEmpty
                      ? Image.network(
                          entry.productImageUrl,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          // fallback if image fails to load
                          errorBuilder: (_, _, _) =>
                              const _ImagePlaceholder(),
                        )
                      : const _ImagePlaceholder(),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.productName,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${entry.productBrand} · ${entry.productCategory}',
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey),
                      ),
                      // Tags shown in purple below brand/category
                      if (entry.tags.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          entry.tags.join(', '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 11, color: purple),
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline,
                      color: Colors.redAccent),
                  tooltip: l10n.wishlistRemoveTooltip,
                  onPressed: onRemove,
                ),
                ReorderableDragStartListener(
                  index: index,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4, vertical: 12),
                    child: Icon(Icons.drag_indicator, color: Colors.grey),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // "I have this product" button — marks the entry as owned
            // and moves it to the My Makeup section
            SizedBox(
              width: double.infinity,
              child: entry.owned
                  ? Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: purple.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle, color: purple, size: 18),
                          SizedBox(width: 6),
                          Text(
                            l10n.wishlistOwnedBadge,
                            style: TextStyle(
                              color: purple,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    )
                  : OutlinedButton.icon(
                      onPressed: onHaveIt,
                      icon: const Icon(Icons.check),
                      label: Text(l10n.wishlistHaveProduct),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: purple,
                        side: const BorderSide(color: purple),
                      ),
                    ),
            ),

          ],
        ),
      ),
    );
  }
}


// Placeholder shown when product image URL is empty or fails to load
class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: Colors.grey,
      ),
    );
  }
}