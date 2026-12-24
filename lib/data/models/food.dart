import 'allergen.dart';
import 'food_category.dart';
import 'nutrition_information.dart';

class Food {
  const Food({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.servingSize,
    required this.nutrition,
    this.allergens = const [],
  });

  final String id;
  final String name;
  final FoodCategory category;
  final String description;
  final String servingSize;
  final NutritionInformation nutrition;
  final List<Allergen> allergens;

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category.name,
      'description': description,
      'servingSize': servingSize,
      'nutrition': nutrition.toJson(),
      'allergens': allergens.map((allergen) => allergen.name).toList(),
    };
  }

  factory Food.fromJson(Map<String, Object?> json) {
    return Food(
      id: json['id'] as String,
      name: json['name'] as String,
      category: FoodCategory.values.byName(json['category'] as String),
      description: json['description'] as String,
      servingSize: json['servingSize'] as String,
      nutrition: NutritionInformation.fromJson(
        json['nutrition'] as Map<String, Object?>,
      ),
      allergens: (json['allergens'] as List<Object?>)
          .map((item) => Allergen.values.byName(item as String))
          .toList(),
    );
  }
}
