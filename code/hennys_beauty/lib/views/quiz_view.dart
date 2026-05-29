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
  // The skin type the user selected
  String? _skinType;

  // The concerns the user have selected
  final List<String> _concerns = [];

  // The available concern options
  final List<String> _concernOptions = [
    'Acne',
    'Enlarged pores',
    'Dryness',
    'Redness',
    'Dark spots',
    'Aging / wrinkles',
    'Dullness',
    'Sensitivity',
  ];


  // Saves the user's profile and navigates to HomeView.
  // Uses pushReplacement so the user cannot go back to the quiz.
  Future<void> _finishQuiz() async {
    final profile = UserProfile(
      skinType: _skinType!,
      concerns: _concerns,
    );
    await Provider.of<UserProvider>(context, listen: false).saveProfile(profile);
    if (!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeView()),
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
              "Let's set up your skin profile",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Answer 2 quick questions and we'll craft a routine tuned to your skin.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            // Skin type section
            const Text(
              "What's your skin type?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _skinType,
              hint: const Text('Select your skin type'),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
              items: ['Oily', 'Dry', 'Combination', 'Normal'].map((type) {
                return DropdownMenuItem<String> (
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _skinType = value;
                });
              },
            ),
            const SizedBox(height: 24),
            // Concerns Section
            const Text(
              'What are your main concerns?',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              'Select all that apply.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 12),
            // Multi-select concern chips
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _concernOptions.map((concern) {
                final isSelected = _concerns.contains(concern);
                return Semantics(
                  label: '$concern, ${isSelected ? 'selected' : 'not selected'}',
                  button: true,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _concerns.remove(concern);
                        } else {
                          _concerns.add(concern);
                        }
                      });
                    },
                    child: Chip(
                      label: Text(concern),
                      backgroundColor: isSelected
                          ? const Color(0xFF7F77DD).withOpacity(0.1)
                          : Colors.white,
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFF7F77DD)
                            : Colors.grey.shade300,
                      ),
                      labelStyle: TextStyle(
                        color: isSelected
                            ? const Color(0xFF7F77DD)
                            : Colors.black,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            // Build my routine button
            Semantics(
              label: 'Build my routine button',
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
                  onPressed: _skinType == null || _concerns.isEmpty
                        ? null
                        : _finishQuiz,
                  child: const Text('Build my routine →'),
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