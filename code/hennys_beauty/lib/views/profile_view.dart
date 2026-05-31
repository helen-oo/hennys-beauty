import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/models/user_profile.dart';
import 'package:hennys_beauty/providers/user_provider.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';
import 'package:hennys_beauty/theme.dart';

// Profile screen where the user can update their makeup preferences and language.
class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  // Local copies of the profile selections.
  late List<String> _makeupCategories;
  late List<String> _preferences;

  // Available makeup options.
  final List<String> _categoryOptions = [
    'Foundation',
    'Blush',
    'Bronzer',
    'Eyeshadow',
    'Eyeliner',
    'Eyebrow',
    'Mascara',
    'Lipstick',
    'Lip Liner',
    'Nail Polish',
  ];

  // Available preference options.
  final List<String> _preferenceOptions = [
    'Vegan',
    'Cruelty Free',
    'Natural',
    'Organic',
    'Chemical Free',
    'Oil Free',
    'Alcohol Free',
    'Silicone Free',
    'Gluten Free',
    'Hypoallergenic',
    'No Talc',
    'EcoCert',
  ];

  // Reads the saved profile from the provider once when the screen opens.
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

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.profileSaved),
      ),
    );
  }

  // Builds a row of multi-select chips from a list of options.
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
              backgroundColor:
                  isSelected ? AppColors.lilac : AppColors.surface,
              surfaceTintColor: Colors.transparent,
              side: BorderSide(
                color: isSelected ? AppColors.lilac : AppColors.hairline,
              ),
              labelStyle: Theme.of(context).textTheme.labelLarge,
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    // Consumer rebuilds when setLocale() is called so the
    // SegmentedButton reflects the new language immediately.
    return Consumer<UserProvider>(
      builder: (context, userProvider, _) {
        return SafeArea(
          bottom: false,

          // This top padding pushes My Profile lower,
          // similar to the Journal page title.
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 72, 16, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  AppLocalizations.of(context)!.profileTitle,
                  style: text.headlineLarge,
                ),
                const SizedBox(height: 24),

                // Makeup categories question
                Text(
                  AppLocalizations.of(context)!.quizQ1,
                  style: text.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  AppLocalizations.of(context)!.selectAllThatApply,
                  style: text.bodySmall,
                ),
                const SizedBox(height: 12),
                _buildChips(_categoryOptions, _makeupCategories),
                const SizedBox(height: 24),

                // Preferences question
                Text(
                  AppLocalizations.of(context)!.quizQ2,
                  style: text.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  AppLocalizations.of(context)!.selectAllThatApply,
                  style: text.bodySmall,
                ),
                const SizedBox(height: 12),
                _buildChips(_preferenceOptions, _preferences),
                const SizedBox(height: 24),

                // Save button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _makeupCategories.isEmpty ? null : _saveProfile,
                    child: Text(
                      AppLocalizations.of(context)!.profileSaveButton,
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                const Divider(color: AppColors.hairline),
                const SizedBox(height: 24),

                // Language switcher
                Text(
                  AppLocalizations.of(context)!.profileLanguage,
                  style: text.titleMedium,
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
          ),
        );
      },
    );
  }
}