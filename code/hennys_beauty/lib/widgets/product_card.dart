import 'package:flutter/material.dart';
import 'package:hennys_beauty/models/product.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';

// A swipeable card that displays one makeup product.
// Swipe right to save it to the wishlist, swipe left to skip it.

class ProductCard extends StatefulWidget {
  final Product product;

  // Called when the user swipes right or taps the save button.
  final VoidCallback onSave;

  // Called when the user swipes left or taps the skip button.
  final VoidCallback onSkip;

  const ProductCard({
    super.key,
    required this.product,
    required this.onSave,
    required this.onSkip,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  // Tracks how far the card has been dragged horizontally.
  // Positive = dragged right, negative = dragged left.
  double _dragX = 0;


  @override
  Widget build(BuildContext context) {
    // Show a green overlay when dragging right (save).
    // Show a red overlay when dragging left (skip).
    // No overlay when card is centered.
    final l10n = AppLocalizations.of(context)!;
    Color overlayColor = Colors.transparent;
    String overlayLabel = '';
    if (_dragX > 50) {
      overlayColor = Colors.green.withValues(alpha: 0.4);
      overlayLabel = l10n.productCardSaveOverlay;
    } else if (_dragX < -50) {
      overlayColor = Colors.red.withValues(alpha: 0.4);
      overlayLabel = l10n.productCardSkipOverlay;
    }

    return Semantics(
      label:
          l10n.productCardSemantics(widget.product.name, widget.product.brand),
      child: GestureDetector(
        // onPanUpdate fires every frame while the user is dragging.
        // details.delta.dx is how far the finger moved since the last frame.
        onPanUpdate: (details) {
          setState(() {
            _dragX += details.delta.dx;
          });
        },
        // onPanEnd fires when the user lifts their finger.
        onPanEnd: (details) {
          if (_dragX > 100) {
            // Dragged far enough right — save the product.
            widget.onSave();
          } else if (_dragX < -100) {
            // Dragged far enough left — skip the product.
            widget.onSkip();
          } else {
            // Not dragged far enough — snap the card back to center.
            setState(() => _dragX = 0);
          }
        },
        child: Transform.translate(
          // Move the card left or right as the user drags.
          offset: Offset(_dragX, 0),
          child: Transform.rotate(
            // Tilt the card slightly as it moves.
            angle: _dragX / 1000,
            child: Stack(
              children: [
                // The card itself.
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        // Product image at the top.
                        child: ClipRRect(
                          // Round only the top two corners to match the card.
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Container(
                            height: 260,
                            width: double.infinity,
                            color: const Color(0xFFF5F3FB),
                            // If there's no image URL at all, show the placeholder.
                            child: widget.product.imageUrl.isEmpty
                                ? _buildPlaceholder()
                                : Image.network(
                                    widget.product.imageUrl,
                                    height: 260,
                                    width: double.infinity,
                                    // contain keeps the whole product visible
                                    // without stretching the small API images.
                                    fit: BoxFit.contain,
                                    // Show a spinner while the image downloads.
                                    loadingBuilder: (_, child, progress) {
                                      if (progress == null) return child;
                                      return const Center(
                                        child: CircularProgressIndicator(
                                          color: Color(0xFF7F77DD),
                                          strokeWidth: 2,
                                        ),
                                      );
                                    },
                                    // If the image fails to load, show the placeholder.
                                    errorBuilder: (_, _, _) =>
                                        _buildPlaceholder(),
                                  ),
                          ),
                        ),
                      ),
                      // Product name, brand, and category below the image.
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.product.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.product.brand,
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                            if (widget.product.category.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Chip(
                                label: Text(widget.product.category),
                                backgroundColor: const Color(0xFF7F77DD)
                                    .withValues(alpha: 0.1),
                                labelStyle: const TextStyle(
                                  color: Color(0xFF7F77DD),
                                ),
                                side: BorderSide.none,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Colored overlay that appears when dragging.
                // Gives visual feedback that the card is being swiped.
                if (overlayColor != Colors.transparent)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: overlayColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          overlayLabel,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  // Shown when the product has no image or the image fails to load.
  Widget _buildPlaceholder() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: const Color(0xFF7F77DD).withValues(alpha: 0.08),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.auto_awesome, size: 64, color: Color(0xFF7F77DD)),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.productCardNoImage,
              style: const TextStyle(color: Color(0xFF7F77DD), fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}