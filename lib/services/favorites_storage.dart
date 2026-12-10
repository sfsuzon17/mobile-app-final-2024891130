import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

// Saves favorite meals on the device with shared_preferences,
// so they are still there after the app is closed and opened again.
//
// shared_preferences can store a List<String>, so each meal is saved
// as one JSON string, for example:
// '{"idMeal":"52772","strMeal":"Teriyaki ...","strMealThumb":"https://..."}'
class FavoritesStorage {
  static const String _key = 'favorites';

  // Reads all saved meals.
  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    return saved.map((text) => Meal.fromJson(jsonDecode(text))).toList();
  }

  // Writes the whole list back to the device.
  Future<void> _saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> texts =
        meals.map((meal) => jsonEncode(meal.toJson())).toList();
    await prefs.setStringList(_key, texts);
  }

  Future<bool> isFavorite(String mealId) async {
    final meals = await getFavorites();
    return meals.any((meal) => meal.id == mealId);
  }

  Future<void> addFavorite(Meal meal) async {
    final meals = await getFavorites();
    if (!meals.any((m) => m.id == meal.id)) {
      meals.add(meal);
      await _saveFavorites(meals);
    }
  }

  Future<void> removeFavorite(String mealId) async {
    final meals = await getFavorites();
    meals.removeWhere((meal) => meal.id == mealId);
    await _saveFavorites(meals);
  }
}
