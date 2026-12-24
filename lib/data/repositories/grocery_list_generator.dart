import '../models/grocery_item.dart';
import '../models/meal.dart';
import 'food_database.dart';

class GroceryListGenerator {
  const GroceryListGenerator({this.foodDatabase = const FoodDatabase()});

  final FoodDatabase foodDatabase;

  List<GroceryItem> generate(List<Meal> meals) {
    final items = <String, GroceryItem>{};

    for (final meal in meals) {
      for (final ingredient in meal.ingredients) {
        final name = ingredient.trim();
        if (name.isEmpty) {
          continue;
        }
        final id = name.toLowerCase();
        items.putIfAbsent(
          id,
          () => GroceryItem(name: name, category: categoryFor(name)),
        );
      }
    }

    final result = items.values.toList()
      ..sort(
        (a, b) => a.category.index != b.category.index
            ? a.category.index.compareTo(b.category.index)
            : a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
    return result;
  }

  GroceryCategory categoryFor(String ingredient) {
    final food = foodDatabase.findByName(ingredient);
    if (food != null) {
      return switch (food.category.name) {
        'fruits' => GroceryCategory.fruits,
        'vegetables' => GroceryCategory.vegetables,
        'cereals' => GroceryCategory.grains,
        'pulses' => GroceryCategory.pulses,
        'dairy' => GroceryCategory.dairy,
        'protein' => GroceryCategory.protein,
        'healthyFats' => GroceryCategory.healthyFats,
        _ => GroceryCategory.other,
      };
    }

    final normalized = ingredient.toLowerCase();
    if (_contains(normalized, [
      'apple',
      'banana',
      'berry',
      'mango',
      'papaya',
      'melon',
      'orange',
      'pear',
      'grape',
      'fruit',
    ])) {
      return GroceryCategory.fruits;
    }
    if (_contains(normalized, [
      'carrot',
      'cucumber',
      'spinach',
      'peas',
      'beans',
      'potato',
      'tomato',
      'capsicum',
      'aubergine',
      'vegetable',
      'sweet potato',
    ])) {
      return GroceryCategory.vegetables;
    }
    if (_contains(normalized, [
      'rice',
      'oats',
      'wheat',
      'bread',
      'pasta',
      'semolina',
      'flour',
      'daliya',
      'dalia',
      'poha',
      'ragi',
    ])) {
      return GroceryCategory.grains;
    }
    if (_contains(normalized, [
      'dal',
      'lentil',
      'chickpea',
      'moong',
      'rajma',
      'soya',
      'bean',
    ])) {
      return GroceryCategory.pulses;
    }
    if (_contains(normalized, [
      'milk',
      'yogurt',
      'curd',
      'paneer',
      'cheese',
      'cream',
    ])) {
      return GroceryCategory.dairy;
    }
    if (_contains(normalized, ['chicken', 'fish', 'egg', 'mutton', 'tofu'])) {
      return GroceryCategory.protein;
    }
    if (_contains(normalized, [
      'avocado',
      'oil',
      'nut',
      'walnut',
      'almond',
      'peanut',
      'ghee',
      'cashew',
    ])) {
      return GroceryCategory.healthyFats;
    }
    return GroceryCategory.other;
  }

  bool _contains(String value, List<String> words) {
    return words.any((word) => value.contains(word));
  }
}
