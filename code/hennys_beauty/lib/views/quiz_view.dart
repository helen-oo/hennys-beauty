import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/models/user_profile.dart';
import 'package:hennys_beauty/providers/user_provider.dart';
import 'package:hennys_beauty/views/home_view.dart';
import 'package:hennys_beauty/theme.dart';

// Collects the user's makeup categories and preferences,
// saves a UserProfile, then navigates to HomeView.

class QuizView extends StatefulWidget {
  const QuizView({super.key});

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  // The makeup types the user selected
  final List<String> _makeupCategories = [];

  // The product preferences the user selected
  final List<String> _preferences = [];

  // The available makeup category options for Question 1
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

  // The available preference options for Question 2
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


  // Saves the user's profile and navigates to HomeView.
  // Uses pushReplacement so the user cannot go back to the quiz.
  Future<void> _finishQuiz() async {
    final profile = UserProfile(
      makeupCategories: _makeupCategories,
      preferences: _preferences,
    );
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    await userProvider.saveProfile(profile);
    if (!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeView()),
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
              backgroundColor: isSelected ? AppColors.lilac : AppColors.surface,
              side: BorderSide(
                color: isSelected ? AppColors.lilac : AppColors.hairline,
              ),
              labelStyle: Theme.of(context).textTheme.labelLarge,
            ),
          ),
        );
      }).toList(),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Henny's Beauty"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Welcome Header
            Text(
              "Welcome to Henny's Beauty!",
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 8),
            Text(
              "Answer 2 quick questions and we'll help you discover products you'll love.",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.mutedInk,
              ),
            ),
            const SizedBox(height: 24),

            // Question 1: Makeup categorie
            Text(
              'What makeup do you use?',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Select all that apply.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            _buildChips(_categoryOptions, _makeupCategories),
            const SizedBox(height: 24),

            // Question 2: Preferences
            Text(
              'Any preferences?',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Select all that apply.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            _buildChips(_preferenceOptions, _preferences),
            const SizedBox(height: 32),

            // Build my profile button
            // Disabled until the user picks at least one makeup category.
            // Preferences are optional.
            Semantics(
              label: 'Build my profile button',
              button: true,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _makeupCategories.isEmpty ? null : _finishQuiz,
                  child: const Text('Build my profile →'),
                ),
              ),
            ),
            const SizedBox(height: 24),

          ],
        ),
      ),
    );
  }
}