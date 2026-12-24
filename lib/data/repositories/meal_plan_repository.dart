import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class MealPlanRepository {
  static const _storageKey = 'child_meal_planner.meals';

  Future<List<Meal>> loadMeals() async {
    final preferences = await SharedPreferences.getInstance();
    final stored = preferences.getStringList(_storageKey);
    if (stored == null) {
      final seedMeals = _seedMeals();
      await saveMeals(seedMeals);
      return seedMeals;
    }

    return stored
        .map((item) => Meal.fromJson(jsonDecode(item) as Map<String, Object?>))
        .toList();
  }

  Future<void> saveMeals(List<Meal> meals) async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = meals
        .map((meal) => jsonEncode(meal.toJson()))
        .toList(growable: false);
    final saved = await preferences.setStringList(_storageKey, encoded);
    if (!saved) {
      throw StateError('The meal plan could not be saved.');
    }
  }

  List<Meal> _seedMeals() {
    final today = Meal.normalizeDate(DateTime.now());
    final tomorrow = today.add(const Duration(days: 1));
    final nextDay = today.add(const Duration(days: 2));

    return [
      Meal(
        id: 'seed-breakfast',
        title: 'Berry banana oats',
        notes: 'Soft oats with mashed banana and berries.',
        type: MealType.breakfast,
        date: today,
        prepMinutes: 10,
        ingredients: const ['Rolled oats', 'Banana', 'Berries'],
      ),
      Meal(
        id: 'seed-lunch',
        title: 'Rainbow veggie wraps',
        notes: 'Cut into small pinwheels for easy eating.',
        type: MealType.lunch,
        date: today,
        prepMinutes: 15,
        ingredients: const [
          'Wholewheat wrap',
          'Cream cheese',
          'Carrot',
          'Cucumber',
        ],
      ),
      Meal(
        id: 'seed-dinner',
        title: 'Mini chicken rice bowls',
        notes: 'Serve the vegetables separately if preferred.',
        type: MealType.dinner,
        date: tomorrow,
        prepMinutes: 25,
        ingredients: const ['Chicken', 'Rice', 'Peas', 'Sweetcorn'],
      ),
      Meal(
        id: 'seed-snack',
        title: 'Apple yogurt dip',
        notes: 'Thin apple slices with a creamy yogurt dip.',
        type: MealType.snack,
        date: nextDay,
        prepMinutes: 5,
        ingredients: const ['Apple', 'Plain yogurt', 'Cinnamon'],
      ),
    ];
  }
}
