import 'package:flutter/material.dart';

import '../models/meal.dart';

// One row in a list of meals: thumbnail on the left, name on the right.
// Used on the Meal list, Search and Favorites screens.
class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap; // what happens when the user taps the row

  const MealCard({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            // TheMealDB also has smaller copies of every image: adding
            // "/small" to the URL gives a small picture that loads much faster.
            '${meal.thumbnail}/small',
            width: 64,
            height: 64,
            fit: BoxFit.cover,
            // If the image cannot load, show an icon instead of an error.
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.restaurant, size: 48),
          ),
        ),
        title: Text(
          meal.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
