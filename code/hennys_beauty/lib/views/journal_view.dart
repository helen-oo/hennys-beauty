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
    // Camera works on phones; desktop (macOS) must use the gallery.
    final source = (Platform.isIOS || Platform.isAndroid)
        ? ImageSource.camera
        : ImageSource.gallery;
    final photo = await picker.pickImage(source: source);
    // Only update if the user actually picked or took a photo.
    if (photo != null) {
      setState(() => _photoPath = photo.path);
    }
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
    final text = Theme.of(context).textTheme;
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
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        l10n.journalSheetTitle,
                        style: text.titleLarge,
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
                            activeColor: AppColors.plum,
                            title: Text(item.productName),
                            subtitle: Text(
                              [
                                item.productCategory,
                                item.productBrand,
                                if (item.tags.isNotEmpty)
                                  item.tags.join(', '),
                              ].where((s) => s.isNotEmpty).join(' · '),
                              style: Theme.of(context).textTheme.bodySmall,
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
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 92,
        title: Padding(
          padding: const EdgeInsets.only(top: 18),
          child: Text(l10n.navJournal),
        ),
      ),
      body: Consumer<JournalProvider>(
        builder: (context, journalProvider, child) {
          final myMakeup = context.watch<WishlistProvider>().myMakeup;
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 110),
            children: [

              // Entry form
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Today's date at the top of the form.
                      Text(
                        l10n.journalToday(DateTime.now()),
                        style: text.titleMedium,
                      ),
                      const SizedBox(height: 16),

                      // Makeup look rating slider 1–5.
                      Text(
                        l10n.journalRatingQuestion,
                        style: Theme.of(context).textTheme.titleSmall,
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
                              style: Theme.of(context).textTheme.bodySmall),
                          Text(l10n.journalRatingGreat,
                              style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Notes text field.
                      Text(
                        l10n.journalNotesLabel,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _notesController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: l10n.journalNotesHint,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // My Products (from My Makeup).
                      Text(
                        l10n.journalMyProducts,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      if (myMakeup.isEmpty)
                        // Empty state when no products are owned yet.
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.lilacTint,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            l10n.journalNoProducts,
                            style: Theme.of(context).textTheme.bodySmall,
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
                                selectedColor: AppColors.lilacTint,
                                checkmarkColor: AppColors.plum,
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
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),

                      // Camera button row.
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Semantics(
                            label: l10n.journalTakePhotoSemantics,
                            button: true,
                            child: OutlinedButton.icon(
                              onPressed: _takePhoto,
                              icon: const Icon(Icons.camera_alt),
                              label: Text(l10n.journalTakePhoto),
                            ),
                          ),

                          if (_photoPath != null)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                File(_photoPath!),
                                width: 56,
                                height: 56,
                                fit: BoxFit.cover,
                              ),
                            ),

                          if (_photoPath != null)
                            Semantics(
                              label: l10n.journalRemovePhotoSemantics,
                              button: true,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: AppColors.rose,
                                ),
                                onPressed: () => setState(() => _photoPath = null),
                              ),
                            ),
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
                  ),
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
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                )

              // Show the list of past entries, newest first.
              else ...[
                Text(
                  l10n.journalPastEntries,
                  style: text.titleMedium,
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