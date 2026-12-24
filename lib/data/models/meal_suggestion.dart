import 'allergen.dart';
import 'meal.dart';

class MealSuggestion {
  const MealSuggestion({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.ingredients,
    required this.prepMinutes,
    this.allergens = const [],
    this.dietaryTags = const [],
  });

  final String id;
  final String title;
  final String description;
  final MealType type;
  final List<String> ingredients;
  final int prepMinutes;
  final List<Allergen> allergens;
  final List<String> dietaryTags;

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.name,
      'ingredients': ingredients,
      'prepMinutes': prepMinutes,
      'allergens': allergens.map((allergen) => allergen.name).toList(),
      'dietaryTags': dietaryTags,
    };
  }

  factory MealSuggestion.fromJson(Map<String, Object?> json) {
    return MealSuggestion(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: MealType.values.byName(json['type'] as String),
      ingredients: (json['ingredients'] as List<Object?>)
          .map((item) => item as String)
          .toList(),
      prepMinutes: json['prepMinutes'] as int,
      allergens: (json['allergens'] as List<Object?>)
          .map((item) => Allergen.values.byName(item as String))
          .toList(),
      dietaryTags: (json['dietaryTags'] as List<Object?>)
          .map((item) => item as String)
          .toList(),
    );
  }
}
