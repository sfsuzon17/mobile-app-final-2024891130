import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

// Search tab: type a meal name, see the matching meals.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi _api = MealApi();
  // Gives us the text that is inside the TextField.
  final TextEditingController _controller = TextEditingController();

  List<Meal> _results = [];
  bool _isLoading = false; // false: nothing is loading before the first search
  String? _errorMessage;
  bool _hasSearched = false; // to know if we show the hint or "no results"

  @override
  void dispose() {
    _controller.dispose(); // free the controller when the screen closes
    super.dispose();
  }

  Future<void> _search() async {
    final query = _controller.text.trim();
    if (query.isEmpty) return; // do not search for nothing

    FocusScope.of(context).unfocus(); // hide the keyboard
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _hasSearched = true;
    });
    try {
      final results = await _api.searchMeals(query);
      if (!mounted) return; // the user left this screen while we waited
      setState(() {
        _results = results;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage =
            'Search failed.\nPlease check your internet connection.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (value) => _search(), // the keyboard's search key
              decoration: InputDecoration(
                hintText: 'Search for a meal, e.g. chicken',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: _search,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          // Expanded: the results take all the space below the text field.
          Expanded(child: _buildResults()),
        ],
      ),
    );
  }

  Widget _buildResults() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _search);
    }
    if (!_hasSearched) {
      return const Center(child: Text('Type a meal name to start searching.'));
    }
    if (_results.isEmpty) {
      return Center(
        child: Text(
          'No meals match "${_controller.text.trim()}"',
          style: const TextStyle(fontSize: 16, color: Colors.red),
        ),
      );
    }
    return ListView.builder(
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final meal = _results[index];
        return MealCard(
          meal: meal,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealDetailScreen(mealId: meal.id),
              ),
            );
          },
        );
      },
    );
  }
}
