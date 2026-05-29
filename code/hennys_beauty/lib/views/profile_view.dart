import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/models/user_profile.dart';
import 'package:hennys_beauty/providers/user_provider.dart';

class ProfileView extends StatefulWidget{
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}


class _ProfileViewState extends State<ProfileView> {
  // Local copies of the profile selections.
  // These are edited here first, then saved when the user taps Save.
  late List<String> _makeupCategories;
  late List<String> _preferences;

  // Available options — same lists as the quiz
  final List<String> _categoryOptions = [
    'Foundation / BB cream',
    'Lip products',
    'Eye makeup',
    'Blush / Bronzer',
  ];

  final List<String> _preferenceOptions = [
    'Oil free',
    'Hypoallergenic',
    'Vegan',
    'Cruelty free',
  ];


  // Reads the saved profile from the provider once when the screen opens.
  // context.read is used here (not watch/Consumer) because initState runs
  // only once and we do not need to rebuild when the provider changes.
  @override
  void initState() {
    super.initState();
    final profile = context.read<UserProvider>().profile;
    _makeupCategories = List.from(profile?.makeupCategories ?? []);
    _preferences = List.from(profile?.preferences ?? []);
  }


  // Saves the updated categories and preferences back to storage.
  // Reads the current locale from the provider so it is not overwritten.
  Future<void> _saveProfile() async {
    final userProvider = context.read<UserProvider>();
    final updated = UserProfile(
      makeupCategories: _makeupCategories,
      preferences: _preferences,
      locale: userProvider.profile?.locale ?? 'en',
    );
    await userProvider.saveProfile(updated);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved!')),
    );
  }


  // Builds a row of multi-select chips from a list of options.
  // Same pattern as QuizView — tapping toggles the chip in selectedList.
  Widget _buildChips(List<String> options, List<String> selectedList) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((option) {
        final isSelected = selectedList.contains(option);
        return Semantics(
          label: '$option, ${isSelected ? 'selected' : 'not selected'}',
          button: true,
          child: GestureDetector(
            onTap: () {
              setState(() {
                if (isSelected) {
                  selectedList.remove(option);
                } else {
                  selectedList.add(option);
                }
              });
            },
            child: Chip(
              label: Text(option),
              backgroundColor: isSelected
                  ? const Color(0xFF7F77DD)
                  : Colors.white,
              side: BorderSide(
                color: isSelected
                    ? const Color(0xFF7F77DD)
                    : Colors.grey.shade300,
              ),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }


  @override
  Widget build(BuildContext context) {
    // Consumer rebuilds when setLocale() is called so the
    // SegmentedButton reflects the new language immediately
    return Consumer<UserProvider>(
      builder: (context, userProvider, _) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // -- Header --
              const Text(
                'My Profile',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),

              // -- Makeup categories --
              const Text(
                'What makeup do you use?',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 4),
              const Text(
                'Select all that apply.',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 12),
              _buildChips(_categoryOptions, _makeupCategories),
              const SizedBox(height: 24),

              // -- Preferences --
              const Text(
                'Any preferences?',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 4),
              const Text(
                'Select all that apply.',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 12),
              _buildChips(_preferenceOptions, _preferences),
              const SizedBox(height: 24),

              // -- Save button --
              // Disabled if no makeup category is selected
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7F77DD),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _makeupCategories.isEmpty ? null : _saveProfile,
                  child: const Text('Save changes'),
                ),
              ),
              const SizedBox(height: 32),

              const Divider(),
              const SizedBox(height: 24),

              // -- Language switcher (Spec 3.7) --
              // SegmentedButton shows two options: English and Spanish.
              // Tapping one calls setLocale() which saves the new locale
              // and notifies all listeners so the whole app rebuilds.
              const Text(
                'Language',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'en',
                    label: Text('English'),
                    icon: Icon(Icons.language),
                  ),
                  ButtonSegment(
                    value: 'es',
                    label: Text('Español'),
                    icon: Icon(Icons.language),
                  ),
                ],
                selected: {userProvider.locale.languageCode},
                onSelectionChanged: (Set<String> selected) {
                  userProvider.setLocale(selected.first);
                },
              ),
              const SizedBox(height: 24),

            ],
          ),
        );
      },
    );
  }
}