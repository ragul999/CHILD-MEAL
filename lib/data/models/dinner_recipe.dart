import 'allergen.dart';

enum DinnerType { vegetarian, nonVegetarian }

class DinnerRecipe {
  const DinnerRecipe({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.ingredients,
    required this.instructions,
    required this.prepMinutes,
    required this.servings,
    this.allergens = const [],
  });

  final String id;
  final String name;
  final String description;
  final DinnerType type;
  final List<String> ingredients;
  final List<String> instructions;
  final int prepMinutes;
  final int servings;
  final List<Allergen> allergens;

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'type': type.name,
      'ingredients': ingredients,
      'instructions': instructions,
      'prepMinutes': prepMinutes,
      'servings': servings,
      'allergens': allergens.map((allergen) => allergen.name).toList(),
    };
  }

  factory DinnerRecipe.fromJson(Map<String, Object?> json) {
    return DinnerRecipe(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      type: DinnerType.values.byName(json['type'] as String),
      ingredients: (json['ingredients'] as List<Object?>)
          .map((item) => item as String)
          .toList(),
      instructions: (json['instructions'] as List<Object?>)
          .map((item) => item as String)
          .toList(),
      prepMinutes: json['prepMinutes'] as int,
      servings: json['servings'] as int,
      allergens: (json['allergens'] as List<Object?>)
          .map((item) => Allergen.values.byName(item as String))
          .toList(),
    );
  }
}
