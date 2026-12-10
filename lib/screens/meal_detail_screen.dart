import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';

// The full recipe of one meal, with a heart button for favorites.
class MealDetailScreen extends StatefulWidget {
  final String mealId; // the detail screen loads everything else itself

  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();

  Meal? _meal; // null until the recipe is loaded
  bool _isLoading = true;
  String? _errorMessage;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final meal = await _api.fetchMealDetail(widget.mealId);
      final isFavorite = await _storage.isFavorite(widget.mealId);
      if (!mounted) return; // the user left this screen while we waited
      setState(() {
        _meal = meal;
        _isFavorite = isFavorite;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage =
            'Could not load the recipe.\nPlease check your internet connection.';
        _isLoading = false;
      });
    }
  }

  // Called when the heart is tapped: add or remove, then update the icon.
  Future<void> _toggleFavorite() async {
    final meal = _meal;
    if (meal == null) return;

    if (_isFavorite) {
      await _storage.removeFavorite(meal.id);
    } else {
      await _storage.addFavorite(meal);
    }
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_meal?.name ?? 'Recipe'),
        actions: [
          // Only show the heart once the meal is loaded.
          if (_meal != null)
            IconButton(
              icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
              tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
              onPressed: _toggleFavorite,
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _loadMeal);
    }

    final meal = _meal!; // safe: no error and not loading, so it is loaded
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            meal.thumbnail,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              height: 250,
              child: Center(child: Icon(Icons.restaurant, size: 80)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Chip(
                      avatar: const Icon(Icons.category, size: 18),
                      label: Text(meal.category),
                    ),
                    const SizedBox(width: 8),
                    Chip(
                      avatar: const Icon(Icons.public, size: 18),
                      label: Text(meal.area),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Ingredients',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                // One line for each ingredient, with a bullet in front.
                for (final ingredient in meal.ingredients)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text('•  $ingredient',
                        style: const TextStyle(fontSize: 16)),
                  ),
                const SizedBox(height: 16),
                const Text(
                  'Instructions',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  meal.instructions,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
