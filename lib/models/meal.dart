// One meal (recipe) from TheMealDB.
//
// filter.php only gives us id, name and thumbnail, so the other fields
// are empty in that case. lookup.php and search.php give us everything.
class Meal {
  final String id;
  final String name;
  final String thumbnail; // image URL
  final String category;
  final String area; // country, for example "Japanese"
  final String instructions;
  final List<String> ingredients; // for example "3/4 cup soy sauce"

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    // The API does not give a list of ingredients. It gives 20 separate
    // fields: strIngredient1..strIngredient20 and strMeasure1..strMeasure20.
    // We loop over them and keep only the ones that are not empty.
    final ingredients = <String>[];
    for (int i = 1; i <= 20; i++) {
      final name = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (name != null && name.toString().trim().isNotEmpty) {
        ingredients.add('${measure ?? ''} $name'.trim());
      }
    }

    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      ingredients: ingredients,
    );
  }

  // Turns the meal back into a Map so we can save it as a favorite.
  // We only save what the Favorites list needs: id, name and image.
  // We use the same keys as the API, so Meal.fromJson can read it back.
  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
    };
  }
}
