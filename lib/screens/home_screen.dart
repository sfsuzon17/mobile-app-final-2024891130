import 'package:flutter/material.dart';

import '../main.dart'; // for appName
import '../models/category.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import 'about_screen.dart';
import 'meal_detail_screen.dart';
import 'meal_list_screen.dart';

// Home tab: all meal categories in a grid.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MealApi _api = MealApi();

  // The three possible states of this screen:
  List<Category> _categories = []; // 1. data loaded
  bool _isLoading = true; //          2. still loading
  String? _errorMessage; //           3. something went wrong (null = no error)

  @override
  void initState() {
    super.initState();
    _loadCategories(); // start loading as soon as the screen opens
  }

  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final categories = await _api.fetchCategories();
      if (!mounted) return; // the user left this screen while we waited
      setState(() {
        _categories = categories;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage =
            'Could not load categories.\nPlease check your internet connection.';
        _isLoading = false;
      });
    }
  }

  // Bonus: open a random recipe.
  // The detail screen loads the full recipe by its id.
  Future<void> _openRandomMeal() async {
    try {
      final meal = await _api.fetchRandomMeal();
      if (!mounted) return; // the screen was closed while we waited
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MealDetailScreen(mealId: meal.id),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not load a random meal.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            tooltip: 'Random meal',
            onPressed: _openRandomMeal,
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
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
      return ErrorView(message: _errorMessage!, onRetry: _loadCategories);
    }
    // Bonus: pull down on the grid to load the categories again.
    return RefreshIndicator(
      onRefresh: _loadCategories,
      child: GridView.builder(
        padding: const EdgeInsets.all(12),
        // Each tile is at most 250 pixels wide, so the number of columns
        // depends on the screen: about 2 on a phone, more on a wide screen.
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 250,
          childAspectRatio: 0.9, // a bit taller than wide
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          return _buildCategoryTile(category);
        },
      ),
    );
  }

  Widget _buildCategoryTile(Category category) {
    return Card(
      clipBehavior: Clip.antiAlias, // so the ripple stays inside the corners
      child: InkWell(
        onTap: () {
          // Pass the category name to the next screen.
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  MealListScreen(categoryName: category.name),
            ),
          );
        },
        child: Column(
          children: [
            Expanded(
              // The image fills the whole top part of the tile.
              child: Image.network(
                category.thumbnail,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.fastfood, size: 48),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                category.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
