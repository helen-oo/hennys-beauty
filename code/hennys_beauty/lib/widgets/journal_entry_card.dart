import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:hennys_beauty/models/journal_entry.dart';

// Displays one past journal entry as a card in the journal list.
class JournalEntryCard extends StatelessWidget {
  final JournalEntry entry;

  const JournalEntryCard({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final String formattedDate =
        DateFormat.yMMMd(locale).format(entry.createdAt);

    return Semantics(
      label:
          l10n.journalEntrySemantics(entry.createdAt, entry.rating),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Colored circle showing the makeup look rating 1–5.
              // Red = bad, green = great.
              SizedBox(
                width: 48,
                height: 48,
                child: CustomPaint(
                  painter: _RatingArcPainter(
                    rating: entry.rating,
                    color: _feelingColor(entry.rating),
                  ),
                  child: Center(
                    child: Text(
                      '${entry.rating}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _feelingColor(entry.rating),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Date and notes preview.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date of the entry.
                    Text(
                      formattedDate,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    // Show a preview of the notes if there are any.
                    if (entry.notes.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        entry.notes,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                    if (entry.products.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: entry.products
                            .map((p) => Chip(
                                  label: Text(
                                    p,
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                  backgroundColor: const Color(0xFF7F77DD)
                                      .withValues(alpha: 0.1),
                                  labelStyle: const TextStyle(
                                      color: Color(0xFF7F77DD)),
                                  side: BorderSide.none,
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ))
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),

              // Show a small photo thumbnail if the user took a photo.
              if (entry.photo != null && entry.photo!.isNotEmpty) ...[
                const SizedBox(width: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  // File() reads the photo from the device's local storage.
                  child: Image.file(
                    File(entry.photo!),
                    width: 52,
                    height: 52,
                    fit: BoxFit.cover,
                    // If the photo can't be loaded, show a grey icon instead.
                    errorBuilder: (_, _, _) =>
                        const Icon(Icons.image, color: Colors.grey),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }


  // Returns a color based on the makeup look rating.
  // 1 = red (bad day), 3 = yellow (okay), 5 = green (great look)
  // Parameters:
  //  - rating: the look score from 1 to 5
  Color _feelingColor(int rating) {
    switch (rating) {
      case 1: return Colors.red;
      case 2: return Colors.orange;
      case 3: return Colors.yellow.shade700;
      case 4: return Colors.lightGreen;
      case 5: return Colors.green;
      default: return Colors.grey;
    }
  }
}


// Draws a circular arc that represents the rating, from 1/5 of a full
// circle (rating 1) up to a complete circle (rating 5). The arc colour
// matches _feelingColor so red = bad, green = great.
class _RatingArcPainter extends CustomPainter {
  final int rating;
  final Color color;

  _RatingArcPainter({required this.rating, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    // Background ring — a faint full circle behind the foreground arc to show the shape.
    final bgPaint = Paint()
      ..color = color.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    // Foreground arc - the visible part that represents the rating, drawn on top of the background ring.
    final fgPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    // Inset the radius so the stroke isn't clipped by the widget edge.
    final radius = (size.width / 2) - 2;

    // Draw the faint full background ring first.
    canvas.drawCircle(center, radius, bgPaint);

    // Sweep the foreground arc: rating 1 = 1/5 of a full turn, rating 5 = full.
    // Starts at -pi/2 so the arc begins at the top of the circle.
    final sweep = (rating.clamp(1, 5) / 5) * 2 * 3.1415926535;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.1415926535 / 2, // start angle (top of circle)
      sweep,
      false,
      fgPaint,
    );
  }

  // Only repaint when the rating or color actually changes.
  @override
  bool shouldRepaint(covariant _RatingArcPainter oldDelegate) {
    return oldDelegate.rating != rating || oldDelegate.color != color;
  }
}