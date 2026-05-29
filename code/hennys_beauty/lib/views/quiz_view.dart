import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/models/user_profile.dart';
import 'package:hennys_beauty/providers/user_provider.dart';
import 'package:hennys_beauty/views/home_view.dart';

// Collects skin type and concerns, saves a UserProfile,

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
    'Lip products',
    'Eye makeup',
    'Blush / Bronzer',
  ];

  // The available preference options for Question 2
  final List<String> _preferenceOptions = [
    'Oil free',
    'Hypoallergenic',
    'Vegan',
    'Cruelty free',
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
              backgroundColor: isSelected
                  ? const Color(0xFF7F77DD)
                  : Colors.white,
              side: BorderSide(
                color: isSelected
                    ? const Color(0xFF7F77DD)
                    : Colors.grey.shade300,
              ),
              labelStyle: TextStyle(
                // white text on purple background, black text on white background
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
    return Scaffold(
      appBar: AppBar(
        title: const Text("Henny's Beauty"),
        backgroundColor: const Color.fromARGB(255, 143, 61, 220),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Welcome Header
            const Text(
              "Let's set up your makeup profile",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Answer 2 quick questions and we'll help you discover products you'll love.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // -- Question 1: Makeup categories --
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

            // -- Question 2: Preferences --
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
            const SizedBox(height: 32),

            // Build my profile button
            // Disabled until the user picks at least one makeup category.
            // Preferences (Q2) are optional.
            Semantics(
              label: 'Build my profile button',
              button: true,
              child: SizedBox(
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