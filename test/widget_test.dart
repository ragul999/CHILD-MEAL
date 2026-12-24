import 'package:child_meal_planner/data/models/meal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('meal JSON round trip preserves planner data', () {
    final meal = Meal(
      id: 'meal-1',
      title: 'Rainbow wraps',
      notes: 'Cut into small pinwheels.',
      type: MealType.lunch,
      date: DateTime(2026, 12, 24),
      prepMinutes: 15,
      ingredients: const ['Wrap', 'Carrot'],
    );

    final restored = Meal.fromJson(meal.toJson());

    expect(restored.id, meal.id);
    expect(restored.title, meal.title);
    expect(restored.type, meal.type);
    expect(restored.ingredients, meal.ingredients);
  });
}
