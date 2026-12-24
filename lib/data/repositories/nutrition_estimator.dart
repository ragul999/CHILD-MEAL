import '../models/daily_nutrition.dart';
import '../models/meal.dart';
import 'food_database.dart';

class NutritionEstimator {
  const NutritionEstimator({this.foodDatabase = const FoodDatabase()});

  final FoodDatabase foodDatabase;

  DailyNutrition estimateMeals(List<Meal> meals) {
    var total = const DailyNutrition(
      calories: 0,
      proteinGrams: 0,
      carbohydrateGrams: 0,
      fatGrams: 0,
      fiberGrams: 0,
    );

    for (final meal in meals) {
      for (final ingredient in meal.ingredients) {
        final food = foodDatabase.findByName(ingredient);
        if (food == null) {
          continue;
        }
        total += DailyNutrition(
          calories: food.nutrition.calories,
          proteinGrams: food.nutrition.proteinGrams,
          carbohydrateGrams: food.nutrition.carbohydrateGrams,
          fatGrams: food.nutrition.fatGrams,
          fiberGrams: food.nutrition.fiberGrams,
        );
      }
    }
    return total;
  }
}
