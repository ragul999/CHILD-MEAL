import 'allergen.dart';
import 'nutrition_information.dart';

class RecipeDetail {
  const RecipeDetail({
    required this.id,
    required this.name,
    required this.description,
    required this.ingredients,
    required this.instructions,
    required this.prepMinutes,
    required this.servings,
    required this.nutrition,
    this.imageUrl,
    this.allergens = const [],
  });

  final String id;
  final String name;
  final String description;
  final List<String> ingredients;
  final List<String> instructions;
  final int prepMinutes;
  final int servings;
  final NutritionInformation nutrition;
  final String? imageUrl;
  final List<Allergen> allergens;

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'ingredients': ingredients,
      'instructions': instructions,
      'prepMinutes': prepMinutes,
      'servings': servings,
      'nutrition': nutrition.toJson(),
      'imageUrl': imageUrl,
      'allergens': allergens.map((allergen) => allergen.name).toList(),
    };
  }

  factory RecipeDetail.fromJson(Map<String, Object?> json) {
    return RecipeDetail(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      ingredients: (json['ingredients'] as List<Object?>)
          .map((item) => item as String)
          .toList(),
      instructions: (json['instructions'] as List<Object?>)
          .map((item) => item as String)
          .toList(),
      prepMinutes: json['prepMinutes'] as int,
      servings: json['servings'] as int,
      nutrition: NutritionInformation.fromJson(
        json['nutrition'] as Map<String, Object?>,
      ),
      imageUrl: json['imageUrl'] as String?,
      allergens: (json['allergens'] as List<Object?>)
          .map((item) => Allergen.values.byName(item as String))
          .toList(),
    );
  }
}
