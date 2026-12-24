import 'meal.dart';

class WeeklyReport {
  const WeeklyReport({required this.meals});

  final List<Meal> meals;

  int countFor(MealType type) {
    return meals.where((meal) => meal.type == type).length;
  }

  int get plannedMeals => meals.length;
  int get completedMeals => meals.where((meal) => meal.isDone).length;
  int get uniqueIngredients =>
      meals.expand((meal) => meal.ingredients).toSet().length;
}
