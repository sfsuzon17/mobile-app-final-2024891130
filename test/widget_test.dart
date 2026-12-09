import 'package:flutter_test/flutter_test.dart';

import 'package:recipe_explorer/models/meal.dart';

// A small test for Meal.fromJson. Run it with: flutter test
void main() {
  test('Meal.fromJson keeps only the non-empty ingredients', () {
    final json = {
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strCategory': 'Chicken',
      'strArea': 'Japanese',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': 'water',
      'strMeasure2': '1/2 cup',
      'strIngredient3': '',
      'strMeasure3': '',
      'strIngredient4': null,
    };

    final meal = Meal.fromJson(json);

    expect(meal.name, 'Teriyaki Chicken Casserole');
    expect(meal.area, 'Japanese');
    expect(meal.ingredients, ['3/4 cup soy sauce', '1/2 cup water']);
  });
}
