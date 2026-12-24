import '../models/allergen.dart';
import '../models/food.dart';
import '../models/food_category.dart';
import '../models/nutrition_information.dart';

class FoodDatabase {
  const FoodDatabase();

  static const foods = <Food>[
    Food(
      id: 'apple',
      name: 'Apple',
      category: FoodCategory.fruits,
      description: 'A crisp fruit with natural sweetness and fiber.',
      servingSize: '1 small apple',
      nutrition: NutritionInformation(
        calories: 77,
        proteinGrams: 0.3,
        carbohydrateGrams: 20.5,
        fatGrams: 0.2,
        fiberGrams: 3.6,
      ),
    ),
    Food(
      id: 'banana',
      name: 'Banana',
      category: FoodCategory.fruits,
      description: 'A soft fruit that is easy to portion and pack.',
      servingSize: '1 small banana',
      nutrition: NutritionInformation(
        calories: 90,
        proteinGrams: 1.1,
        carbohydrateGrams: 23,
        fatGrams: 0.3,
        fiberGrams: 2.6,
      ),
    ),
    Food(
      id: 'carrot',
      name: 'Carrot',
      category: FoodCategory.vegetables,
      description: 'A crunchy or cooked vegetable rich in colour.',
      servingSize: '1/2 cup cooked',
      nutrition: NutritionInformation(
        calories: 27,
        proteinGrams: 0.6,
        carbohydrateGrams: 6.1,
        fatGrams: 0.1,
        fiberGrams: 2,
      ),
    ),
    Food(
      id: 'spinach',
      name: 'Spinach',
      category: FoodCategory.vegetables,
      description: 'A leafy green that can be cooked into many meals.',
      servingSize: '1 cup cooked',
      nutrition: NutritionInformation(
        calories: 41,
        proteinGrams: 5.3,
        carbohydrateGrams: 6.7,
        fatGrams: 0.5,
        fiberGrams: 4.3,
      ),
    ),
    Food(
      id: 'oats',
      name: 'Rolled oats',
      category: FoodCategory.cereals,
      description: 'A wholegrain cereal suitable for porridges and baking.',
      servingSize: '1/2 cup dry',
      nutrition: NutritionInformation(
        calories: 150,
        proteinGrams: 5,
        carbohydrateGrams: 27,
        fatGrams: 3,
        fiberGrams: 4,
      ),
    ),
    Food(
      id: 'wholewheat-bread',
      name: 'Wholewheat bread',
      category: FoodCategory.cereals,
      description: 'A wholegrain bread for sandwiches and toast.',
      servingSize: '1 slice',
      allergens: [Allergen.wheat],
      nutrition: NutritionInformation(
        calories: 80,
        proteinGrams: 4,
        carbohydrateGrams: 14,
        fatGrams: 1,
        fiberGrams: 2,
      ),
    ),
    Food(
      id: 'lentils',
      name: 'Lentils',
      category: FoodCategory.pulses,
      description: 'A versatile pulse with protein and fiber.',
      servingSize: '1/2 cup cooked',
      nutrition: NutritionInformation(
        calories: 115,
        proteinGrams: 9,
        carbohydrateGrams: 20,
        fatGrams: 0.4,
        fiberGrams: 7.8,
      ),
    ),
    Food(
      id: 'chickpeas',
      name: 'Chickpeas',
      category: FoodCategory.pulses,
      description: 'A mild pulse for hummus, bowls and curries.',
      servingSize: '1/2 cup cooked',
      nutrition: NutritionInformation(
        calories: 135,
        proteinGrams: 7.3,
        carbohydrateGrams: 22.5,
        fatGrams: 2.1,
        fiberGrams: 6.3,
      ),
    ),
    Food(
      id: 'milk',
      name: 'Milk',
      category: FoodCategory.dairy,
      description: 'A dairy drink containing protein and calcium.',
      servingSize: '1 cup',
      allergens: [Allergen.milk],
      nutrition: NutritionInformation(
        calories: 122,
        proteinGrams: 8,
        carbohydrateGrams: 12,
        fatGrams: 4.8,
        fiberGrams: 0,
      ),
    ),
    Food(
      id: 'yogurt',
      name: 'Plain yogurt',
      category: FoodCategory.dairy,
      description: 'A creamy dairy food that can be paired with fruit.',
      servingSize: '3/4 cup',
      allergens: [Allergen.milk],
      nutrition: NutritionInformation(
        calories: 110,
        proteinGrams: 8,
        carbohydrateGrams: 13,
        fatGrams: 3,
        fiberGrams: 0,
      ),
    ),
    Food(
      id: 'egg',
      name: 'Egg',
      category: FoodCategory.protein,
      description: 'A compact protein food that can be cooked many ways.',
      servingSize: '1 large egg',
      allergens: [Allergen.egg],
      nutrition: NutritionInformation(
        calories: 72,
        proteinGrams: 6.3,
        carbohydrateGrams: 0.4,
        fatGrams: 4.8,
        fiberGrams: 0,
      ),
    ),
    Food(
      id: 'chicken',
      name: 'Chicken',
      category: FoodCategory.protein,
      description: 'Lean poultry that can be cooked tender and sliced.',
      servingSize: '3 oz cooked',
      nutrition: NutritionInformation(
        calories: 128,
        proteinGrams: 26,
        carbohydrateGrams: 0,
        fatGrams: 2.7,
        fiberGrams: 0,
      ),
    ),
    Food(
      id: 'avocado',
      name: 'Avocado',
      category: FoodCategory.healthyFats,
      description: 'A creamy fruit with mostly unsaturated fats.',
      servingSize: '1/4 avocado',
      nutrition: NutritionInformation(
        calories: 80,
        proteinGrams: 1,
        carbohydrateGrams: 4.3,
        fatGrams: 7.4,
        fiberGrams: 3.4,
      ),
    ),
    Food(
      id: 'olive-oil',
      name: 'Olive oil',
      category: FoodCategory.healthyFats,
      description: 'A cooking oil with mostly unsaturated fats.',
      servingSize: '1 teaspoon',
      nutrition: NutritionInformation(
        calories: 40,
        proteinGrams: 0,
        carbohydrateGrams: 0,
        fatGrams: 4.5,
        fiberGrams: 0,
      ),
    ),
  ];

  List<Food> byCategory(FoodCategory category) {
    return foods.where((food) => food.category == category).toList();
  }

  List<Food> withAllergen(Allergen allergen) {
    return foods.where((food) => food.allergens.contains(allergen)).toList();
  }

  Food? findById(String id) {
    for (final food in foods) {
      if (food.id == id) {
        return food;
      }
    }
    return null;
  }

  Food? findByName(String name) {
    final normalized = name.trim().toLowerCase();
    for (final food in foods) {
      if (food.name.toLowerCase() == normalized ||
          normalized.contains(food.name.toLowerCase())) {
        return food;
      }
    }
    return null;
  }
}
