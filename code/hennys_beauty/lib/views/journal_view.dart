import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/models/journal_entry.dart';
import 'package:hennys_beauty/providers/journal_provider.dart';
import 'package:hennys_beauty/widgets/journal_entry_card.dart';
import 'package:hennys_beauty/models/wishlist_entry.dart';
import 'package:hennys_beauty/providers/wishlist_provider.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';
import 'package:hennys_beauty/theme.dart';
import 'package:path_provider/path_provider.dart';

// Shows a form to log today's makeup look, notes, and a photo.
// Also shows a list of all past journal entries below the form.

class JournalView extends StatefulWidget {
  const JournalView({super.key});

  @override
  State<JournalView> createState() => _JournalViewState();
}

class _JournalViewState extends State<JournalView> {
  // Tracks the makeup look rating, from 1 (bad) to 5 (great).
  double _rating = 1;

  // Controller for the notes text field — needed so clear() resets
  // the displayed text after the entry is saved.
  final TextEditingController _notesController = TextEditingController();

  // Stores the file path of the photo taken with the camera.
  // null means no photo has been taken yet.
  String? _photoPath;

  // Product names the user picked for today's entry.
  final List<String> _selectedProducts = [];

  // True while the entry is being saved.
  bool _isSaving = false;


  @override
  void dispose() {
    // Always dispose controllers to free memory when the widget is removed.
    _notesController.dispose();
    super.dispose();
  }


  // Opens the camera and lets the user take a photo.
  // Saves the photo file path to _photoPath if a photo was taken.
  Future<void> _takePhoto() async {
    final picker = ImagePicker();

    // Camera works on phones; desktop/macOS uses gallery.
    final source = (Platform.isIOS || Platform.isAndroid)
        ? ImageSource.camera
        : ImageSource.gallery;

    final photo = await picker.pickImage(source: source);

    // If the user cancels, do nothing.
    if (photo == null) return;

    // Get the app's permanent documents folder.
    // We copy the photo here so it does not disappear later.
    final appDir = await getApplicationDocumentsDirectory();

    // Make a unique file name for the saved photo.
    final fileName = 'journal_photo_${DateTime.now().millisecondsSinceEpoch}.jpg';

    // Copy the picked photo into the app's documents folder.
    final savedPhoto = await File(photo.path).copy('${appDir.path}/$fileName');

    // Save the permanent photo path.
    setState(() {
      _photoPath = savedPhoto.path;
    });
  }


  // Saves the current form as a new journal entry.
  // Creates a JournalEntry and calls JournalProvider.addEntry().
  Future<void> _saveEntry() async {
    // Prevent saving twice if button is tapped quickly.
    setState(() => _isSaving = true);

    // Create a new JournalEntry from the form values.
    // id uses the current timestamp so every entry has a unique id.
    final entry = JournalEntry(
      id: DateTime.now().toIso8601String(),
      createdAt: DateTime.now(),
      rating: _rating.round(),
      notes: _notesController.text,
      photo: _photoPath,
      products: List.from(_selectedProducts),
    );

    // Save the entry via JournalProvider.
    await context.read<JournalProvider>().addEntry(entry);

    // Check that the widget is still in the tree after the await.
    if (!mounted) return;

    // Reset the form for a new entry.
    setState(() {
      _rating = 1;
      _photoPath = null;
      _isSaving = false;
      _selectedProducts.clear();
    });
    // clear() must be called on the controller directly — setting _notes = ''
    // in setState does not clear what is displayed in the TextFormField.
    _notesController.clear();

    // Show a confirmation message at the bottom.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.journalSaved)),
    );
  }


  // Opens a scrollable sheet of every product the user owns, so they can
  // pick what they used. Each row shows type, company, and preferences.
  void _openProductPicker(List<WishlistEntry> myMakeup) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.7,
              maxChildSize: 0.9,
              builder: (context, scrollController) {
                return Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        l10n.journalSheetTitle,
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: myMakeup.length,
                        itemBuilder: (context, i) {
                          final item = myMakeup[i];
                          final selected =
                              _selectedProducts.contains(item.productName);
                          return CheckboxListTile(
                            value: selected,
                            activeColor: const Color(0xFF7F77DD),
                            title: Text(item.productName),
                            subtitle: Text(
                              [
                                item.productCategory,
                                item.productBrand,
                                if (item.tags.isNotEmpty)
                                  item.tags.join(', '),
                              ].where((s) => s.isNotEmpty).join(' · '),
                              style: const TextStyle(fontSize: 12),
                            ),
                            onChanged: (_) {
                              setSheetState(() {});
                              setState(() {
                                if (selected) {
                                  _selectedProducts
                                      .remove(item.productName);
                                } else {
                                  _selectedProducts.add(item.productName);
                                }
                              });
                            },
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7F77DD),
                            foregroundColor: Colors.white,
                          ),
                          child: Text(l10n.journalSheetDone),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navJournal),
        backgroundColor: const Color(0xFF7F77DD),
        foregroundColor: Colors.white,
      ),
      body: Consumer<JournalProvider>(
        builder: (context, journalProvider, child) {
          final myMakeup = context.watch<WishlistProvider>().myMakeup;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [

              // Entry form
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Today's date at the top of the form.
                      Text(
                        l10n.journalToday(DateTime.now()),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Makeup look rating slider 1–5.
                      Text(
                        l10n.journalRatingQuestion,
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Semantics(
                        label: l10n.journalRatingSemantics(_rating.round()),
                        child: Slider(
                          value: _rating,
                          min: 1,
                          max: 5,
                          divisions: 4,
                          // Shows the current value above the thumb.
                          label: '${_rating.round()}',
                          activeColor: const Color(0xFF7F77DD),
                          onChanged: (value) {
                            setState(() => _rating = value);
                          },
                        ),
                      ),
                      // Bad/Great labels at each end of the slider.
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(l10n.journalRatingBad,
                              style: TextStyle(
                                  color: Colors.purple, fontSize: 12)),
                          Text(l10n.journalRatingGreat,
                              style: TextStyle(
                                  color: Colors.purple, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Notes text field.
                      Text(
                        l10n.journalNotesLabel,
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _notesController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: l10n.journalNotesHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // My Products (from My Makeup).
                      Text(
                        l10n.journalMyProducts,
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      if (myMakeup.isEmpty)
                        // Empty state when no products are owned yet.
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            l10n.journalNoProducts,
                            style: TextStyle(
                                color: Colors.grey.shade600, fontSize: 13),
                          ),
                        )
                      else ...[
                        // Preview: first few owned products as chips.
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final item in myMakeup.take(6))
                              FilterChip(
                                label: Text(item.productName),
                                selected: _selectedProducts
                                    .contains(item.productName),
                                selectedColor: const Color(0xFF7F77DD)
                                    .withValues(alpha: 0.2),
                                checkmarkColor: const Color(0xFF7F77DD),
                                onSelected: (_) => setState(() {
                                  if (_selectedProducts
                                      .contains(item.productName)) {
                                    _selectedProducts
                                        .remove(item.productName);
                                  } else {
                                    _selectedProducts
                                        .add(item.productName);
                                  }
                                }),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: () =>
                                _openProductPicker(myMakeup),
                            icon: const Icon(Icons.grid_view),
                            label: Text(l10n.journalSeeAll(myMakeup.length)),
                            style: TextButton.styleFrom(
                                foregroundColor: const Color(0xFF7F77DD)),
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),

                      // Camera button row.
                      Row(
                        children: [
                          // Take photo button — opens the device camera.
                          Semantics(
                            label: l10n.journalTakePhotoSemantics,
                            button: true,
                            child: OutlinedButton.icon(
                              onPressed: _takePhoto,
                              icon: const Icon(Icons.camera_alt),
                              label: Text(l10n.journalTakePhoto),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFF7F77DD),
                                side: const BorderSide(
                                    color: Color(0xFF7F77DD)),
                              ),
                            ),
                          ),
                          // Show the photo thumbnail if a photo was taken.
                          if (_photoPath != null) ...[
                            const SizedBox(width: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                File(_photoPath!),
                                width: 56,
                                height: 56,
                                fit: BoxFit.cover,
                              ),
                            ),
                            // Remove photo button.
                            Semantics(
                              label: l10n.journalRemovePhotoSemantics,
                              button: true,
                              child: IconButton(
                                icon: const Icon(Icons.close,
                                    color: Colors.red),
                                onPressed: () =>
                                    setState(() => _photoPath = null),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Save button.
                      Semantics(
                        label: l10n.journalSaveSemantics,
                        button: true,
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            // Disable while saving to prevent double-save.
                            onPressed: _isSaving ? null : _saveEntry,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF7F77DD),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            // Show spinner inside button while saving.
                            child: _isSaving
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(l10n.journalSaveButton),
                          ),
                        ),
                      ),
                    ],
                   )
                ),
              ),

              const SizedBox(height: 24),

              // Past entries list.
              // Show spinner while entries are loading from storage.
              if (journalProvider.isLoading)
                const Center(child: CircularProgressIndicator())

              // Show message if no entries yet.
              else if (journalProvider.entries.isEmpty)
                Center(
                  child: Text(
                    l10n.journalNoEntries,
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                )

              // Show the list of past entries, newest first.
              else ...[
                Text(
                  l10n.journalPastEntries,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                // .reversed shows newest entry at the top.
                ...journalProvider.entries.reversed.map(
                  (entry) => JournalEntryCard(entry: entry),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}