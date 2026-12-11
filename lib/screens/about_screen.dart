import 'package:flutter/material.dart';

import '../main.dart'; // for appName and mainColor

// About screen: who made this app (like the Name Card mini-project).
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // PERSONALIZE: my details.
  static const String studentName = 'FARID SHEIKH';
  static const String studentId = '2024891130';
  static const String email = 'sfsuzon17@gmail.com';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About $appName')),
      // SingleChildScrollView lets the page scroll on small screens.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildPhoto(),
            const SizedBox(height: 16),
            const Text(
              studentName,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Student ID: $studentId',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            const Text(
              email,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            const Text(
              appName,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Discover delicious recipes from around the world. Browse food '
              'categories, search for meals, read the ingredients and cooking '
              'instructions, and save your favorite recipes.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15),
            ),
            const Divider(height: 40),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'App Features',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            _buildFeature(Icons.restaurant_menu, 'Browse food categories'),
            _buildFeature(Icons.search, 'Search for recipes'),
            _buildFeature(Icons.menu_book, 'View ingredients and instructions'),
            _buildFeature(Icons.favorite, 'Save favorite recipes'),
            _buildFeature(Icons.shuffle, 'Discover a random meal'),
            const Divider(height: 40),
            const Text(
              'Final project for Mobile App Design (Flutter), 2026-2',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 6),
            const Text(
              'Recipe data from TheMealDB (themealdb.com)',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // My photo in a circle with a colored border.
  // PERSONALIZE: the photo is assets/images/my_photo.png
  Widget _buildPhoto() {
    return Container(
      padding: const EdgeInsets.all(3), // the width of the border
      decoration: const BoxDecoration(
        color: mainColor,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/my_photo.png',
          width: 150,
          height: 150,
          fit: BoxFit.cover,
          // If the photo is missing, show a person icon instead of an error.
          errorBuilder: (context, error, stackTrace) => Container(
            width: 150,
            height: 150,
            color: Colors.white,
            child: const Icon(Icons.person, size: 80, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  // One row in the "App Features" list: an icon and a text.
  Widget _buildFeature(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: mainColor),
          const SizedBox(width: 14),
          // Expanded: long text wraps to a new line instead of overflowing.
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
