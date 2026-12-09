// A meal category from TheMealDB, for example "Seafood" or "Dessert".
class Category {
  final String id;
  final String name;
  final String thumbnail; // image URL
  final String description;

  Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  // Builds a Category from one item of the "categories" list in the JSON.
  // "?? ''" means: if the value is null, use an empty string instead.
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['idCategory'] ?? '',
      name: json['strCategory'] ?? '',
      thumbnail: json['strCategoryThumb'] ?? '',
      description: json['strCategoryDescription'] ?? '',
    );
  }
}
