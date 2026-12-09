import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

// All calls to TheMealDB live in this one class.
// Widgets never call http directly; they call these methods instead.
class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Sends a GET request and returns the decoded JSON.
  // Throws an Exception if there is no internet, the server is too slow,
  // or the status code is not 200. The screens catch that Exception
  // and show an error message with a Retry button.
  Future<Map<String, dynamic>> _getJson(String path) async {
    final response = await http
        .get(Uri.parse('$baseUrl$path'))
        .timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }
    return jsonDecode(response.body);
  }

  // Home screen: all categories.
  Future<List<Category>> fetchCategories() async {
    final data = await _getJson('/categories.php');
    final List list = data['categories'] ?? [];
    return list.map((json) => Category.fromJson(json)).toList();
  }

  // Meal list screen: meals in one category (only id, name, thumbnail).
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _getJson('/filter.php?c=${Uri.encodeComponent(category)}');
    // When there are no results the API sends {"meals": null}, not [].
    final List list = data['meals'] ?? [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  // Detail screen: the full recipe of one meal.
  Future<Meal> fetchMealDetail(String id) async {
    final data = await _getJson('/lookup.php?i=$id');
    final List? list = data['meals'];
    if (list == null || list.isEmpty) {
      throw Exception('Meal not found');
    }
    return Meal.fromJson(list[0]);
  }

  // Search screen: meals whose name contains the text.
  Future<List<Meal>> searchMeals(String query) async {
    final data = await _getJson('/search.php?s=${Uri.encodeComponent(query)}');
    final List list = data['meals'] ?? []; // null means "nothing found"
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  // Bonus: one random meal (full details).
  Future<Meal> fetchRandomMeal() async {
    final data = await _getJson('/random.php');
    return Meal.fromJson(data['meals'][0]);
  }
}
