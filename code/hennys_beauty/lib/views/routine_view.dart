import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/models/routine_entry.dart';
import 'package:hennys_beauty/providers/routine_provider.dart';

// Displays the user's skincare routine as a reorderable list.
// Spec 3.5: undo/redo is handled by RoutineProvider's history stack.
// Uses Consumer<RoutineProvider> so the list rebuilds on every change.
class RoutineView extends StatelessWidget {
  const RoutineView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<RoutineProvider>(
      builder: (context, routineProvider, _) {
        final routine = routineProvider.routine;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // -- Header row: title + undo/redo buttons --
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
              child: Row(
                children: [
                  const Text(
                    'My Routine',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),

                  // Undo — disabled (greyed out) when canUndo is false
                  IconButton(
                    icon: const Icon(Icons.undo),
                    tooltip: 'Undo',
                    onPressed: routineProvider.canUndo
                        ? routineProvider.undo
                        : null,
                  ),

                  // Redo — disabled (greyed out) when canRedo is false
                  IconButton(
                    icon: const Icon(Icons.redo),
                    tooltip: 'Redo',
                    onPressed: routineProvider.canRedo
                        ? routineProvider.redo
                        : null,
                  ),
                ],
              ),
            ),

            // -- List or empty state --
            Expanded(
              child: routine.isEmpty
                  ? const _EmptyRoutine()
                  : ReorderableListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      // onReorder signature: void Function(int oldIndex, int newIndex)
                      // matches RoutineProvider.reorder exactly — passed directly
                      onReorder: routineProvider.reorder,
                      children: [
                         for (int i = 0; i < routine.length; i++)
                          _RoutineEntryTile(
                            key: ValueKey(routine[i].productId),
                            entry: routine[i],
                            onRemove: () => routineProvider.removeEntry(i),
                          ),
                      ],
                    ),
            ),

          ],
        );
      },
    );
  }
}


// ------------------------------------------------------------------
// Empty state — shown when the routine list has no entries
// ------------------------------------------------------------------
class _EmptyRoutine extends StatelessWidget {
  const _EmptyRoutine();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.spa_outlined, size: 64, color: Colors.grey),
          SizedBox(height: 12),
          Text(
            'Your routine is empty',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          SizedBox(height: 6),
          Text(
            'Discover products and add them here.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}


// ------------------------------------------------------------------
// A single row in the routine list
// ------------------------------------------------------------------
class _RoutineEntryTile extends StatelessWidget {
  const _RoutineEntryTile({
    super.key,
    required this.entry,
    required this.onRemove,
  });

  final RoutineEntry entry;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

        // Product thumbnail
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: entry.productImageUrl.isNotEmpty
              ? Image.network(
                  entry.productImageUrl,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  // fallback if image fails to load
                  errorBuilder: (_, __, ___) => const _ImagePlaceholder(),
                )
              : const _ImagePlaceholder(),
        ),

        title: Text(
          entry.productName,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),

        subtitle: Text(
          '${entry.productBrand} · ${entry.productCategory}',
          style: const TextStyle(fontSize: 12),
        ),

        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
          tooltip: 'Remove from routine',
          onPressed: onRemove,
        ),
      ),
    );
  }
}


// ------------------------------------------------------------------
// Placeholder shown when product image URL is empty or fails to load
// ------------------------------------------------------------------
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